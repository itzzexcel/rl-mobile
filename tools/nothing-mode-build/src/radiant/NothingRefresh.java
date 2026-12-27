package radiant;

import android.app.Activity;
import android.app.Dialog;
import android.os.Build;
import android.util.Log;
import android.view.Display;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;

/** Asks Nothing OS to keep TIDAL at the fastest refresh rate of the screen instead of lowering it to save power. */
public final class NothingRefresh {
    private NothingRefresh() {}

    /** Called when the main activity is created. */
    public static void apply(Activity activity) {
        apply(activity.getWindow());
    }

    /** Called when a dialog starts: the player is one, with a window of its own. */
    public static void apply(Dialog dialog) {
        apply(dialog.getWindow());
    }

    private static void apply(Window window) {
        if (!"Nothing".equalsIgnoreCase(Build.MANUFACTURER) || Build.VERSION.SDK_INT < 30 || window == null) return;
        try {
            Display display = window.getWindowManager().getDefaultDisplay();
            Display.Mode now = display.getMode();
            float fastest = now.getRefreshRate();
            for (Display.Mode mode : display.getSupportedModes()) {
                if (mode.getPhysicalWidth() == now.getPhysicalWidth()
                        && mode.getPhysicalHeight() == now.getPhysicalHeight()) {
                    fastest = Math.max(fastest, mode.getRefreshRate());
                }
            }
            WindowManager.LayoutParams params = window.getAttributes();
            params.preferredRefreshRate = fastest;
            window.setAttributes(params);
            if (Build.VERSION.SDK_INT >= 35) {
                // Otherwise Android lowers the rate for slow or small movement, like the player's background
                window.setFrameRatePowerSavingsBalanced(false);
                window.getDecorView().setRequestedFrameRate(View.REQUESTED_FRAME_RATE_CATEGORY_HIGH);
            }
            Log.i("NothingMode", "Asked for " + fastest + " Hz");
        } catch (Throwable t) {
            Log.w("NothingMode", "Refresh rate left as it was", t);
        }
    }
}
