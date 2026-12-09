package git.artdeell.mojo.ext.browser;

import android.app.Activity;
import android.app.Dialog;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.kdt.mcgui.MineButton;
import git.artdeell.mojo.ext.browser.PxDialog;
import git.artdeell.mojo.instances.Instance;
import git.artdeell.mojo.instances.Instances;
import git.artdeell.mojo.modding.modpacks.models.Constants;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes3.dex */
final class InstallDialog {
    private static final ExecutorService IO = Executors.newCachedThreadPool();
    private static final Handler UI = new Handler(Looper.getMainLooper());

    static final class Inst {
        String gameDir;
        String name;
        String versionId;

        Inst() {
        }
    }

    static final class Dep {
        PxCheck check;
        long downloads;
        String projectId;
        String source;
        String title;
        String versionId = "";
        String desc = "";
        String icon = "";
        String typeLabel = "Mod";

        Dep() {
        }
    }

    private InstallDialog() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean dead(Activity activity) {
        return activity.isFinishing() || activity.isDestroyed();
    }

    static void show(final Activity activity, final JSONObject jSONObject, final int i, final JSONObject jSONObject2, final String str, final String str2, final String str3) {
        final boolean z = i == 1;
        final PxDialog.Progress progress = PxDialog.progress(activity, Tr.t("Mohon tunggu"), Tr.t("Menyiapkan konfirmasi..."), null, null);
        IO.execute(new Runnable() { // from class: git.artdeell.mojo.ext.browser.InstallDialog.1
            @Override // java.lang.Runnable
            public void run() {
                final ArrayList arrayList = new ArrayList();
                if (!z) {
                    try {
                        for (Instance instance : Instances.loadAllInstances()) {
                            Inst inst = new Inst();
                            inst.name = instance.name == null ? Tr.t("(tanpa nama)") : instance.name;
                            inst.versionId = instance.versionId == null ? "" : instance.versionId;
                            if (instance.getGameDirectory() != null) {
                                inst.gameDir = instance.getGameDirectory().getAbsolutePath();
                                arrayList.add(inst);
                            }
                        }
                    } catch (Throwable th) {
                    }
                }
                final ArrayList arrayList2 = new ArrayList();
                if (i == 0) {
                    InstallDialog.loadDeps(jSONObject, jSONObject2, arrayList2);
                }
                InstallDialog.UI.post(new Runnable() { // from class: git.artdeell.mojo.ext.browser.InstallDialog.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            progress.dismiss();
                        } catch (Throwable th2) {
                        }
                        if (!InstallDialog.dead(activity)) {
                            InstallDialog.build(activity, jSONObject, i, jSONObject2, str, str2, str3, arrayList, arrayList2);
                        }
                    }
                });
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void loadDeps(JSONObject jSONObject, JSONObject jSONObject2, List<Dep> list) {
        JSONArray jSONArray;
        JSONArray optJSONArray = jSONObject2.optJSONArray("dependencies");
        if (optJSONArray != null) {
            boolean isCf = ContentApi.isCf(jSONObject);
            ArrayList arrayList = new ArrayList();
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            ArrayList arrayList2 = new ArrayList();
            for (int i = 0; i < optJSONArray.length(); i++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                if (optJSONObject != null && Constants.MODRINTH_FILE_ENV_REQUIRED.equals(optJSONObject.optString("dependency_type")) && !optJSONObject.isNull("project_id")) {
                    String optString = optJSONObject.optString("project_id");
                    if (optString.length() != 0 && linkedHashSet.add(optString)) {
                        arrayList.add(optString);
                        arrayList2.add(optJSONObject.isNull("version_id") ? "" : optJSONObject.optString("version_id"));
                    }
                }
            }
            if (!arrayList.isEmpty()) {
                JSONArray jSONArray2 = null;
                try {
                    jSONArray2 = isCf ? CfClient.projectsInfo(arrayList) : ModrinthClient.projects(arrayList);
                    jSONArray = jSONArray2;
                } catch (Throwable th) {
                    jSONArray = jSONArray2;
                }
                int i2 = 0;
                while (true) {
                    int i3 = i2;
                    if (i3 < arrayList.size()) {
                        Dep dep = new Dep();
                        dep.source = isCf ? "CurseForge" : "Modrinth";
                        dep.projectId = (String) arrayList.get(i3);
                        dep.versionId = (String) arrayList2.get(i3);
                        dep.title = Tr.t("Dependensi ") + ((String) arrayList.get(i3));
                        if (jSONArray != null) {
                            int i4 = 0;
                            while (true) {
                                int i5 = i4;
                                if (i5 < jSONArray.length()) {
                                    JSONObject optJSONObject2 = jSONArray.optJSONObject(i5);
                                    if (optJSONObject2 != null) {
                                        if (((String) arrayList.get(i3)).equals(isCf ? optJSONObject2.optString("project_id") : optJSONObject2.optString("id"))) {
                                            dep.title = isCf ? optJSONObject2.optString("title") : optJSONObject2.optString("title");
                                            dep.desc = optJSONObject2.optString("description");
                                            dep.icon = optJSONObject2.optString("icon_url");
                                            dep.downloads = optJSONObject2.optLong("downloads");
                                            if (isCf) {
                                                dep.typeLabel = optJSONObject2.optString("type_label", "Mod");
                                            } else {
                                                dep.typeLabel = labelOf(optJSONObject2.optString("project_type"));
                                            }
                                        }
                                    }
                                    i4 = i5 + 1;
                                }
                            }
                        }
                        list.add(dep);
                        i2 = i3 + 1;
                    } else {
                        return;
                    }
                }
            }
        }
    }

    private static String labelOf(String str) {
        if ("modpack".equals(str)) {
            return "Modpack";
        }
        if ("shader".equals(str)) {
            return "Shader";
        }
        if ("resourcepack".equals(str)) {
            return "Resource Pack";
        }
        return "Mod";
    }

    private static LinearLayout.LayoutParams lp(int i, int i2, Activity activity, int i3, int i4, int i5, int i6) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(i, i2);
        layoutParams.setMargins(Ui.dp(activity, i3), Ui.dp(activity, i4), Ui.dp(activity, i5), Ui.dp(activity, i6));
        return layoutParams;
    }

    private static TextView sectionTitle(Activity activity, String str) {
        TextView text = Ui.text(activity, str, 16.0f, Ui.textPrimary(activity), true);
        text.setPadding(0, Ui.dp(activity, 10.0f), 0, Ui.dp(activity, 8.0f));
        return text;
    }

    private static View header(Activity activity, JSONObject jSONObject, int i) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setPadding(Ui.dp(activity, 10.0f), Ui.dp(activity, 10.0f), Ui.dp(activity, 10.0f), Ui.dp(activity, 10.0f));
        linearLayout.setBackground(Ui.flat(Ui.row(activity)));
        ImageView imageView = new ImageView(activity);
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        Img.load(imageView, jSONObject.optString("icon_url"));
        linearLayout.addView(imageView, lp(Ui.dp(activity, 60.0f), Ui.dp(activity, 60.0f), activity, 0, 0, 12, 0));
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        LinearLayout linearLayout3 = new LinearLayout(activity);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        TextView text = Ui.text(activity, ContentApi.isCf(jSONObject) ? "CurseForge" : "Modrinth", 12.0f, Ui.accent(activity), true);
        TextView text2 = Ui.text(activity, ContentApi.LABELS[i], 12.0f, Ui.textSecondary(activity), true);
        linearLayout3.addView(text);
        linearLayout3.addView(text2, lp(-2, -2, activity, 10, 0, 0, 0));
        linearLayout2.addView(linearLayout3);
        TextView text3 = Ui.text(activity, jSONObject.optString("title"), 18.0f, Ui.textPrimary(activity), true);
        text3.setMaxLines(2);
        text3.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(text3);
        TextView text4 = Ui.text(activity, jSONObject.optString("description"), 13.0f, Ui.textSecondary(activity), false);
        text4.setMaxLines(2);
        text4.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(text4);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        return linearLayout;
    }

