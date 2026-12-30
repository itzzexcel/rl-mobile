package radiant;

import android.util.Log;
import com.aspiro.wamp.settings.l;
import com.aspiro.wamp.settings.u;
import io.reactivex.Maybe;
import java.util.ArrayList;

/** The switch in TIDAL's audio settings that turns {@link DiscordPresence} on and off without patching again. */
public final class DiscordSwitch implements l, yl0.a {  // MARKER: R8 settings.l, jm.g, yl0.a
    /** One for all pages: TIDAL finds the row to redraw by comparing what it shows, the click included. */
    private static DiscordSwitch instance;

    private jm.g.a shown;

    private DiscordSwitch() {
        b();
    }

    /** Called with the rows of the page, before they are shown. */
    public static void add(ArrayList rows) {
        try {
            if (instance == null) instance = new DiscordSwitch();
            rows.add(instance);
        } catch (Throwable t) {
            Log.w("RLDiscord", "no switch", t);
        }
    }

    @Override
    public l.a a() {
        return shown;
    }

    @Override
    public void b() {
        shown = new jm.g.a("Discord Rich Presence", "Show what you listen to on your Discord profile", null,
                DiscordPresence.isEnabled(), this);
    }

    /** The click. */
    @Override
    public Object invoke() {
        DiscordPresence.setEnabled(!DiscordPresence.isEnabled());
        return Maybe.just(new u.a(this));
    }
}
