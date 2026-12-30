package radiant;

import android.content.Context;
import android.content.SharedPreferences;
import android.media.MediaMetadata;
import android.media.session.MediaController;
import android.media.session.MediaSession;
import android.media.session.PlaybackState;
import android.os.Handler;
import android.os.Looper;
import android.support.v4.media.session.MediaSessionCompat;
import android.util.Log;
import com.aspiro.wamp.model.Album;
import com.aspiro.wamp.model.Artist;
import com.aspiro.wamp.model.MediaItem;
import com.aspiro.wamp.model.Playlist;
import com.aspiro.wamp.model.Video;
import com.aspiro.wamp.playqueue.source.model.PlaylistSource;
import com.aspiro.wamp.playqueue.source.model.Source;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/**
 * Shows what TIDAL plays as "Listening to" in Discord. Follows the media session, reads the song from the play queue
 * and hands the activity to {@link DiscordRpc}. Everything here runs on the main thread, except {@link #playlist} and
 * the switch. The idea and the look come from Inrixia's DiscordRPC plugin for TidaLuna.
 */
public final class DiscordPresence extends MediaController.Callback implements Runnable {
    private static final String TAG = "RLDiscord";
    /** Public identifier from the Discord Developer Portal, not a secret. 0 turns the patch off. */
    private static final long APPLICATION_ID = 1586693702502449232L;
    /** Uploaded to that application as a Rich Presence asset. */
    private static final String PAUSED_ICON = "paused-icon";

    private static final int LISTENING = 2;
    private static final int STATUS_NAME = 0;
    private static final int MAX_TEXT = 127;
    private static final long DEBOUNCE_MS = 300L;
    /** The queue and the position may lag behind the session when the song changes. */
    private static final long RECHECK_MS = 2500L;
    private static final long TOLERANCE_MS = 1500L;
    private static final int MAX_PLAYLISTS = 200;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static DiscordPresence instance;

    private final MediaController controller;
    private final zh.e queue;  // MARKER: R8 zh.e
    private final DiscordRpc rpc;
    private final String text;
    private final boolean showPaused;
    private final boolean showArtist;
    private final boolean showPlaylist;

    /** Opening TIDAL alone publishes nothing. */
    private boolean played;
    private boolean recheck;
    private String sentKey;
    private long sentStart;

    private DiscordPresence(Context context, MediaSession.Token token, zh.e queue, String text,  // MARKER: R8 zh.e
            boolean showPaused, boolean showArtist, boolean showPlaylist) {
        this.controller = new MediaController(context, token);
        this.queue = queue;
        this.rpc = new DiscordRpc(context, APPLICATION_ID);
        this.text = text;
        this.showPaused = showPaused;
        this.showArtist = showArtist;
        this.showPlaylist = showPlaylist;
    }

    /** Called when the music service has made its session. */
    public static void start(Context service, MediaSessionCompat session, Object queue, String text,
            boolean showPaused, boolean showArtist, boolean showPlaylist) {
        if (APPLICATION_ID == 0L) return;
        try {
            if (instance != null) instance.close();
            Object token = session.getSessionToken().getToken();
            instance = new DiscordPresence(service.getApplicationContext(), (MediaSession.Token) token,
                    (zh.e) queue, text, showPaused, showArtist, showPlaylist);  // MARKER: R8 zh.e
            instance.controller.registerCallback(instance, MAIN);
            instance.schedule();
        } catch (Throwable t) {
            Log.w(TAG, "start failed", t);
        }
    }

    /** Called when a playlist becomes the source of the queue, which itself does not know who may see it. */
    public static void playlist(Playlist playlist) {
        if (APPLICATION_ID == 0L) return;
        try {
            String uuid = playlist.getUuid();
            SharedPreferences known = publicPlaylists();
            boolean visible = playlist.getPublicPlaylist() || "PUBLIC".equals(playlist.getSharingLevel());
            if (uuid == null || known.contains(uuid) == visible) return;
            SharedPreferences.Editor edit = known.edit();
            if (known.getAll().size() >= MAX_PLAYLISTS) edit.clear();
            if (visible) edit.putBoolean(uuid, true);
            else edit.remove(uuid);
            edit.apply();
        } catch (Throwable t) {
            Log.w(TAG, "playlist failed", t);
        }
    }

    private static SharedPreferences publicPlaylists() throws Exception {
        return prefs("rl_discord_playlists");
    }

    private static SharedPreferences prefs(String name) throws Exception {
        Context app = (Context) Class.forName("android.app.ActivityThread").getMethod("currentApplication").invoke(null);
        return app.getSharedPreferences(name, Context.MODE_PRIVATE);
    }

    /** The switch in TIDAL's settings, on until the user turns it off. */
    static boolean isEnabled() {
        try {
            return prefs("rl_discord").getBoolean("enabled", true);
        } catch (Throwable t) {
            return true;
        }
    }

