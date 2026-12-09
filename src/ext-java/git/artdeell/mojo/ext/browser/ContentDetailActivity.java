package git.artdeell.mojo.ext.browser;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.ColorDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.kdt.mcgui.MineButton;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TimeZone;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import net.objecthunter.exp4j.operator.Operator;
import org.apache.commons.compress.compressors.bzip2.BZip2Constants;
import org.apache.commons.io.IOUtils;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes3.dex */
public class ContentDetailActivity extends Activity {
    private static final int ST_INFO = 0;
    private static final int ST_MC = 1;
    private static final int ST_VER = 2;
    private FrameLayout content;
    private Group currentGroup;
    private String defLoader;
    private String defMc;
    private String gameDir;
    private JSONObject hit;
    private Bitmap iconBitmap;
    private String instName;
    private BaseAdapter mcAdapter;
    private TextView mcStatus;
    private JSONObject project;
    private String projectId;
    private String title;
    private TextView topTitle;
    private int typeIdx;
    private BaseAdapter verAdapter;
    private String versionsError;
    private JSONArray versionsJson;

    /* renamed from: io, reason: collision with root package name */
    private final ExecutorService f16io = Executors.newFixedThreadPool(3);
    private final Handler ui = new Handler(Looper.getMainLooper());
    private volatile boolean destroyed = false;
    private int state = 0;
    private boolean versionsLoading = false;
    private final List<Group> groups = new ArrayList();
    private final Map<String, Integer> mcOrder = new HashMap();
    private final Set<String> mcReleases = new HashSet();
    private boolean mcTagsLoaded = false;
    private boolean onlyRelease = true;
    private String mcQuery = "";
    private final List<Group> shownGroups = new ArrayList();
    private String channelFilter = null;
    private final List<JSONObject> shownVersions = new ArrayList();

    private static final class Group {
        String loader;
        String mc;
        int order;
        final List<JSONObject> versions;

