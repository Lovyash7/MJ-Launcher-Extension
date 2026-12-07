package git.artdeell.mojo.ext;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.preference.ListPreference;
import androidx.preference.PreferenceViewHolder;

/** Renderer ListPreference with a gear button on the right side that opens "Renderer Configuration". */
public class RendererListPreference extends ListPreference {
    public RendererListPreference(Context c) { super(c); }
    public RendererListPreference(Context c, AttributeSet a) { super(c, a); }
    public RendererListPreference(Context c, AttributeSet a, int d) { super(c, a, d); }
    public RendererListPreference(Context c, AttributeSet a, int d, int e) { super(c, a, d, e); }

    @Override
    public void onBindViewHolder(PreferenceViewHolder holder) {
        super.onBindViewHolder(holder);
        View f = holder.findViewById(android.R.id.widget_frame);
        if (!(f instanceof ViewGroup)) return;
        ViewGroup frame = (ViewGroup) f;
        final Context ctx = getContext();
        // Like Zalith: the gear only exists for renderers that actually declare settings.
        ExtRenderers.Info sel = ExtRenderers.find(getValue());
        if (sel == null || sel.defs.isEmpty()) {
            frame.setVisibility(View.GONE);
            return;
        }
        frame.setVisibility(View.VISIBLE);
        if (frame.getChildCount() == 0) {
            ImageView iv = new ImageView(ctx);
            iv.setImageResource(0x7f0800a5); // ic_px_sliders (Mojo's own icon set)
            int pad = (int) (8 * ctx.getResources().getDisplayMetrics().density);
            iv.setPadding(pad, pad, pad, pad);
            iv.setContentDescription(L.s(ctx, "ext_cfg_title"));
            iv.setTag("ext_cfg");
            frame.addView(iv, new ViewGroup.LayoutParams(
                    (int) (44 * ctx.getResources().getDisplayMetrics().density),
                    (int) (44 * ctx.getResources().getDisplayMetrics().density)));
        }
        View btn = frame.getChildAt(0);
        btn.setClickable(true);
        btn.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                RendererConfigDialog.show(v.getContext());
            }
        });
    }
}
