package radiant;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.util.Log;
import coil.request.CachePolicy;
import com.tidal.android.image.coil.base.CoilImageLoader;
import com.tidal.android.image.core.b;  // MARKER: R8 core.b
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * The cover of the song that plays, small and sharp. It comes from TIDAL's own image loader, with the same request
 * that TIDAL's background makes. The installed background is not involved.
 */
public final class BeatCover implements Runnable, c0.c {  // MARKER: R8 c0.c
    /** Enough for a picture that gets blurred. */
    static final int SIZE = 128;

    /** Null until the first one has loaded. */
    static volatile Bitmap current;

    private static final ExecutorService LOADER = Executors.newSingleThreadExecutor();
    private static volatile String requested;
    private static volatile int newest;

    private final int albumId;
    private final String uuid;
    private final int token;
    private volatile Drawable loaded;

    private BeatCover(int albumId, String uuid, int token) {
        this.albumId = albumId;
        this.uuid = uuid;
        this.token = token;
    }

    /** Called while the player is composed. */
    public static void show(int albumId, String uuid) {
        if (uuid == null || uuid.length() == 0 || uuid.equals(requested)) return;
        requested = uuid;
        LOADER.execute(new BeatCover(albumId, uuid, ++newest));
    }

    public void run() {
        try {
            if (loaded == null) request();
            else keep(loaded);
        } catch (Throwable t) {
            Log.w("BeatPulse", "No cover", t);
            failed();
        }
    }

    private void request() throws Exception {
        Context app = (Context) Class.forName("android.app.ActivityThread").getMethod("currentApplication").invoke(null);
        coil.e loader = ((CoilImageLoader) ((ud0.b.a) app).a().a()).a;  // MARKER: R8 coil.e ud0.b.a
        pd0.g tidal = new pd0.g(app, new b.a(String.valueOf(albumId), uuid),  // MARKER: R8 pd0.g b.a
                null, null, false, null, null, false);
        coil.request.h.a req = coil.request.h.a(com.tidal.android.image.coil.c.a(tidal, null));  // MARKER: R8 h.a coil.c.a
        coil.request.b d = req.b;  // MARKER: R8 req.b
        req.b = new coil.request.b(d.a, d.b, d.c, d.d, d.e, d.f, d.g, d.h,  // MARKER: R8 req.b d.a d.b d.c d.d d.e d.f d.g d.h
                d.i, d.j, CachePolicy.DISABLED);  // MARKER: R8 d.i d.j
        req.d = this;  // MARKER: R8 req.d
        loader.b(req.a());  // MARKER: R8 req.a
    }

    /** Loaded. Main thread, so the work goes back to the loader's. */
    public void a(Drawable drawable) {
        if (drawable == null) {
            failed();
            return;
        }
        loaded = drawable;
        LOADER.execute(this);
    }

    /** Started. */
    public void b(Drawable placeholder) {}

    /** Not available. */
    public void c(Drawable error) {
        failed();
    }

    /** The next composition may ask again. */
    private void failed() {
        if (token == newest) requested = null;
    }

    private void keep(Drawable drawable) {
        loaded = null;
        if (token != newest) return; // the user has moved on
        Bitmap b = drawable instanceof BitmapDrawable ? ((BitmapDrawable) drawable).getBitmap() : null;
        if (b == null) {
            b = Bitmap.createBitmap(SIZE, SIZE, Bitmap.Config.ARGB_8888);
            drawable.setBounds(0, 0, SIZE, SIZE);
            drawable.draw(new Canvas(b));
        } else if (b.getConfig() != Bitmap.Config.ARGB_8888) {
            b = b.copy(Bitmap.Config.ARGB_8888, false);
        }
        // Halving step by step keeps fine patterns from flickering in
        while (Math.min(b.getWidth(), b.getHeight()) >= SIZE * 4) {
            b = Bitmap.createScaledBitmap(b, b.getWidth() / 2, b.getHeight() / 2, true);
        }
        current = Bitmap.createScaledBitmap(b, SIZE, SIZE, true);
    }
}