    private static View depRow(Activity activity, final Dep dep) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(Ui.dp(activity, 10.0f), Ui.dp(activity, 10.0f), Ui.dp(activity, 10.0f), Ui.dp(activity, 10.0f));
        linearLayout.setBackground(Ui.flat(Ui.row(activity)));
        dep.check = new PxCheck(activity, true);
        linearLayout.addView(dep.check, lp(Ui.dp(activity, 30.0f), Ui.dp(activity, 30.0f), activity, 0, 0, 10, 0));
        ImageView imageView = new ImageView(activity);
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        Img.load(imageView, dep.icon);
        linearLayout.addView(imageView, lp(Ui.dp(activity, 48.0f), Ui.dp(activity, 48.0f), activity, 0, 0, 10, 0));
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        LinearLayout linearLayout3 = new LinearLayout(activity);
        linearLayout3.setOrientation(0);
        linearLayout3.addView(Ui.text(activity, dep.source, 12.0f, Ui.accent(activity), true));
        linearLayout3.addView(Ui.text(activity, dep.typeLabel, 12.0f, Ui.textSecondary(activity), true), lp(-2, -2, activity, 10, 0, 0, 0));
        linearLayout2.addView(linearLayout3);
        TextView text = Ui.text(activity, dep.title, 16.0f, Ui.textPrimary(activity), true);
        text.setMaxLines(1);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(text);
        if (dep.desc.length() > 0) {
            TextView text2 = Ui.text(activity, dep.desc, 12.0f, Ui.textSecondary(activity), false);
            text2.setMaxLines(2);
            text2.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout2.addView(text2);
        }
        if (dep.downloads > 0) {
            TextView iconText = Ui.iconText(activity, "ic_px_mj_download", ContentBrowserActivity.fmtCount(dep.downloads), 12.0f, Ui.textSecondary(activity), false, 20.0f);
            iconText.setPadding(0, Ui.dp(activity, 4.0f), 0, 0);
            linearLayout2.addView(iconText);
        }
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        Ui.click(linearLayout, new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.InstallDialog.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Dep.this.check.toggle();
            }
        });
        return linearLayout;
    }

    private static View instRow(Activity activity, Inst inst, final PxCheck pxCheck) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(Ui.dp(activity, 10.0f), Ui.dp(activity, 12.0f), Ui.dp(activity, 10.0f), Ui.dp(activity, 12.0f));
        linearLayout.setBackground(Ui.flat(Ui.row(activity)));
        linearLayout.addView(pxCheck, lp(Ui.dp(activity, 30.0f), Ui.dp(activity, 30.0f), activity, 0, 0, 12, 0));
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        TextView text = Ui.text(activity, inst.name, 16.0f, Ui.textPrimary(activity), true);
        text.setMaxLines(1);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(text);
        if (inst.versionId.length() > 0) {
            TextView text2 = Ui.text(activity, inst.versionId, 12.0f, Ui.textSecondary(activity), false);
            text2.setMaxLines(1);
            text2.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout2.addView(text2);
        }
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        Ui.click(linearLayout, new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.InstallDialog.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PxCheck.this.toggle();
            }
        });
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void build(final Activity activity, final JSONObject jSONObject, final int i, final JSONObject jSONObject2, final String str, final String str2, String str3, final List<Inst> list, final List<Dep> list2) {
        boolean z = i == 1;
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(Ui.flatBorder(Ui.color(activity, "background_material_dark", -13619152), Ui.panel(activity), Ui.dp(activity, 2.0f)));
        linearLayout.setPadding(Ui.dp(activity, 14.0f), Ui.dp(activity, 12.0f), Ui.dp(activity, 14.0f), Ui.dp(activity, 12.0f));
        ScrollView scrollView = new ScrollView(activity);
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        scrollView.addView(linearLayout2);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        linearLayout2.addView(header(activity, jSONObject, i));
        TextView text = Ui.text(activity, Tr.t("Versi: ") + jSONObject2.optString("name", jSONObject2.optString("version_number")) + (str != null ? "   ·   MC " + str : ""), 12.0f, Ui.textSecondary(activity), false);
        text.setPadding(0, Ui.dp(activity, 8.0f), 0, 0);
        linearLayout2.addView(text);
        final ArrayList arrayList = new ArrayList();
        if (z) {
            TextView text2 = Ui.text(activity, Tr.t("Modpack akan dipasang sebagai instance baru memakai pemasang modpack bawaan launcher. Progresnya tampil di bagian bawah layar utama launcher."), 13.0f, Ui.textSecondary(activity), false);
            text2.setPadding(0, Ui.dp(activity, 12.0f), 0, 0);
            linearLayout2.addView(text2);
        } else {
            if (!list2.isEmpty()) {
                linearLayout2.addView(sectionTitle(activity, Tr.t("Dependensi")));
                Iterator<Dep> it = list2.iterator();
                while (it.hasNext()) {
                    linearLayout2.addView(depRow(activity, it.next()), lp(-1, -2, activity, 0, 0, 0, 6));
                }
            }
            linearLayout2.addView(sectionTitle(activity, Tr.t("Instal untuk versi game mana?")));
            if (list.isEmpty()) {
                linearLayout2.addView(Ui.text(activity, Tr.t("Belum ada instance. Buat instance dulu."), 13.0f, Ui.textSecondary(activity), false));
            }
            for (Inst inst : list) {
                PxCheck pxCheck = new PxCheck(activity, inst.name.equals(str3));
                arrayList.add(pxCheck);
                linearLayout2.addView(instRow(activity, inst, pxCheck), lp(-1, -2, activity, 0, 0, 0, 6));
            }
        }
        final Dialog base = PxDialog.base(activity, linearLayout);
        LinearLayout linearLayout3 = new LinearLayout(activity);
        linearLayout3.setOrientation(0);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = Ui.dp(activity, 10.0f);
        linearLayout.addView(linearLayout3, layoutParams);
        MineButton button = Ui.button(activity, Tr.t("Batal"));
        button.setOnClickListener(new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.InstallDialog.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                base.dismiss();
            }
        });
        MineButton button2 = Ui.button(activity, z ? Tr.t("Pasang") : Tr.t("Instal"));
        final boolean z2 = z;
        button2.setOnClickListener(new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.InstallDialog.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (z2) {
                    base.dismiss();
                    InstallHelper.startModpack(activity, jSONObject, jSONObject2, str);
                    return;
                }
                ArrayList arrayList2 = new ArrayList();
                for (int i2 = 0; i2 < list.size(); i2++) {
                    if (((PxCheck) arrayList.get(i2)).isChecked()) {
                        arrayList2.add((Inst) list.get(i2));
                    }
                }
                if (arrayList2.isEmpty()) {
                    Toast.makeText(activity, Tr.t("Pilih minimal satu instance tujuan."), 0).show();
                    return;
                }
                ArrayList arrayList3 = new ArrayList();
                for (Dep dep : list2) {
                    if (dep.check != null && dep.check.isChecked()) {
                        arrayList3.add(dep);
                    }
                }
                base.dismiss();
                InstallHelper.run(activity, jSONObject, i, jSONObject2, arrayList2, arrayList3, str, str2);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams2.rightMargin = Ui.dp(activity, 6.0f);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams3.leftMargin = Ui.dp(activity, 6.0f);
        linearLayout3.addView(button, layoutParams2);
        linearLayout3.addView(button2, layoutParams3);
        base.show();
        PxDialog.sizeWindow(activity, base, true);
    }
}
