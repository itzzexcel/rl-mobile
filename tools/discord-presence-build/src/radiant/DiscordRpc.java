package radiant;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.Binder;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.Parcel;
import android.os.Process;
import android.os.RemoteException;
import android.os.SystemClock;
import android.util.Log;
import java.util.UUID;
import org.json.JSONException;
import org.json.JSONObject;

/**
 * Talks to the service that the Discord app offers for Rich Presence. No account or token is involved: Discord only
 * learns the application id and the activity. The three interfaces are plain AIDL, written out by hand here.
 * Everything except the binder callbacks runs on one thread.
 */
final class DiscordRpc implements ServiceConnection {
    private static final String TAG = "RLDiscord";
    private static final String DISCORD = "com.discord";
    private static final String SERVICE = "com.discord.socialsdk.rpc.IDiscordRpcService";
    private static final String CONNECTION = "com.discord.socialsdk.rpc.IDiscordRpcConnection";
    private static final String CALLBACK = "com.discord.socialsdk.rpc.IDiscordRpcCallback";
    private static final String VERSION = "1";
    private static final int INVALID_CLIENT_ID = 4000;
    private static final long RETRY_MS = 60000L;

    private final Context context;
    private final long applicationId;
    private final Handler worker;

    private boolean bound;
    private boolean ready;
    private boolean refused;
    private long retryAt;
    private IBinder connection;
    private int session;

    /** What Discord should show, null for nothing. */
    private JSONObject wanted;
    private boolean pending;

    DiscordRpc(Context context, long applicationId) {
        this.context = context;
        this.applicationId = applicationId;
        HandlerThread thread = new HandlerThread("RL-Discord");
        thread.start();
        worker = new Handler(thread.getLooper());
    }

    void show(final JSONObject activity) {
        worker.post(new Runnable() {
            @Override
            public void run() {
                wanted = activity;
                pending = true;
                if (ready) flush();
                else if (activity != null) bind();
            }
        });
    }

    /** Takes the activity down and lets go of Discord, until the next {@link #show}. */
    void disconnect() {
        worker.post(new Runnable() {
            @Override
            public void run() {
                wanted = null;
                pending = true;
                if (ready) flush();
                unbind();
            }
        });
    }

    /** Like {@link #disconnect}, but for good. */
    void stop() {
        disconnect();
        worker.post(new Runnable() {
            @Override
            public void run() {
                worker.getLooper().quitSafely();
            }
        });
    }

    private void bind() {
        if (bound || refused || SystemClock.elapsedRealtime() < retryAt) return;
        try {
            bound = context.bindService(new Intent(SERVICE).setPackage(DISCORD), this, Context.BIND_AUTO_CREATE);
        } catch (Throwable t) {
            Log.w(TAG, "bind failed", t);
        }
        if (!bound) {
            Log.i(TAG, "Discord is not available");
            retryAt = SystemClock.elapsedRealtime() + RETRY_MS;
            release();
        }
    }

    private void unbind() {
        IBinder c = connection;
        forget();
        if (c != null) {
            Parcel data = Parcel.obtain();
            try {
                data.writeInterfaceToken(CONNECTION);
                call(c, 2, data);
            } catch (Throwable ignored) {
            } finally {
                data.recycle();
            }
        }
        if (bound) release();
        bound = false;
    }

    private void release() {
        try {
            context.unbindService(this);
        } catch (Throwable ignored) {
        }
    }

    private void forget() {
        session++;
        connection = null;
        ready = false;
        pending = wanted != null;
    }

    private void connect(IBinder service) {
        if (!bound) return;
        forget();
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(SERVICE);
            data.writeLong(applicationId);
            data.writeString(VERSION);
            data.writeStrongBinder(new Callback(session));
            service.transact(1, data, reply, 0);
            reply.readException();
            connection = reply.readStrongBinder();
        } catch (Throwable t) {
            Log.w(TAG, "connect failed", t);
        } finally {
            data.recycle();
            reply.recycle();
        }
        if (connection == null) {
            Log.w(TAG, "Discord refused the connection");
            retryAt = SystemClock.elapsedRealtime() + RETRY_MS;
            unbind();
        }
    }

    private void flush() {
        if (!pending || connection == null) return;
        Parcel data = Parcel.obtain();
        try {
            JSONObject args = new JSONObject()
                    .put("pid", Process.myPid())
                    .put("activity", wanted == null ? JSONObject.NULL : wanted);
            String frame = new JSONObject()
                    .put("cmd", "SET_ACTIVITY")
                    .put("nonce", UUID.randomUUID().toString())
                    .put("args", args)
                    .toString();
            data.writeInterfaceToken(CONNECTION);
            data.writeString(frame);
            call(connection, 1, data);
            pending = false;
        } catch (Throwable t) {
            Log.w(TAG, "send failed", t);
        } finally {
            data.recycle();
        }
    }

    private static void call(IBinder target, int code, Parcel data) throws RemoteException {
        Parcel reply = Parcel.obtain();
        try {
            target.transact(code, data, reply, 0);
            reply.readException();
        } finally {
            reply.recycle();
        }
    }

    private void onFrame(int from, String text) {
        if (from != session || text == null) return;
        try {
            JSONObject frame = new JSONObject(text);
            String event = frame.optString("evt");
            if ("READY".equals(event)) {
                Log.i(TAG, "connected");
                ready = true;
                flush();
            } else if ("ERROR".equals(event)) {
                Log.w(TAG, "Discord answered " + frame.optJSONObject("data"));
            }
        } catch (JSONException e) {
            Log.w(TAG, "unreadable frame", e);
        }
    }

    private void onClose(int from, int code, String reason) {
        if (from != session) return;
        Log.w(TAG, "closed by Discord: " + code + " " + reason);
        if (code == INVALID_CLIENT_ID) refused = true;
        retryAt = SystemClock.elapsedRealtime() + RETRY_MS;
        unbind();
    }

    @Override
    public void onServiceConnected(ComponentName name, final IBinder service) {
        worker.post(new Runnable() {
            @Override
            public void run() {
                connect(service);
            }
        });
    }

    /** Discord died. Android starts it again, because the binding stays. */
    @Override
    public void onServiceDisconnected(ComponentName name) {
        worker.post(new Runnable() {
            @Override
            public void run() {
                forget();
            }
        });
    }

    /** Discord was updated: this binding never comes back. */
    @Override
    public void onBindingDied(ComponentName name) {
        worker.post(new Runnable() {
            @Override
            public void run() {
                unbind();
                if (wanted != null) bind();
            }
        });
    }

    @Override
    public void onNullBinding(ComponentName name) {
        worker.post(new Runnable() {
            @Override
            public void run() {
                retryAt = SystemClock.elapsedRealtime() + RETRY_MS;
                unbind();
            }
        });
    }

    /** Called by Discord, on a binder thread. */
    private final class Callback extends Binder {
        private final int owner;

        Callback(int owner) {
            this.owner = owner;
            attachInterface(null, CALLBACK);
        }

        @Override
        protected boolean onTransact(int code, Parcel data, Parcel reply, int flags) throws RemoteException {
            if (code != 1 && code != 2) return super.onTransact(code, data, reply, flags);
            data.enforceInterface(CALLBACK);
            final boolean frame = code == 1;
            final int status = frame ? 0 : data.readInt();
            final String text = data.readString();
            worker.post(new Runnable() {
                @Override
                public void run() {
                    if (frame) onFrame(owner, text);
                    else onClose(owner, status, text);
                }
            });
            if (reply != null) reply.writeNoException();
            return true;
        }
    }
}
