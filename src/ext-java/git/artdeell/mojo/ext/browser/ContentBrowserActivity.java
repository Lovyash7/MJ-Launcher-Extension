package git.artdeell.mojo.ext.browser;

import android.R;
import android.app.Activity;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.LruCache;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.BaseAdapter;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import android.widget.Toast;
import com.kdt.mcgui.MineButton;
import git.artdeell.mojo.instances.Instance;
import git.artdeell.mojo.instances.Instances;
import java.io.File;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import net.objecthunter.exp4j.operator.Operator;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes3.dex */
public class ContentBrowserActivity extends Activity {
    private static final String[] LOADER_IDS = {null, "fabric", "forge", "neoforge", "quilt"};
    private static final String[] LOADER_LABELS = {Tr.t("Semua loader"), "Fabric", "Forge", "NeoForge", "Quilt"};
    private static final String[] SORT_IDS = {"relevance", "downloads", "updated", "newest"};
    private static final String[] SORT_LABELS = {Tr.t("Relevan"), Tr.t("Terpopuler"), Tr.t("Terbaru diperbarui"), Tr.t("Terbaru dibuat")};
    private ResultAdapter adapter;
    private MineButton btnMore;
    private CheckBox cbSnapshot;
    private TextView chipFav;
    private TextView chipSource;
    private EditText etQuery;
    private ListView list;
    private Spinner spInstance;
    private Spinner spLoader;
    private Spinner spSort;
    private Spinner spType;
    private Spinner spVersion;
    private TextView status;
    private ArrayAdapter<String> versionAdapter;