        private Group() {
            this.versions = new ArrayList();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(float f) {
        return Ui.dp(this, f);
    }

    private LinearLayout.LayoutParams lp(int i, int i2) {
        return new LinearLayout.LayoutParams(i, i2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public LinearLayout.LayoutParams lpM(int i, int i2, int i3, int i4, int i5, int i6) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(i, i2);
        layoutParams.setMargins(dp(i3), dp(i4), dp(i5), dp(i6));
        return layoutParams;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toast(String str) {
        if (!this.destroyed) {
            Toast.makeText(this, str, 1).show();
        }
    }

    static String ago(String str) {
        String str2;
        if (str == null || str.length() < 19) {
            return "";
        }
        try {
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss", Locale.US);
            simpleDateFormat.setTimeZone(TimeZone.getTimeZone("UTC"));
            long currentTimeMillis = (System.currentTimeMillis() - simpleDateFormat.parse(str.substring(0, 19)).getTime()) / 1000;
            if (currentTimeMillis < 60) {
                str2 = Tr.t("baru saja");
            } else {
                long j = currentTimeMillis / 60;
                if (j < 60) {
                    str2 = j + Tr.t(" menit yang lalu");
                } else {
                    long j2 = j / 60;
                    if (j2 < 24) {
                        str2 = j2 + Tr.t(" jam yang lalu");
                    } else {
                        long j3 = j2 / 24;
                        if (j3 < 30) {
                            str2 = j3 + Tr.t(" hari yang lalu");
                        } else if (j3 < 365) {
                            str2 = (j3 / 30) + Tr.t(" bulan yang lalu");
                        } else {
                            str2 = (j3 / 365) + Tr.t(" tahun yang lalu");
                        }
                    }
                }
            }
            return str2;
        } catch (Throwable th) {
            return "";
        }
    }

    static String cleanMarkdown(String str) {
        if (str == null) {
            return "";
        }
        String trim = str.replace("\r", "").replaceAll("!\\[[^\\]]*\\]\\([^)]*\\)", "").replaceAll("(?s)<!--.*?-->", "").replaceAll("(?i)<br\\s*/?>", IOUtils.LINE_SEPARATOR_UNIX).replaceAll("(?i)</p>", "\n\n").replaceAll("(?i)</li>", IOUtils.LINE_SEPARATOR_UNIX).replaceAll("(?s)<[^>]*>", "").replace("&nbsp;", " ").replace("&amp;", "&").replace("&lt;", "<").replace("&gt;", ">").replace("&quot;", "\"").replace("&#39;", "'").replaceAll("\\[([^\\]]+)\\]\\([^)]*\\)", "$1").replaceAll("(?m)^#{1,6}\\s*", "").replaceAll("(?m)^\\s*[-*+]\\s+", "• ").replace("**", "").replace("__", "").replace("`", "").replaceAll("[ \\t]+\n", IOUtils.LINE_SEPARATOR_UNIX).replaceAll("\n{3,}", "\n\n").trim();
        if (trim.length() > 5000) {
            return trim.substring(0, 5000) + "\n...";
        }
        return trim;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String prettyLoader(String str) {
        if (str != null && str.length() != 0) {
            if ("neoforge".equals(str)) {
                return "NeoForge";
            }
            return Character.toUpperCase(str.charAt(0)) + str.substring(1);
        }
        return str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String favKey() {
        return Ui.favKey(this.typeIdx, this.hit.optString("source", "modrinth"), this.projectId);
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        CfClient.init(this);
        try {
            this.hit = new JSONObject(getIntent().getStringExtra("hit"));
            this.typeIdx = Math.max(0, Math.min(ContentApi.IDS.length - 1, getIntent().getIntExtra("type", 0)));
            this.instName = getIntent().getStringExtra("instName");
            this.gameDir = getIntent().getStringExtra("gameDir");
            this.defMc = getIntent().getStringExtra("defMc");
            this.defLoader = getIntent().getStringExtra("defLoader");
            this.projectId = this.hit.optString("project_id");
            this.title = this.hit.optString("title");
            LinearLayout linearLayout = new LinearLayout(this);
            linearLayout.setOrientation(1);
            linearLayout.setBackgroundColor(Ui.bg(this));
            linearLayout.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.1
                @Override // android.view.View.OnApplyWindowInsetsListener
                public WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                    view.setPadding(windowInsets.getSystemWindowInsetLeft(), windowInsets.getSystemWindowInsetTop(), windowInsets.getSystemWindowInsetRight(), windowInsets.getSystemWindowInsetBottom());
                    return windowInsets;
                }
            });
            LinearLayout linearLayout2 = new LinearLayout(this);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            linearLayout2.setPadding(dp(8.0f), dp(8.0f), dp(12.0f), dp(8.0f));
            ImageView iconView = Ui.iconView(this, "ic_px_arrow_left", 34.0f, Ui.textPrimary(this));
            iconView.setPadding(dp(12.0f), dp(4.0f), dp(16.0f), dp(4.0f));
            Ui.click(iconView, new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.2
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    ContentDetailActivity.this.onBackPressed();
                }
            });
            this.topTitle = Ui.text(this, "", 20.0f, Ui.textPrimary(this), true);
            linearLayout2.addView(iconView);
            Ui.backArrow(iconView);
            linearLayout2.addView(this.topTitle);
            linearLayout.addView(linearLayout2, lp(-1, -2));
            this.content = new FrameLayout(this);
            linearLayout.addView(this.content, new LinearLayout.LayoutParams(-1, 0, 1.0f));
            setContentView(linearLayout);
            showInfo();
            loadProject();
            loadMcTags();
            loadIcon(this.hit.optString("icon_url", ""));
        } catch (Throwable th) {
            finish();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.app.Activity
    protected void onDestroy() {
        this.destroyed = true;
        this.ui.removeCallbacksAndMessages(null);
        this.f16io.shutdownNow();
        super/*java.lang.System*/.getProperties();
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.state == 2) {
            showMcList();
        } else if (this.state == 1) {
            showInfo();
        } else {
            super.onBackPressed();
        }
    }

    private void loadProject() {
        this.f16io.execute(new Runnable() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.3
            @Override // java.lang.Runnable
            public void run() {
                final JSONObject jSONObject = null;
                try {
                    jSONObject = ContentApi.project(ContentDetailActivity.this.typeIdx, ContentDetailActivity.this.hit);
                } catch (Throwable th) {
                }
                ContentDetailActivity.this.ui.post(new Runnable() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.3.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (!ContentDetailActivity.this.destroyed && jSONObject != null) {
                            ContentDetailActivity.this.project = jSONObject;
                            if (ContentDetailActivity.this.state == 0) {
                                ContentDetailActivity.this.showInfo();
                            }
                        }
                    }
                });
            }
        });
    }

    private void loadMcTags() {
        this.f16io.execute(new Runnable() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.4
            @Override // java.lang.Runnable
            public void run() {
                final boolean z = false;
                final HashMap hashMap = new HashMap();
                final HashSet hashSet = new HashSet();
                try {
                    JSONArray gameVersions = ModrinthClient.gameVersions();
                    for (int i = 0; i < gameVersions.length(); i++) {
                        JSONObject jSONObject = gameVersions.getJSONObject(i);
                        String string = jSONObject.getString("version");
                        hashMap.put(string, Integer.valueOf(i));
                        if ("release".equals(jSONObject.optString("version_type"))) {
                            hashSet.add(string);
                        }
                    }
                    z = true;
                } catch (Throwable th) {
                }
                ContentDetailActivity.this.ui.post(new Runnable() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.4.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (!ContentDetailActivity.this.destroyed) {
                            ContentDetailActivity.this.mcOrder.putAll(hashMap);
                            ContentDetailActivity.this.mcReleases.addAll(hashSet);
                            ContentDetailActivity.this.mcTagsLoaded = z;
                            if (ContentDetailActivity.this.versionsJson != null) {
                                ContentDetailActivity.this.buildGroups();
                                if (ContentDetailActivity.this.state == 1) {
                                    ContentDetailActivity.this.applyMcFilter();
                                }
                            }
                        }
                    }
                });
            }
        });
    }

    private void loadIcon(final String str) {
        if (str != null && str.length() != 0) {
            this.f16io.execute(new Runnable() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.5
                @Override // java.lang.Runnable
                public void run() {
                    final Bitmap bitmap = null;
                    try {
                        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
                        httpURLConnection.setConnectTimeout(Operator.PRECEDENCE_POWER);
                        httpURLConnection.setReadTimeout(15000);
                        httpURLConnection.setRequestProperty("User-Agent", "MJLauncherExtension/1.0 (content browser)");
                        try {
                            if (httpURLConnection.getResponseCode() == 200) {
                                InputStream inputStream = httpURLConnection.getInputStream();
                                try {
                                    bitmap = BitmapFactory.decodeStream(inputStream);
                                } finally {
                                    inputStream.close();
                                }
                            }
                        } finally {
                            httpURLConnection.disconnect();
                        }
                    } catch (Throwable th) {
                    }
                    if (bitmap != null) {
                        ContentDetailActivity.this.ui.post(new Runnable() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.5.1
                            @Override // java.lang.Runnable
                            public void run() {
                                if (!ContentDetailActivity.this.destroyed) {
                                    ContentDetailActivity.this.iconBitmap = bitmap;
                                    if (ContentDetailActivity.this.state == 0) {
                                        ContentDetailActivity.this.showInfo();
                                    }
                                }
                            }
                        });
                    }
                }
            });
        }
    }

    private void loadVersions(final Runnable runnable) {
        if (this.versionsJson != null) {
            runnable.run();
        } else if (!this.versionsLoading) {
            this.versionsLoading = true;
            this.versionsError = null;
            this.f16io.execute(new Runnable() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.6
                @Override // java.lang.Runnable
                public void run() {
                    final String th;
                    final JSONArray jSONArray;
                    try {
                        jSONArray = ContentApi.versions(ContentDetailActivity.this.typeIdx, ContentDetailActivity.this.hit);
                        th = null;
                    } catch (Throwable th2) {
                        th = th2.getMessage() == null ? th2.toString() : th2.getMessage();
                        jSONArray = null;
                    }
                    ContentDetailActivity.this.ui.post(new Runnable() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.6.1
                        @Override // java.lang.Runnable
                        public void run() {
                            ContentDetailActivity.this.versionsLoading = false;
                            if (!ContentDetailActivity.this.destroyed) {
                                if (th != null) {
                                    ContentDetailActivity.this.versionsError = th;
                                } else {
                                    ContentDetailActivity.this.versionsJson = jSONArray;
                                    ContentDetailActivity.this.buildGroups();
                                }
                                runnable.run();
                            }
                        }
                    });
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildGroups() {
        boolean z;
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        boolean usesLoader = ContentApi.usesLoader(this.typeIdx);
        for (int i = 0; i < this.versionsJson.length(); i++) {
            JSONObject optJSONObject = this.versionsJson.optJSONObject(i);
            if (optJSONObject != null) {
                JSONArray optJSONArray = optJSONObject.optJSONArray("game_versions");
                JSONArray optJSONArray2 = optJSONObject.optJSONArray("loaders");
                if (optJSONArray != null) {
                    z = false;
                    for (int i2 = 0; i2 < optJSONArray.length(); i2++) {
                        String optString = optJSONArray.optString(i2);
                        if (optString.length() != 0) {
                            if (usesLoader && optJSONArray2 != null && optJSONArray2.length() > 0) {
                                for (int i3 = 0; i3 < optJSONArray2.length(); i3++) {
                                    addToGroup(linkedHashMap, optString, optJSONArray2.optString(i3), optJSONObject);
                                }
                                z = true;
                            } else {
                                addToGroup(linkedHashMap, optString, null, optJSONObject);
                                z = true;
                            }
                        }
                    }
                } else {
                    z = false;
                }
                if (!z) {
                    addToGroup(linkedHashMap, Tr.t("Lainnya"), null, optJSONObject);
                }
            }
        }
        this.groups.clear();
        this.groups.addAll(linkedHashMap.values());
        Collections.sort(this.groups, new Comparator<Group>() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.7
            @Override // java.util.Comparator
            public int compare(Group group, Group group2) {
                if (group.order != group2.order) {
                    return group.order < group2.order ? -1 : 1;
                }
                int compareTo = group.mc.compareTo(group2.mc);
                if (compareTo != 0) {
                    return -compareTo;
                }
                return (group.loader == null ? "" : group.loader).compareTo(group2.loader == null ? "" : group2.loader);
            }
        });
    }

    private void addToGroup(Map<String, Group> map, String str, String str2, JSONObject jSONObject) {
        int intValue;
        String str3 = str + "|" + (str2 == null ? "" : str2);
        Group group = map.get(str3);
        if (group == null) {
            Group group2 = new Group();
            group2.mc = str;
            group2.loader = str2;
            Integer num = this.mcOrder.get(str);
            if (Tr.t("Lainnya").equals(str)) {
                intValue = 200000;
            } else {
                intValue = num == null ? BZip2Constants.BASEBLOCKSIZE : num.intValue();
            }
            group2.order = intValue;
            map.put(str3, group2);
            group = group2;
        }
        group.versions.add(jSONObject);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isDefault(Group group) {
        if (this.defMc == null || !this.defMc.equals(group.mc)) {
            return false;
        }
        return group.loader == null || this.defLoader == null || this.defLoader.equals(group.loader);
    }

    private View panel(LinearLayout linearLayout) {
        linearLayout.setBackground(Ui.flat(Ui.panel(this)));
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showInfo() {
        String t;
        this.state = 0;
        this.topTitle.setText(Tr.t("Unduh - ") + ContentApi.LABELS[this.typeIdx]);
        this.content.removeAllViews();
        ScrollView scrollView = new ScrollView(this);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(12.0f), dp(4.0f), dp(12.0f), dp(20.0f));
        scrollView.addView(linearLayout);
        this.content.addView(scrollView);
        int textPrimary = Ui.textPrimary(this);
        int textSecondary = Ui.textSecondary(this);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setBackground(Ui.flat(Ui.panel(this)));
        linearLayout.addView(linearLayout2, lp(-1, -2));
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(dp(14.0f), dp(14.0f), dp(14.0f), dp(14.0f));
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout3.addView(Ui.iconText(this, "ic_px_mj_download", ContentBrowserActivity.fmtCount(this.project != null ? this.project.optLong("downloads") : this.hit.optLong("downloads")) + Tr.t(" unduhan"), 14.0f, textPrimary, true, 28.0f));
        if (this.project != null) {
            TextView iconText = Ui.iconText(this, "ic_px_mj_heart", ContentBrowserActivity.fmtCount(this.project.optLong("followers")) + Tr.t(" pengikut"), 14.0f, textPrimary, true, 28.0f);
            iconText.setPadding(0, dp(6.0f), 0, 0);
            linearLayout3.addView(iconText);
            String ago = ago(this.project.optString("updated"));
            if (ago.length() > 0) {
                TextView iconText2 = Ui.iconText(this, "ic_px_mj_clock", Tr.t("diperbarui ") + ago, 12.0f, textSecondary, false, 24.0f);
                iconText2.setPadding(0, dp(6.0f), 0, 0);
                linearLayout3.addView(iconText2);
            }
        }
        ImageView imageView = new ImageView(this);
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        if (this.iconBitmap != null) {
            imageView.setImageBitmap(this.iconBitmap);
        }
        linearLayout3.addView(imageView, lpM(dp(52.0f), dp(52.0f), 0, 14, 0, 0));
        TextView text = Ui.text(this, this.title, 20.0f, textPrimary, true);
        text.setPadding(0, dp(12.0f), 0, 0);
        linearLayout3.addView(text);
        String optString = this.hit.optString("author");
        if (optString.length() > 0) {
            linearLayout3.addView(Ui.text(this, Tr.t("oleh ") + optString, 12.0f, textSecondary, false));
        }
        String optString2 = this.project != null ? this.project.optString("description") : this.hit.optString("description");
        if (optString2.length() > 0) {
            TextView text2 = Ui.text(this, optString2, 14.0f, -2236963, false);
            text2.setPadding(0, dp(8.0f), 0, 0);
            linearLayout3.addView(text2);
        }
        JSONArray optJSONArray = this.project != null ? this.project.optJSONArray("categories") : this.hit.optJSONArray("categories");
        if (optJSONArray != null && optJSONArray.length() > 0) {
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < optJSONArray.length(); i++) {
                if (i > 0) {
                    sb.append(" · ");
                }
                sb.append(optJSONArray.optString(i));
            }
            TextView text3 = Ui.text(this, sb.toString(), 12.0f, Ui.accent(this), false);
            text3.setPadding(0, dp(8.0f), 0, 0);
            linearLayout3.addView(text3);
        }
        final ImageView imageView2 = new ImageView(this);
        imageView2.setScaleType(ImageView.ScaleType.FIT_CENTER);
        imageView2.setPadding(dp(8.0f), dp(8.0f), dp(8.0f), dp(8.0f));
        styleHeart(imageView2);
        Ui.click(imageView2, new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                boolean z = !Ui.isFav(ContentDetailActivity.this, ContentDetailActivity.this.favKey());
                Ui.setFav(ContentDetailActivity.this, ContentDetailActivity.this.favKey(), ContentDetailActivity.this.hit.toString(), z);
                ContentDetailActivity.this.styleHeart(imageView2);
                ContentDetailActivity.this.toast(z ? Tr.t("Ditambahkan ke favorit") : Tr.t("Dihapus dari favorit"));
            }
        });
        linearLayout2.addView(imageView2, lpM(dp(56.0f), dp(56.0f), 0, 0, 0, 0));
        String cleanMarkdown = cleanMarkdown(this.project != null ? this.project.optString("body") : "");
        if (cleanMarkdown.length() != 0 || optString2 == null || optString2.length() <= 0) {
            optString2 = cleanMarkdown;
        }
        if (optString2.length() > 0) {
            LinearLayout linearLayout4 = new LinearLayout(this);
            linearLayout4.setOrientation(1);
            linearLayout4.setPadding(dp(14.0f), dp(14.0f), dp(14.0f), dp(14.0f));
            panel(linearLayout4);
            linearLayout4.addView(Ui.text(this, Tr.t("Deskripsi lengkap"), 16.0f, textPrimary, true));
            TextView text4 = Ui.text(this, optString2, 14.0f, -2236963, false);
            text4.setPadding(0, dp(8.0f), 0, 0);
            text4.setLineSpacing(0.0f, 1.1f);
            linearLayout4.addView(text4);
            linearLayout.addView(linearLayout4, lpM(-1, -2, 0, 12, 0, 0));
        } else if (this.project == null) {
            TextView text5 = Ui.text(this, Tr.t("Memuat deskripsi..."), 13.0f, textSecondary, false);
            text5.setPadding(dp(4.0f), dp(12.0f), 0, 0);
            linearLayout.addView(text5);
        }
        MineButton button = Ui.button(this, Tr.t("Unduh"));
        button.setOnClickListener(new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ContentDetailActivity.this.showMcList();
            }
        });
        linearLayout.addView(button, lpM(-1, -2, 0, 12, 0, 0));
        if (this.typeIdx == 1) {
            t = Tr.t("Modpack akan dipasang sebagai instance baru");
        } else if (this.instName != null) {
            t = Tr.t("Tujuan: ") + this.instName + " / " + ContentApi.FOLDERS[this.typeIdx];
        } else {
            t = Tr.t("Belum ada instance dipilih (pilih di halaman pencarian)");
        }
        if (this.instName == null && this.typeIdx != 1) {
            textSecondary = -24960;
        }
        TextView text6 = Ui.text(this, t, 12.0f, textSecondary, false);
        text6.setGravity(17);
        linearLayout.addView(text6, lpM(-1, -2, 0, 6, 0, 0));
        List<String[]> arrayList = new ArrayList<>();
        String optString3 = this.project != null ? this.project.optString("slug") : this.hit.optString("slug");
        if (this.project != null && this.project.optString("link_project").length() > 0) {
            arrayList.add(new String[]{Tr.t("Link Project"), this.project.optString("link_project")});
        } else if (optString3.length() > 0 && !ContentApi.isCf(this.hit)) {
            arrayList.add(new String[]{Tr.t("Link Project"), "https://modrinth.com/" + ContentApi.IDS[this.typeIdx] + "/" + optString3});
        }
        if (this.project != null) {
            addLink(arrayList, Tr.t("Lihat Kode Sumber"), this.project.optString("source_url", ""));
            addLink(arrayList, Tr.t("Laporkan Masalah"), this.project.optString("issues_url", ""));
            addLink(arrayList, "Wiki", this.project.optString("wiki_url", ""));
            addLink(arrayList, "Discord", this.project.optString("discord_url", ""));
        }
        if (!arrayList.isEmpty()) {
            LinearLayout linearLayout5 = new LinearLayout(this);
            linearLayout5.setOrientation(1);
            linearLayout5.setPadding(dp(14.0f), dp(14.0f), dp(14.0f), dp(10.0f));
            panel(linearLayout5);
            linearLayout5.addView(Ui.text(this, Tr.t("Link Terkait"), 16.0f, textPrimary, true));
            int i2 = 0;
            while (true) {
                int i3 = i2;
                if (i3 < arrayList.size()) {
                    final String[] strArr = arrayList.get(i3);
                    TextView iconText3 = Ui.iconText(this, "ic_px_mj_link", strArr[0], 15.0f, Ui.accent(this), false, 26.0f);
                    iconText3.setPadding(0, dp(12.0f), 0, dp(4.0f));
                    Ui.click(iconText3, new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.10
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            try {
                                ContentDetailActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(strArr[1])));
                            } catch (ActivityNotFoundException e) {
                                ContentDetailActivity.this.toast(Tr.t("Tidak ada aplikasi untuk membuka link ini."));
                            }
                        }
                    });
                    linearLayout5.addView(iconText3);
                    i2 = i3 + 1;
                } else {
                    linearLayout.addView(linearLayout5, lpM(-1, -2, 0, 14, 0, 0));
                    return;
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void styleHeart(ImageView imageView) {
        boolean isFav = Ui.isFav(this, favKey());
        int identifier = getResources().getIdentifier(isFav ? "ic_px_mj_heart" : "ic_px_mj_heart_outline", "drawable", getPackageName());
        if (identifier != 0) {
            imageView.setImageResource(identifier);
        }
        imageView.setColorFilter(isFav ? -36955 : Ui.textPrimary(this));
    }

    private void addLink(List<String[]> list, String str, String str2) {
        if (str2 != null && str2.startsWith("http")) {
            list.add(new String[]{str, str2});
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showMcList() {
        this.state = 1;
        this.topTitle.setText(Tr.t("Pilih versi Minecraft"));
        this.content.removeAllViews();
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(12.0f), dp(4.0f), dp(12.0f), dp(8.0f));
        this.content.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        final TextView chip = Ui.chip(this, Tr.t("Hanya Menampilkan Versi Rilis"), this.onlyRelease);
        Ui.setChipIcon(this, chip, "ic_px_mj_check", this.onlyRelease, Ui.accent(this));
        Ui.click(chip, new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.11
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ContentDetailActivity.this.onlyRelease = !ContentDetailActivity.this.onlyRelease;
                Ui.styleChip(ContentDetailActivity.this, chip, ContentDetailActivity.this.onlyRelease);
                Ui.setChipIcon(ContentDetailActivity.this, chip, "ic_px_mj_check", ContentDetailActivity.this.onlyRelease, Ui.accent(ContentDetailActivity.this));
                ContentDetailActivity.this.applyMcFilter();
            }
        });
        linearLayout2.addView(chip, lpM(-2, -2, 0, 0, 8, 0));
        EditText editText = new EditText(this);
        editText.setHint(Tr.t("Cari Versi MC"));
        editText.setHintTextColor(Ui.textSecondary(this));
        editText.setTextColor(Ui.textPrimary(this));
        editText.setTextSize(14.0f);
        editText.setSingleLine(true);
        editText.setBackground(Ui.flat(Ui.row(this)));
        editText.setPadding(dp(12.0f), dp(8.0f), dp(12.0f), dp(8.0f));
        editText.setText(this.mcQuery);
        editText.addTextChangedListener(new TextWatcher() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.12
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                ContentDetailActivity.this.mcQuery = editable.toString().trim();
                ContentDetailActivity.this.applyMcFilter();
            }
        });
        linearLayout2.addView(editText, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(linearLayout2, lp(-1, -2));
        this.mcStatus = Ui.text(this, "", 13.0f, Ui.textSecondary(this), false);
        this.mcStatus.setPadding(dp(4.0f), dp(10.0f), dp(4.0f), dp(6.0f));
        linearLayout.addView(this.mcStatus);
        ListView listView = new ListView(this);
        listView.setDivider(null);
        listView.setSelector(new ColorDrawable(0));
        this.mcAdapter = new BaseAdapter() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.13
            @Override // android.widget.Adapter
            public int getCount() {
                return ContentDetailActivity.this.shownGroups.size();
            }

            @Override // android.widget.Adapter
            public Object getItem(int i) {
                return ContentDetailActivity.this.shownGroups.get(i);
            }

            @Override // android.widget.Adapter
            public long getItemId(int i) {
                return i;
            }

            @Override // android.widget.Adapter
            public View getView(int i, View view, ViewGroup viewGroup) {
                Group group = (Group) ContentDetailActivity.this.shownGroups.get(i);
                FrameLayout frameLayout = new FrameLayout(ContentDetailActivity.this);
                frameLayout.setPadding(0, ContentDetailActivity.this.dp(3.0f), 0, ContentDetailActivity.this.dp(3.0f));
                LinearLayout linearLayout3 = new LinearLayout(ContentDetailActivity.this);
                linearLayout3.setOrientation(0);
                linearLayout3.setGravity(16);
                linearLayout3.setBackground(Ui.flat(Ui.row(ContentDetailActivity.this)));
                Ui.ripple(linearLayout3);
                linearLayout3.setPadding(ContentDetailActivity.this.dp(16.0f), ContentDetailActivity.this.dp(14.0f), ContentDetailActivity.this.dp(16.0f), ContentDetailActivity.this.dp(14.0f));
                linearLayout3.addView(Ui.text(ContentDetailActivity.this, group.mc, 18.0f, Ui.textPrimary(ContentDetailActivity.this), true));
                if (group.loader != null) {
                    linearLayout3.addView(Ui.chip(ContentDetailActivity.this, ContentDetailActivity.prettyLoader(group.loader), true), ContentDetailActivity.this.lpM(-2, -2, 10, 0, 0, 0));
                }
                linearLayout3.addView(new View(ContentDetailActivity.this), new LinearLayout.LayoutParams(0, 1, 1.0f));
                linearLayout3.addView(Ui.text(ContentDetailActivity.this, group.versions.size() + Tr.t(" versi"), 13.0f, Ui.textSecondary(ContentDetailActivity.this), false));
                if (ContentDetailActivity.this.isDefault(group)) {
                    linearLayout3.addView(Ui.iconView(ContentDetailActivity.this, "ic_px_mj_check", 30.0f, Ui.accent(ContentDetailActivity.this)), ContentDetailActivity.this.lpM(ContentDetailActivity.this.dp(30.0f), ContentDetailActivity.this.dp(30.0f), 10, 0, 0, 0));
                }
                frameLayout.addView(linearLayout3);
                return frameLayout;
            }
        };
        listView.setAdapter((ListAdapter) this.mcAdapter);
        listView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.14
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                if (i >= 0 && i < ContentDetailActivity.this.shownGroups.size()) {
                    ContentDetailActivity.this.showVersions((Group) ContentDetailActivity.this.shownGroups.get(i));
                }
            }
        });
        linearLayout.addView(listView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        if (this.versionsJson == null) {
            this.mcStatus.setText(Tr.t("Memuat daftar versi..."));
            loadVersions(new Runnable() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.15
                @Override // java.lang.Runnable
                public void run() {
                    if (ContentDetailActivity.this.state == 1) {
                        ContentDetailActivity.this.applyMcFilter();
                    }
                }
            });
        } else {
            applyMcFilter();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyMcFilter() {
        String str;
        if (this.state == 1 && this.mcStatus != null) {
            if (this.versionsError != null && this.versionsJson == null) {
                this.mcStatus.setTextColor(-38037);
                this.mcStatus.setText(Tr.t("Gagal memuat versi: ") + this.versionsError + Tr.t(". Tekan kembali lalu Unduh untuk mencoba lagi."));
                this.shownGroups.clear();
                this.mcAdapter.notifyDataSetChanged();
                return;
            }
            if (this.versionsJson != null) {
                this.shownGroups.clear();
                String lowerCase = this.mcQuery.toLowerCase();
                ArrayList arrayList = new ArrayList();
                ArrayList arrayList2 = new ArrayList();
                for (Group group : this.groups) {
                    if (!this.onlyRelease || !this.mcTagsLoaded || this.mcReleases.contains(group.mc) || Tr.t("Lainnya").equals(group.mc)) {
                        if (lowerCase.length() <= 0 || group.mc.toLowerCase().contains(lowerCase)) {
                            if (isDefault(group)) {
                                arrayList.add(group);
                            } else {
                                arrayList2.add(group);
                            }
                        }
                    }
                }
                this.shownGroups.addAll(arrayList);
                this.shownGroups.addAll(arrayList2);
                this.mcAdapter.notifyDataSetChanged();
                this.mcStatus.setTextColor(Ui.textSecondary(this));
                TextView textView = this.mcStatus;
                if (this.shownGroups.isEmpty()) {
                    str = Tr.t("Tidak ada versi yang cocok. Coba matikan \"Hanya Menampilkan Versi Rilis\" atau ubah pencarian.");
                } else {
                    str = Tr.t("Ketuk versi Minecraft untuk melihat versi ") + ContentApi.LABELS[this.typeIdx] + Tr.t("-nya.");
                }
                textView.setText(str);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showVersions(Group group) {
        this.state = 2;
        this.currentGroup = group;
        this.topTitle.setText(group.mc + (group.loader != null ? "  [" + prettyLoader(group.loader) + "]" : ""));
        this.content.removeAllViews();
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(12.0f), dp(4.0f), dp(12.0f), dp(8.0f));
        this.content.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        final String[] strArr = {null, "release", "beta", "alpha"};
        String[] strArr2 = {Tr.t("Semua"), "Release", "Beta", "Alpha"};
        final ArrayList arrayList = new ArrayList();
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 < strArr.length) {
                final String str = strArr[i2];
                TextView chip = Ui.chip(this, strArr2[i2], false);
                arrayList.add(chip);
                Ui.click(chip, new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.16
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        ContentDetailActivity.this.channelFilter = str;
                        ContentDetailActivity.this.styleChips(arrayList, strArr);
                        ContentDetailActivity.this.applyVersionFilter();
                    }
                });
                linearLayout2.addView(chip, lpM(-2, -2, 0, 0, 8, 0));
                i = i2 + 1;
            } else {
                styleChips(arrayList, strArr);
                linearLayout.addView(linearLayout2, lp(-1, -2));
                ListView listView = new ListView(this);
                listView.setDivider(null);
                listView.setSelector(new ColorDrawable(0));
                this.verAdapter = new BaseAdapter() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.17
                    @Override // android.widget.Adapter
                    public int getCount() {
                        return ContentDetailActivity.this.shownVersions.size();
                    }

                    @Override // android.widget.Adapter
                    public Object getItem(int i3) {
                        return ContentDetailActivity.this.shownVersions.get(i3);
                    }

                    @Override // android.widget.Adapter
                    public long getItemId(int i3) {
                        return i3;
                    }

                    @Override // android.widget.Adapter
                    public View getView(int i3, View view, ViewGroup viewGroup) {
                        return ContentDetailActivity.this.versionRow((JSONObject) ContentDetailActivity.this.shownVersions.get(i3), i3 == 0);
                    }
                };
                listView.setAdapter((ListAdapter) this.verAdapter);
                listView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: git.artdeell.mojo.ext.browser.ContentDetailActivity.18
                    @Override // android.widget.AdapterView.OnItemClickListener
                    public void onItemClick(AdapterView<?> adapterView, View view, int i3, long j) {
                        if (i3 >= 0 && i3 < ContentDetailActivity.this.shownVersions.size() && ContentDetailActivity.this.currentGroup != null) {
                            InstallHelper.install(ContentDetailActivity.this, ContentDetailActivity.this.hit, ContentDetailActivity.this.typeIdx, ContentDetailActivity.this.instName, ContentDetailActivity.this.gameDir, (JSONObject) ContentDetailActivity.this.shownVersions.get(i3), ContentDetailActivity.this.currentGroup.mc, ContentDetailActivity.this.currentGroup.loader);
                        }
                    }
                });
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
                layoutParams.topMargin = dp(10.0f);
                linearLayout.addView(listView, layoutParams);
                applyVersionFilter();
                return;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void styleChips(List<TextView> list, String[] strArr) {
        for (int i = 0; i < list.size(); i++) {
            Ui.styleChip(this, list.get(i), (this.channelFilter == null && strArr[i] == null) || (this.channelFilter != null && this.channelFilter.equals(strArr[i])));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyVersionFilter() {
        this.shownVersions.clear();
        if (this.currentGroup != null) {
            for (JSONObject jSONObject : this.currentGroup.versions) {
                if (this.channelFilter == null || this.channelFilter.equals(jSONObject.optString("version_type"))) {
                    this.shownVersions.add(jSONObject);
                }
            }
        }
        if (this.verAdapter != null) {
            this.verAdapter.notifyDataSetChanged();
        }
        if (this.shownVersions.isEmpty()) {
            toast(Tr.t("Tidak ada versi dengan jenis rilis ini."));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public View versionRow(JSONObject jSONObject, boolean z) {
        int i;
        String str;
        String str2;
        int i2;
        String optString = jSONObject.optString("version_type", "release");
        if ("release".equals(optString)) {
            i = -14987986;
            str = "R";
            str2 = Tr.t("Stabil");
            i2 = -13710223;
        } else if ("beta".equals(optString)) {
            i = -10860006;
            str = "B";
            str2 = "Beta";
            i2 = -19712;
        } else {
            i = -10871009;
            str = "A";
            str2 = "Alpha";
            i2 = -44462;
        }
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setPadding(0, dp(3.0f), 0, dp(3.0f));
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setBackground(Ui.flat(z ? Ui.panel(this) : Ui.row(this)));
        linearLayout.setPadding(dp(14.0f), dp(12.0f), dp(14.0f), dp(12.0f));
        TextView text = Ui.text(this, str, 20.0f, i2, true);
        text.setGravity(17);
        text.setBackground(Ui.flat(i));
        linearLayout.addView(text, lpM(dp(44.0f), dp(44.0f), 0, 0, 14, 0));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(Ui.text(this, "[" + this.currentGroup.mc + "] " + jSONObject.optString("name", jSONObject.optString("version_number")), 15.0f, Ui.textPrimary(this), true));
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        linearLayout3.setPadding(0, dp(6.0f), 0, 0);
        linearLayout3.addView(Ui.iconText(this, "ic_px_mj_download", ContentBrowserActivity.fmtCount(jSONObject.optLong("downloads")), 12.0f, Ui.textSecondary(this), false, 24.0f));
        String ago = ago(jSONObject.optString("date_published"));
        if (ago.length() > 0) {
            linearLayout3.addView(Ui.iconText(this, "ic_px_mj_clock", ago, 12.0f, Ui.textSecondary(this), false, 24.0f), lpM(-2, -2, 14, 0, 0, 0));
        }
        linearLayout3.addView(Ui.text(this, str2, 12.0f, i2, true), lpM(-2, -2, 14, 0, 0, 0));
        linearLayout2.addView(linearLayout3);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        frameLayout.addView(linearLayout);
        return frameLayout;
    }
}