    static void setEnabled(boolean on) {
        try {
            prefs("rl_discord").edit().putBoolean("enabled", on).apply();
        } catch (Throwable t) {
            Log.w(TAG, "switch failed", t);
        }
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                if (instance != null) instance.schedule();
            }
        });
    }

    @Override
    public void onPlaybackStateChanged(PlaybackState state) {
        schedule();
    }

    @Override
    public void onMetadataChanged(MediaMetadata metadata) {
        schedule();
    }

    @Override
    public void onSessionDestroyed() {
        close();
        if (instance == this) instance = null;
    }

    private void close() {
        MAIN.removeCallbacks(this);
        controller.unregisterCallback(this);
        rpc.stop();
    }

    private void schedule() {
        recheck = true;
        MAIN.removeCallbacks(this);
        MAIN.postDelayed(this, DEBOUNCE_MS);
    }

    @Override
    public void run() {
        try {
            update();
        } catch (Throwable t) {
            Log.w(TAG, "update failed", t);
        }
        if (recheck) {
            recheck = false;
            MAIN.postDelayed(this, RECHECK_MS);
        }
    }

    private void update() throws Exception {
        boolean playing = isPlaying();
        played |= playing;
        if (!isEnabled()) {
            rpc.disconnect();
            sentKey = null;
            return;
        }
        if (!played) return;
        if (!playing && !showPaused) {
            if (sentKey != null) rpc.show(null);
            sentKey = null;
            return;
        }
        com.aspiro.wamp.playqueue.q0 item = queue.getCurrentItem();  // MARKER: R8 q0
        MediaItem media = item == null ? null : item.getMediaItem();
        if (media == null) return;

        long now = System.currentTimeMillis();
        long start = now - queue.getCurrentMediaPosition();
        JSONObject activity = describe(media, playing);
        String key = activity.toString();
        if (key.equals(sentKey) && (!playing || Math.abs(start - sentStart) < TOLERANCE_MS)) return;
        sentKey = key;
        sentStart = start;

        JSONObject times = new JSONObject();
        if (!playing) {
            activity.put("timestamps", times.put("end", now));
        } else if (media.getDuration() > 0) {
            activity.put("timestamps", times.put("start", start).put("end", start + media.getDuration() * 1000L));
        }
        rpc.show(activity);
    }

    private boolean isPlaying() {
        PlaybackState state = controller.getPlaybackState();
        if (state == null) return false;
        switch (state.getState()) {
            case PlaybackState.STATE_PLAYING:
            case PlaybackState.STATE_BUFFERING:
            case PlaybackState.STATE_FAST_FORWARDING:
            case PlaybackState.STATE_REWINDING:
            case PlaybackState.STATE_SKIPPING_TO_NEXT:
            case PlaybackState.STATE_SKIPPING_TO_PREVIOUS:
                return true;
            default:
                return false;
        }
    }

    /** Everything but the times. */
    private JSONObject describe(MediaItem media, boolean playing) throws JSONException {
        String title = media.getDisplayTitle();
        String names = media.getArtistNames();
        if (names == null || names.isEmpty()) names = "Unknown Artist";
        Album album = media.getAlbum();
        String albumTitle = album == null || album.getTitle() == null ? "" : album.getTitle();
        Artist artist = media.getMainArtist();
        String artistUrl = artist == null ? null : "https://tidal.com/artist/" + artist.getId() + "/u";
        String url = "https://tidal.com/" + (media instanceof Video ? "video" : "track") + "/" + media.getId() + "/u";

        String status = text.replace("{artist}", names).replace("{track}", title == null ? "" : title)
                .replace("{album}", albumTitle);

        JSONObject assets = new JSONObject();
        if (!playing) {
            assets.put("small_image", PAUSED_ICON).put("small_text", "Paused");
        } else if (showArtist && artist != null && image(artist.getPicture(), 320) != null) {
            assets.put("small_image", image(artist.getPicture(), 320))
                    .put("small_text", fit(artist.getName()))
                    .put("small_url", artistUrl);
        }
        if (album != null) {
            assets.put("large_image", image(album.getCover(), 1280))
                    .put("large_text", fit(albumTitle))
                    .put("large_url", "https://tidal.com/album/" + album.getId() + "/u");
        }

        JSONArray buttons = new JSONArray().put(button("Play Song", url));
        String playlist = showPlaylist ? publicPlaylist() : null;
        if (playlist != null) buttons.put(button("Playlist", "https://tidal.com/browse/playlist/" + playlist));

        return new JSONObject()
                .put("type", LISTENING)
                .put("status_display_type", STATUS_NAME)
                .put("name", fit(status))
                .put("details", fit(title))
                .put("details_url", url)
                .put("state", fit(names))
                .put("state_url", artistUrl)
                .put("assets", assets)
                .put("buttons", buttons);
    }

    /** The playlist that plays, unless others cannot open it. */
    private String publicPlaylist() {
        try {
            Source source = queue.a();  // MARKER: R8 zh.e.a
            if (!(source instanceof PlaylistSource)) return null;
            String uuid = source.getItemId();
            return publicPlaylists().contains(uuid) ? uuid : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static JSONObject button(String label, String url) throws JSONException {
        return new JSONObject().put("label", label).put("url", url);
    }

    private static String image(String uuid, int size) {
        if (uuid == null || uuid.isEmpty()) return null;
        return "https://resources.tidal.com/images/" + uuid.replace('-', '/') + "/" + size + "x" + size + ".jpg";
    }

    /** Discord takes from 2 to 128 characters. Null leaves the field out. */
    static String fit(String s) {
        if (s == null || s.isEmpty()) return null;
        if (s.length() < 2) return s + " ";
        if (s.length() < MAX_TEXT) return s;
        int end = MAX_TEXT - 3;
        if (Character.isHighSurrogate(s.charAt(end - 1))) end--;
        return s.substring(0, end) + "...";
    }
}
