package git.artdeell.mojo.ext.browser;

import android.content.Context;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;

/* loaded from: classes3.dex */
final class PxCheck extends FrameLayout {
    private boolean checked;
    private final ImageView mark;

    PxCheck(Context context, boolean z) {
        super(context);
        setBackground(Ui.flatBorder(Ui.bg(context), Ui.textSecondary(context), Ui.dp(context, 2.0f)));
        this.mark = Ui.iconView(context, "ic_px_mj_check", 22.0f, Ui.accent(context));
        addView(this.mark, new FrameLayout.LayoutParams(Ui.dp(context, 22.0f), Ui.dp(context, 22.0f), 17));
        setChecked(z);
        Ui.click(this, new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.PxCheck.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PxCheck.this.toggle();
            }
        });
    }

    boolean isChecked() {
        return this.checked;
    }

    void setChecked(boolean z) {
        this.checked = z;
        this.mark.setVisibility(z ? 0 : 4);
    }

    void toggle() {
        setChecked(!this.checked);
    }
}
