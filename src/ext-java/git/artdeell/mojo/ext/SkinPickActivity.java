package git.artdeell.mojo.ext;

import android.app.Activity;
import android.content.Intent;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Bundle;
import android.widget.Toast;
import java.io.File;
import java.io.InputStream;

/** Invisible activity: lets the user pick a PNG, validates it and stores it for an offline account. */
public class SkinPickActivity extends Activity {
    public static Runnable onDone;
    private String user;
    private boolean cape;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        user = getIntent().getStringExtra("user");
        cape = getIntent().getBooleanExtra("cape", false);
        if (b != null) return;
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("image/png");
        try {
            startActivityForResult(i, 1);
        } catch (Throwable t) {
            Toast.makeText(this, L.s(this, "ext_no_picker"), Toast.LENGTH_LONG).show();
            finish();
        }
    }

    @Override
    protected void onActivityResult(int req, int res, Intent data) {
        super.onActivityResult(req, res, data);
        try {
            if (res == RESULT_OK && data != null && data.getData() != null) save(data.getData());
        } catch (Throwable t) {
            Toast.makeText(this, L.s(this, "ext_read_fail", String.valueOf(t.getMessage())), Toast.LENGTH_LONG).show();
        }
        finish();
    }

    private void save(Uri uri) throws Exception {
        File tmp = new File(getCacheDir(), "pick.png");
        InputStream in = getContentResolver().openInputStream(uri);
        try {
            OfflineSkin.copy(in, tmp);
        } finally {
            in.close();
        }
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(tmp.getAbsolutePath(), o);
        String err = OfflineSkin.validate(this, cape, o.outWidth, o.outHeight, o.outMimeType, tmp.length());
        if (err != null) {
            tmp.delete();
            Toast.makeText(this, err, Toast.LENGTH_LONG).show();
            return;
        }
        File dst = cape ? OfflineSkin.capeFile(this, user) : OfflineSkin.skinFile(this, user);
        dst.delete();
        if (!tmp.renameTo(dst)) {
            InputStream again = new java.io.FileInputStream(tmp);
            try {
                OfflineSkin.copy(again, dst);
            } finally {
                again.close();
            }
        }
        Toast.makeText(this, L.s(this, "ext_saved", L.s(this, cape ? "ext_cape" : "ext_skin"), o.outWidth, o.outHeight),
                Toast.LENGTH_SHORT).show();
        if (onDone != null) onDone.run();
    }
}