    /* renamed from: io, reason: collision with root package name */
    private final ExecutorService f15io = Executors.newFixedThreadPool(4);
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final LruCache<String, Bitmap> iconCache = new LruCache<>(60);
    private volatile boolean destroyed = false;
    private final List<InstanceEntry> instances = new ArrayList();
    private final List<String> releaseVersions = new ArrayList();
    private final List<String> allVersions = new ArrayList();
    private final List<String> versionLabels = new ArrayList();
    private final List<JSONObject> hits = new ArrayList();
    private int totalHits = 0;
    private int searchToken = 0;
    private boolean showFavs = false;
    private int startType = 0;
    private String source = "modrinth";
    private int[] typeMap = {0, 1, 2, 3};
    private final Runnable searchRunnable = new Runnable() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.1
        @Override // java.lang.Runnable
        public void run() {
            ContentBrowserActivity.this.startSearch(false);
        }
    };

    private static final class InstanceEntry {
        File gameDir;
        String name;
        String versionId;

        private InstanceEntry() {
        }

        public String toString() {
            return this.name;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(float f) {
        return Ui.dp(this, f);
    }

    private Spinner spinner(String[] strArr) {
        Spinner spinner = new Spinner(this);
        spinner.setAdapter((SpinnerAdapter) new ArrayAdapter(this, R.layout.simple_spinner_dropdown_item, strArr));
        return spinner;
    }

    private LinearLayout row() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        return linearLayout;
    }

    private LinearLayout.LayoutParams weight(float f) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, f);
        layoutParams.rightMargin = dp(4.0f);
        return layoutParams;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toast(String str) {
        if (!this.destroyed) {
            Toast.makeText(this, str, 1).show();
        }
    }

    private void showMessage(String str, String str2) {
        if (!this.destroyed) {
            PxDialog.info(this, str, str2);
        }
    }

    static String fmtCount(long j) {
        if (j >= 1000000) {
            return String.format("%.1fM", Double.valueOf(j / 1000000.0d));
        }
        if (j >= 1000) {
            return String.format("%.1fK", Double.valueOf(j / 1000.0d));
        }
        return String.valueOf(j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int typeIndex() {
        int selectedItemPosition = this.spType.getSelectedItemPosition();
        if (selectedItemPosition < 0 || selectedItemPosition >= this.typeMap.length) {
            return 0;
        }
        return this.typeMap[selectedItemPosition];
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String sourceLabel() {
        return "curseforge".equals(this.source) ? "CurseForge" : "Modrinth";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshTypeSpinner(int i) {
        int[] iArr = "curseforge".equals(this.source) ? new int[]{0, 1, 2, 3, 4} : new int[]{0, 1, 2, 3};
        this.typeMap = iArr;
        String[] strArr = new String[iArr.length];
        int i2 = 0;
        for (int i3 = 0; i3 < iArr.length; i3++) {
            strArr[i3] = ContentApi.LABELS[iArr[i3]];
            if (iArr[i3] == i) {
                i2 = i3;
            }
        }
        this.spType.setAdapter((SpinnerAdapter) new ArrayAdapter(this, R.layout.simple_spinner_dropdown_item, strArr));
        this.spType.setSelection(i2);
        this.spLoader.setVisibility(ContentApi.usesLoader(iArr[i2]) ? 0 : 8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String selectedMc() {
        int selectedItemPosition = this.spVersion.getSelectedItemPosition();
        if (selectedItemPosition <= 0 || selectedItemPosition > this.versionLabels.size()) {
            return null;
        }
        return this.versionLabels.get(selectedItemPosition - 1);
    }

    private String selectedLoader() {
        int selectedItemPosition;
        if (ContentApi.usesLoader(typeIndex()) && (selectedItemPosition = this.spLoader.getSelectedItemPosition()) > 0) {
            return LOADER_IDS[selectedItemPosition];
        }
        return null;
    }

    private InstanceEntry selectedInstance() {
        int selectedItemPosition = this.spInstance.getSelectedItemPosition();
        if (selectedItemPosition < 0 || selectedItemPosition >= this.instances.size()) {
            return null;
        }
        return this.instances.get(selectedItemPosition);
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        CfClient.init(this);
        this.startType = Math.max(0, Math.min(ContentApi.IDS.length - 1, getIntent().getIntExtra("startType", 0)));
        this.source = getSharedPreferences("mj_content_browser", 0).getString("source", "modrinth");
        if (!"curseforge".equals(this.source)) {
            this.source = "modrinth";
        }
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(Ui.bg(this));
        linearLayout.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.2
            @Override // android.view.View.OnApplyWindowInsetsListener
            public WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                view.setPadding(ContentBrowserActivity.this.dp(12.0f) + windowInsets.getSystemWindowInsetLeft(), ContentBrowserActivity.this.dp(12.0f) + windowInsets.getSystemWindowInsetTop(), ContentBrowserActivity.this.dp(12.0f) + windowInsets.getSystemWindowInsetRight(), ContentBrowserActivity.this.dp(8.0f) + windowInsets.getSystemWindowInsetBottom());
                return windowInsets;
            }
        });
        linearLayout.setPadding(dp(12.0f), dp(12.0f), dp(12.0f), dp(8.0f));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        ImageView iconView = Ui.iconView(this, "ic_px_arrow_left", 34.0f, Ui.textPrimary(this));
        iconView.setPadding(0, dp(4.0f), dp(14.0f), dp(4.0f));
        Ui.click(iconView, new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ContentBrowserActivity.this.finish();
            }
        });
        linearLayout2.addView(iconView, new LinearLayout.LayoutParams(-2, -2));
        Ui.backArrow(iconView);
        linearLayout2.addView(Ui.text(this, Tr.t("Cari Konten"), 20.0f, Ui.textPrimary(this), true), new LinearLayout.LayoutParams(0, -2, 1.0f));
        this.chipSource = Ui.chip(this, sourceLabel(), true);
        Ui.setChipIcon(this, this.chipSource, "ic_px_mj_swap", true, Ui.accent(this));
        linearLayout2.addView(this.chipSource, new LinearLayout.LayoutParams(-2, -2));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(1);
        linearLayout3.setBackground(Ui.flat(Ui.panel(this)));
        linearLayout3.setPadding(dp(10.0f), dp(8.0f), dp(10.0f), dp(8.0f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(8.0f);
        linearLayout.addView(linearLayout3, layoutParams);
        LinearLayout row = row();
        this.spType = new Spinner(this);
        this.spInstance = new Spinner(this);
        row.addView(this.spType, weight(1.0f));
        row.addView(this.spInstance, weight(1.0f));
        linearLayout3.addView(row);
        LinearLayout row2 = row();
        this.spVersion = new Spinner(this);
        this.versionAdapter = new ArrayAdapter<>(this, R.layout.simple_spinner_dropdown_item, new ArrayList());
        this.spVersion.setAdapter((SpinnerAdapter) this.versionAdapter);
        this.spLoader = spinner(LOADER_LABELS);
        row2.addView(this.spVersion, weight(1.0f));
        row2.addView(this.spLoader, weight(1.0f));
        linearLayout3.addView(row2);
        LinearLayout row3 = row();
        this.spSort = spinner(SORT_LABELS);
        this.chipFav = Ui.chip(this, Tr.t("Favorit"), false);
        Ui.setChipIcon(this, this.chipFav, "ic_px_mj_heart_outline", true, Ui.textSecondary(this));
        row3.addView(this.spSort, weight(1.0f));
        row3.addView(this.chipFav, new LinearLayout.LayoutParams(-2, -2));
        linearLayout3.addView(row3);
        this.cbSnapshot = new CheckBox(this);
        this.cbSnapshot.setText(Tr.t("Tampilkan snapshot / versi lama non-rilis"));
        this.cbSnapshot.setTextColor(Ui.textSecondary(this));
        linearLayout3.addView(this.cbSnapshot);
        LinearLayout row4 = row();
        this.etQuery = new EditText(this);
        this.etQuery.setHint(Tr.t("Cari nama konten..."));
        this.etQuery.setHintTextColor(Ui.textSecondary(this));
        this.etQuery.setTextColor(Ui.textPrimary(this));
        this.etQuery.setSingleLine(true);
        this.etQuery.setBackground(Ui.flat(Ui.row(this)));
        this.etQuery.setPadding(dp(12.0f), dp(10.0f), dp(12.0f), dp(10.0f));
        this.etQuery.setImeOptions(3);
        MineButton button = Ui.button(this, Tr.t("Cari"));
        row4.addView(this.etQuery, weight(1.0f));
        row4.addView(button, new LinearLayout.LayoutParams(-2, -2));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = dp(6.0f);
        linearLayout3.addView(row4, layoutParams2);
        this.status = Ui.text(this, "", 14.0f, Ui.textSecondary(this), false);
        this.status.setPadding(0, dp(8.0f), 0, dp(6.0f));
        linearLayout.addView(this.status);
        this.list = new ListView(this);
        this.list.setDividerHeight(0);
        this.list.setLayoutParams(new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.btnMore = Ui.button(this, Tr.t("Muat lebih banyak"));
        this.btnMore.setVisibility(8);
        this.list.addFooterView(this.btnMore);
        this.adapter = new ResultAdapter();
        this.list.setAdapter((ListAdapter) this.adapter);
        linearLayout.addView(this.list);
        setContentView(linearLayout);
        refreshTypeSpinner(this.startType);
        AdapterView.OnItemSelectedListener onItemSelectedListener = new AdapterView.OnItemSelectedListener() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.4
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
                if (adapterView == ContentBrowserActivity.this.spType && i >= 0 && i < ContentBrowserActivity.this.typeMap.length) {
                    ContentBrowserActivity.this.spLoader.setVisibility(ContentApi.usesLoader(ContentBrowserActivity.this.typeMap[i]) ? 0 : 8);
                }
                ContentBrowserActivity.this.scheduleSearch();
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }
        };
        this.spType.setOnItemSelectedListener(onItemSelectedListener);
        this.spVersion.setOnItemSelectedListener(onItemSelectedListener);
        this.spLoader.setOnItemSelectedListener(onItemSelectedListener);
        this.spSort.setOnItemSelectedListener(onItemSelectedListener);
        this.spInstance.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.5
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
                ContentBrowserActivity.this.applyInstanceDefaults();
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }
        });
        this.cbSnapshot.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.6
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                ContentBrowserActivity.this.refreshVersionSpinner(ContentBrowserActivity.this.selectedMc());
                ContentBrowserActivity.this.scheduleSearch();
            }
        });
        Ui.click(this.chipSource, new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                int typeIndex = ContentBrowserActivity.this.typeIndex();
                ContentBrowserActivity.this.source = "curseforge".equals(ContentBrowserActivity.this.source) ? "modrinth" : "curseforge";
                ContentBrowserActivity.this.getSharedPreferences("mj_content_browser", 0).edit().putString("source", ContentBrowserActivity.this.source).apply();
                ContentBrowserActivity.this.chipSource.setText(ContentBrowserActivity.this.sourceLabel());
                ContentBrowserActivity.this.refreshTypeSpinner(typeIndex);
                ContentBrowserActivity.this.toast(Tr.t("Sumber: ") + ContentBrowserActivity.this.sourceLabel());
                ContentBrowserActivity.this.startSearch(false);
            }
        });
        Ui.click(this.chipFav, new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ContentBrowserActivity.this.showFavs = !ContentBrowserActivity.this.showFavs;
                Ui.styleChip(ContentBrowserActivity.this, ContentBrowserActivity.this.chipFav, ContentBrowserActivity.this.showFavs);
                Ui.setChipIcon(ContentBrowserActivity.this, ContentBrowserActivity.this.chipFav, ContentBrowserActivity.this.showFavs ? "ic_px_mj_heart" : "ic_px_mj_heart_outline", true, ContentBrowserActivity.this.showFavs ? -36955 : Ui.textSecondary(ContentBrowserActivity.this));
                ContentBrowserActivity.this.startSearch(false);
            }
        });
        button.setOnClickListener(new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ContentBrowserActivity.this.startSearch(false);
            }
        });
        this.etQuery.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.10
            @Override // android.widget.TextView.OnEditorActionListener
            public boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                ContentBrowserActivity.this.startSearch(false);
                return true;
            }
        });
        this.btnMore.setOnClickListener(new View.OnClickListener() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.11
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ContentBrowserActivity.this.startSearch(true);
            }
        });
        this.list.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.12
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                if (i >= 0 && i < ContentBrowserActivity.this.hits.size()) {
                    ContentBrowserActivity.this.openDetail((JSONObject) ContentBrowserActivity.this.hits.get(i));
                }
            }
        });
        this.status.setText(Tr.t("Memuat daftar versi Minecraft dan instance..."));
        loadInitialData();
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        if (this.showFavs && this.adapter != null) {
            startSearch(false);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.app.Activity
    protected void onDestroy() {
        this.destroyed = true;
        this.ui.removeCallbacksAndMessages(null);
        this.f15io.shutdownNow();
        super/*java.lang.System*/.getProperties();
    }

    private void loadInitialData() {
        this.f15io.execute(new Runnable() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.13
            @Override // java.lang.Runnable
            public void run() {
                final String str;
                final String str2;
                final ArrayList arrayList = new ArrayList();
                try {
                    for (Instance instance : Instances.loadAllInstances()) {
                        InstanceEntry instanceEntry = new InstanceEntry();
                        instanceEntry.name = instance.name == null ? Tr.t("(tanpa nama)") : instance.name;
                        instanceEntry.versionId = instance.versionId;
                        instanceEntry.gameDir = instance.getGameDirectory();
                        arrayList.add(instanceEntry);
                    }
                    Instance loadSelectedInstance = Instances.loadSelectedInstance();
                    str = loadSelectedInstance != null ? loadSelectedInstance.name : null;
                } catch (Throwable th) {
                    str = null;
                }
                final ArrayList arrayList2 = new ArrayList();
                final ArrayList arrayList3 = new ArrayList();
                try {
                    JSONArray gameVersions = ModrinthClient.gameVersions();
                    for (int i = 0; i < gameVersions.length(); i++) {
                        JSONObject jSONObject = gameVersions.getJSONObject(i);
                        String string = jSONObject.getString("version");
                        arrayList3.add(string);
                        if ("release".equals(jSONObject.optString("version_type"))) {
                            arrayList2.add(string);
                        }
                    }
                    str2 = null;
                } catch (Throwable th2) {
                    str2 = Tr.t("Gagal memuat daftar versi: ") + th2.getMessage();
                }
                ContentBrowserActivity.this.ui.post(new Runnable() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.13.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (!ContentBrowserActivity.this.destroyed) {
                            ContentBrowserActivity.this.instances.clear();
                            ContentBrowserActivity.this.instances.addAll(arrayList);
                            ContentBrowserActivity.this.spInstance.setAdapter((SpinnerAdapter) new ArrayAdapter(ContentBrowserActivity.this, R.layout.simple_spinner_dropdown_item, ContentBrowserActivity.this.instances));
                            if (str != null) {
                                int i2 = 0;
                                while (true) {
                                    int i3 = i2;
                                    if (i3 >= ContentBrowserActivity.this.instances.size()) {
                                        break;
                                    }
                                    if (str.equals(((InstanceEntry) ContentBrowserActivity.this.instances.get(i3)).name)) {
                                        ContentBrowserActivity.this.spInstance.setSelection(i3);
                                        break;
                                    }
                                    i2 = i3 + 1;
                                }
                            }
                            ContentBrowserActivity.this.releaseVersions.clear();
                            ContentBrowserActivity.this.releaseVersions.addAll(arrayList2);
                            ContentBrowserActivity.this.allVersions.clear();
                            ContentBrowserActivity.this.allVersions.addAll(arrayList3);
                            ContentBrowserActivity.this.refreshVersionSpinner(null);
                            ContentBrowserActivity.this.applyInstanceDefaults();
                            if (str2 != null) {
                                ContentBrowserActivity.this.status.setText(str2 + Tr.t(" (filter versi tidak tersedia)"));
                            }
                            ContentBrowserActivity.this.scheduleSearch();
                        }
                    }
                });
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshVersionSpinner(String str) {
        int indexOf;
        this.versionLabels.clear();
        this.versionLabels.addAll(this.cbSnapshot.isChecked() ? this.allVersions : this.releaseVersions);
        this.versionAdapter.clear();
        this.versionAdapter.add(Tr.t("Semua versi MC"));
        Iterator<String> it = this.versionLabels.iterator();
        while (it.hasNext()) {
            this.versionAdapter.add(it.next());
        }
        this.versionAdapter.notifyDataSetChanged();
        int i = 0;
        if (str != null && (indexOf = this.versionLabels.indexOf(str)) >= 0) {
            i = indexOf + 1;
        }
        this.spVersion.setSelection(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyInstanceDefaults() {
        InstanceEntry selectedInstance = selectedInstance();
        if (selectedInstance != null && selectedInstance.versionId != null) {
            String str = selectedInstance.versionId;
            String str2 = null;
            for (String str3 : this.allVersions) {
                if (!str.contains(str3) || (str2 != null && str3.length() <= str2.length())) {
                    str3 = str2;
                }
                str2 = str3;
            }
            if (str2 != null) {
                if (!this.versionLabels.contains(str2)) {
                    this.cbSnapshot.setChecked(true);
                }
                refreshVersionSpinner(str2);
            }
            String lowerCase = str.toLowerCase();
            int i = 0;
            if (lowerCase.contains("neoforge")) {
                i = 3;
            } else if (lowerCase.contains("quilt")) {
                i = 4;
            } else if (lowerCase.contains("fabric")) {
                i = 1;
            } else if (lowerCase.contains("forge")) {
                i = 2;
            }
            this.spLoader.setSelection(i);
            scheduleSearch();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void scheduleSearch() {
        this.ui.removeCallbacks(this.searchRunnable);
        this.ui.postDelayed(this.searchRunnable, 450L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startSearch(boolean z) {
        if (!this.destroyed) {
            this.ui.removeCallbacks(this.searchRunnable);
            final int i = this.searchToken + 1;
            this.searchToken = i;
            if (this.showFavs) {
                this.hits.clear();
                this.btnMore.setVisibility(8);
                List<String> favJsonForType = Ui.favJsonForType(this, typeIndex());
                String lowerCase = this.etQuery.getText().toString().trim().toLowerCase();
                Iterator<String> it = favJsonForType.iterator();
                while (it.hasNext()) {
                    try {
                        JSONObject jSONObject = new JSONObject(it.next());
                        if (lowerCase.length() == 0 || jSONObject.optString("title").toLowerCase().contains(lowerCase)) {
                            this.hits.add(jSONObject);
                        }
                    } catch (Throwable th) {
                    }
                }
                this.adapter.notifyDataSetChanged();
                this.status.setTextColor(Ui.textSecondary(this));
                this.status.setText(this.hits.isEmpty() ? Tr.t("Belum ada favorit untuk jenis ini. Ketuk ikon hati di halaman detail.") : this.hits.size() + Tr.t(" favorit. Ketuk item untuk membuka detail."));
                return;
            }
            final int size = z ? this.hits.size() : 0;
            final int typeIndex = typeIndex();
            final String str = this.source;
            final String trim = this.etQuery.getText().toString().trim();
            final String selectedMc = selectedMc();
            final String selectedLoader = selectedLoader();
            final String str2 = SORT_IDS[Math.max(0, this.spSort.getSelectedItemPosition())];
            if (!z) {
                this.hits.clear();
                this.totalHits = 0;
                this.adapter.notifyDataSetChanged();
                this.btnMore.setVisibility(8);
            }
            this.status.setTextColor(Ui.textSecondary(this));
            this.status.setText(Tr.t("Mencari..."));
            this.btnMore.setEnabled(false);
            this.f15io.execute(new Runnable() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.14
                @Override // java.lang.Runnable
                public void run() {
                    final String th2;
                    final JSONObject jSONObject2;
                    try {
                        jSONObject2 = ContentApi.search(str, typeIndex, trim, selectedMc, selectedLoader, str2, size);
                        th2 = null;
                    } catch (Throwable th3) {
                        th2 = th3.getMessage() == null ? th3.toString() : th3.getMessage();
                        jSONObject2 = null;
                    }
                    ContentBrowserActivity.this.ui.post(new Runnable() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.14.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (!ContentBrowserActivity.this.destroyed && i == ContentBrowserActivity.this.searchToken) {
                                ContentBrowserActivity.this.btnMore.setEnabled(true);
                                if (th2 != null) {
                                    ContentBrowserActivity.this.status.setTextColor(-38037);
                                    ContentBrowserActivity.this.status.setText(Tr.t("Gagal mencari: ") + th2 + Tr.t(". Periksa koneksi internet lalu tekan Cari."));
                                    return;
                                }
                                try {
                                    JSONArray jSONArray = jSONObject2.getJSONArray("hits");
                                    for (int i2 = 0; i2 < jSONArray.length(); i2++) {
                                        ContentBrowserActivity.this.hits.add(jSONArray.getJSONObject(i2));
                                    }
                                    ContentBrowserActivity.this.totalHits = jSONObject2.optInt("total_hits", ContentBrowserActivity.this.hits.size());
                                    ContentBrowserActivity.this.adapter.notifyDataSetChanged();
                                    ContentBrowserActivity.this.btnMore.setVisibility(ContentBrowserActivity.this.hits.size() >= ContentBrowserActivity.this.totalHits ? 8 : 0);
                                    ContentBrowserActivity.this.status.setText(ContentBrowserActivity.this.hits.isEmpty() ? Tr.t("Tidak ada hasil di ") + ContentBrowserActivity.this.sourceLabel() + Tr.t(". Coba ubah kata kunci, filter, atau sumber.") : ContentBrowserActivity.this.hits.size() + Tr.t(" dari ") + ContentBrowserActivity.this.totalHits + Tr.t(" hasil di ") + ContentBrowserActivity.this.sourceLabel() + Tr.t(". Ketuk item untuk membuka detail."));
                                } catch (Throwable th4) {
                                    ContentBrowserActivity.this.status.setTextColor(-38037);
                                    ContentBrowserActivity.this.status.setText(Tr.t("Respons server tidak dikenali."));
                                }
                            }
                        }
                    });
                }
            });
        }
    }

    private final class ResultAdapter extends BaseAdapter {
        private ResultAdapter() {
        }

        @Override // android.widget.Adapter
        public int getCount() {
            return ContentBrowserActivity.this.hits.size();
        }

        @Override // android.widget.Adapter
        public Object getItem(int i) {
            return ContentBrowserActivity.this.hits.get(i);
        }

        @Override // android.widget.Adapter
        public long getItemId(int i) {
            return i;
        }

        @Override // android.widget.Adapter
        public View getView(int i, View view, ViewGroup viewGroup) {
            ImageView imageView;
            TextView textView;
            TextView textView2;
            TextView textView3;
            LinearLayout linearLayout;
            if (view == null) {
                LinearLayout linearLayout2 = new LinearLayout(ContentBrowserActivity.this);
                linearLayout2.setPadding(0, ContentBrowserActivity.this.dp(3.0f), 0, ContentBrowserActivity.this.dp(3.0f));
                LinearLayout linearLayout3 = new LinearLayout(ContentBrowserActivity.this);
                linearLayout3.setOrientation(0);
                linearLayout3.setBackground(Ui.flat(Ui.row(ContentBrowserActivity.this)));
                Ui.ripple(linearLayout3);
                linearLayout3.setPadding(ContentBrowserActivity.this.dp(10.0f), ContentBrowserActivity.this.dp(10.0f), ContentBrowserActivity.this.dp(10.0f), ContentBrowserActivity.this.dp(10.0f));
                imageView = new ImageView(ContentBrowserActivity.this);
                imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(ContentBrowserActivity.this.dp(56.0f), ContentBrowserActivity.this.dp(56.0f));
                layoutParams.rightMargin = ContentBrowserActivity.this.dp(10.0f);
                linearLayout3.addView(imageView, layoutParams);
                LinearLayout linearLayout4 = new LinearLayout(ContentBrowserActivity.this);
                linearLayout4.setOrientation(1);
                textView = Ui.text(ContentBrowserActivity.this, "", 16.0f, Ui.textPrimary(ContentBrowserActivity.this), true);
                textView2 = Ui.text(ContentBrowserActivity.this, "", 12.0f, Ui.accent(ContentBrowserActivity.this), false);
                TextView text = Ui.text(ContentBrowserActivity.this, "", 13.0f, Ui.textSecondary(ContentBrowserActivity.this), false);
                text.setMaxLines(2);
                text.setEllipsize(TextUtils.TruncateAt.END);
                linearLayout4.addView(textView);
                linearLayout4.addView(textView2);
                linearLayout4.addView(text);
                linearLayout3.addView(linearLayout4, new LinearLayout.LayoutParams(0, -2, 1.0f));
                linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(-1, -2));
                linearLayout2.setTag(new View[]{imageView, textView, textView2, text});
                textView3 = text;
                linearLayout = linearLayout2;
            } else {
                LinearLayout linearLayout5 = (LinearLayout) view;
                View[] viewArr = (View[]) linearLayout5.getTag();
                imageView = (ImageView) viewArr[0];
                textView = (TextView) viewArr[1];
                textView2 = (TextView) viewArr[2];
                textView3 = (TextView) viewArr[3];
                linearLayout = linearLayout5;
            }
            JSONObject jSONObject = (JSONObject) ContentBrowserActivity.this.hits.get(i);
            textView.setText(jSONObject.optString("title"));
            textView2.setText(Tr.t("oleh ") + jSONObject.optString("author") + "  ·  " + ContentBrowserActivity.fmtCount(jSONObject.optLong("downloads")) + Tr.t(" unduhan"));
            textView3.setText(jSONObject.optString("description"));
            String optString = jSONObject.optString("icon_url", "");
            imageView.setImageBitmap(null);
            imageView.setTag(optString);
            if (optString.length() > 0) {
                ContentBrowserActivity.this.loadIcon(imageView, optString);
            }
            return linearLayout;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void loadIcon(final ImageView imageView, final String str) {
        Bitmap bitmap = this.iconCache.get(str);
        if (bitmap != null) {
            imageView.setImageBitmap(bitmap);
        } else {
            this.f15io.execute(new Runnable() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.15
                @Override // java.lang.Runnable
                public void run() {
                    final Bitmap bitmap2 = null;
                    try {
                        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
                        httpURLConnection.setConnectTimeout(Operator.PRECEDENCE_POWER);
                        httpURLConnection.setReadTimeout(15000);
                        httpURLConnection.setRequestProperty("User-Agent", "MJLauncherExtension/1.0 (content browser)");
                        try {
                            if (httpURLConnection.getResponseCode() == 200) {
                                InputStream inputStream = httpURLConnection.getInputStream();
                                try {
                                    bitmap2 = BitmapFactory.decodeStream(inputStream);
                                } finally {
                                    inputStream.close();
                                }
                            }
                        } finally {
                            httpURLConnection.disconnect();
                        }
                    } catch (Throwable th) {
                    }
                    if (bitmap2 != null) {
                        ContentBrowserActivity.this.iconCache.put(str, bitmap2);
                        ContentBrowserActivity.this.ui.post(new Runnable() { // from class: git.artdeell.mojo.ext.browser.ContentBrowserActivity.15.1
                            @Override // java.lang.Runnable
                            public void run() {
                                if (!ContentBrowserActivity.this.destroyed && str.equals(imageView.getTag())) {
                                    imageView.setImageBitmap(bitmap2);
                                }
                            }
                        });
                    }
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openDetail(JSONObject jSONObject) {
        InstanceEntry selectedInstance = selectedInstance();
        Intent intent = new Intent(this, (Class<?>) ContentDetailActivity.class);
        intent.putExtra("hit", jSONObject.toString());
        intent.putExtra("type", typeIndex());
        if (selectedInstance != null) {
            intent.putExtra("instName", selectedInstance.name);
            if (selectedInstance.gameDir != null) {
                intent.putExtra("gameDir", selectedInstance.gameDir.getAbsolutePath());
            }
        }
        String selectedMc = selectedMc();
        String selectedLoader = selectedLoader();
        if (selectedMc != null) {
            intent.putExtra("defMc", selectedMc);
        }
        if (selectedLoader != null) {
            intent.putExtra("defLoader", selectedLoader);
        }
        startActivity(intent);
    }
}
