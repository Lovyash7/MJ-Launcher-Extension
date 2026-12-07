package git.artdeell.mojo.ext;

import android.content.Context;
import android.util.AttributeSet;
import git.artdeell.mojo.prefs.CustomSeekBarPreference;

/** Mojo-style seekbar for the global speed (25..100 = 0.25..1.0). */
public class SpeedPreference extends CustomSeekBarPreference {
    public SpeedPreference(Context c) { super(c); setSuffix("%"); }
    public SpeedPreference(Context c, AttributeSet a) { super(c, a); setSuffix("%"); }
    public SpeedPreference(Context c, AttributeSet a, int d) { super(c, a, d); setSuffix("%"); }
    public SpeedPreference(Context c, AttributeSet a, int d, int e) { super(c, a, d, e); setSuffix("%"); }
}
