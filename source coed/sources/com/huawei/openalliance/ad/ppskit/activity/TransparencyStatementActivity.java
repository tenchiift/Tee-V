package com.huawei.openalliance.ad.ppskit.activity;

import android.annotation.TargetApi;
import android.app.ActionBar;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.webkit.JavascriptInterface;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.widget.TextView;
import android.widget.Toolbar;
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.ag;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import com.huawei.openalliance.ad.ppskit.utils.w;
import com.huawei.openalliance.ad.ppskit.views.web.PureWebView;
import com.huawei.openalliance.ad.ppskit.views.web.f;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class TransparencyStatementActivity extends PPSBaseActivity implements PureWebView.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13835a = "Transparency";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final long f13836b = 10000;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private PureWebView f13837c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private TextView f13838d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f13839e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f13840f = 1;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f13841g;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Context f13845a;

        public a(Context context) {
            this.f13845a = context;
        }

        @JavascriptInterface
        public int getDeviceType() {
            return ag.a(this.f13845a).c();
        }

        @JavascriptInterface
        public boolean isDarkMode() {
            return dh.s(this.f13845a);
        }
    }

    public class b extends f {
        public b() {
        }

        private boolean a(WebView webView, String str) {
            if (TextUtils.isEmpty(str)) {
                return false;
            }
            if (!TransparencyStatementActivity.this.f13839e) {
                return de.i(str) ? b(webView, str) : c(webView, str);
            }
            TransparencyStatementActivity.this.a(str);
            return true;
        }

        private boolean b(WebView webView, String str) {
            w.a(webView.getContext(), str);
            return true;
        }

        private boolean c(WebView webView, String str) {
            Uri uri = Uri.parse(str);
            Intent intent = new Intent();
            intent.setData(uri);
            intent.addFlags(268435456);
            dh.a(webView.getContext(), intent);
            return true;
        }

        @Override // android.webkit.WebViewClient
        @TargetApi(21)
        public boolean shouldOverrideUrlLoading(WebView webView, WebResourceRequest webResourceRequest) {
            lw.a(TransparencyStatementActivity.f13835a, "WebResourceRequest url=%s", webResourceRequest.getUrl().toString());
            return a(webView, webResourceRequest.getUrl().toString());
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView webView, String str) {
            return a(webView, str);
        }
    }

    @TargetApi(21)
    private void a(ActionBar actionBar) {
        View viewInflate = getLayoutInflater().inflate(R.layout.action_bar_title_layout_hm, (ViewGroup) null);
        try {
            try {
                actionBar.setDisplayShowCustomEnabled(true);
                actionBar.setCustomView(viewInflate);
                Toolbar toolbar = (Toolbar) viewInflate.getParent();
                if (toolbar != null) {
                    toolbar.setBackgroundColor(getResources().getColor(R.color.hiad_emui_color_subbg));
                }
            } catch (Throwable unused) {
                lw.c(f13835a, "setCustomToolBar error.");
            }
        } finally {
            viewInflate.setVisibility(8);
            actionBar.setDisplayShowCustomEnabled(false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(final String str) {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.TransparencyStatementActivity.1
            @Override // java.lang.Runnable
            public void run() {
                if (TransparencyStatementActivity.this.f13837c == null) {
                    return;
                }
                TransparencyStatementActivity.this.f13837c.a(str, TransparencyStatementActivity.f13836b);
            }
        });
    }

    @TargetApi(29)
    private void b(int i10) {
        PureWebView pureWebView = this.f13837c;
        if (pureWebView == null || pureWebView.getWebView() == null) {
            lw.b(f13835a, "webView is null");
            return;
        }
        WebSettings settings = this.f13837c.getWebView().getSettings();
        if (settings != null) {
            settings.setForceDark(i10);
        }
    }

    private void h() {
        Resources resources;
        int i10;
        View decorView = getWindow().getDecorView();
        if (decorView == null) {
            return;
        }
        if (this.f13839e || !l()) {
            resources = getResources();
            i10 = R.color.hiad_color_bg;
        } else {
            resources = getResources();
            i10 = R.color.hiad_emui_color_subbg;
        }
        decorView.setBackgroundColor(resources.getColor(i10));
    }

    private void i() {
        if (this.f13839e) {
            j();
        } else {
            k();
        }
    }

    private void j() {
        TextView textView = (TextView) findViewById(R.id.web_appbar_tv);
        this.f13838d = textView;
        if (textView == null) {
            lw.c(f13835a, "get text view failed");
        } else {
            textView.setText(g());
            this.f13838d.setVisibility(8);
        }
    }

    private void k() {
        ActionBar actionBar = getActionBar();
        if (actionBar == null) {
            return;
        }
        actionBar.setDisplayHomeAsUpEnabled(true);
        actionBar.setDisplayShowTitleEnabled(true);
        if (l()) {
            a(actionBar);
        }
        actionBar.setTitle(g());
    }

    private boolean l() {
        return s.b(this);
    }

    private void m() {
        PureWebView pureWebView = (PureWebView) findViewById(R.id.webview);
        this.f13837c = pureWebView;
        if (pureWebView == null) {
            lw.c(f13835a, "get webview error.");
            return;
        }
        pureWebView.setWebViewClient(new b());
        this.f13837c.setOnLoadFinishedListener(this);
        this.f13837c.setProcessBarNeedHide(this.f13839e);
        this.f13837c.a(new a(this), "HwPPSTransparency");
        Resources resources = getResources();
        if (resources == null) {
            lw.c(f13835a, "resources is null");
        } else {
            onConfigurationChanged(resources.getConfiguration());
        }
    }

    private void p() {
        if (this.f13841g == null) {
            this.f13841g = q();
        }
        a(this.f13841g);
    }

    private String q() {
        String stringExtra = new SafeIntent(getIntent()).getStringExtra("dsa_url");
        lw.b(f13835a, "statement url:%s", dp.a(stringExtra));
        return stringExtra;
    }

    @TargetApi(21)
    private void r() {
        if (this.f13839e || !l()) {
            return;
        }
        try {
            Window window = getWindow();
            window.addFlags(Integer.MIN_VALUE);
            window.clearFlags(134217728);
            window.setNavigationBarColor(getResources().getColor(ga.a.emui_color_subbg));
            window.setStatusBarColor(getResources().getColor(ga.a.emui_color_subbg));
        } catch (Throwable th2) {
            lw.c(f13835a, "setStatusAndNavigationBarColor error. %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void a() {
        lw.b(f13835a, "initLayout");
        try {
            h();
            setContentView(R.layout.transparency_activity_layout);
        } catch (Throwable unused) {
            lw.b(f13835a, "set content view error");
        }
        r();
        i();
        m();
        p();
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.web.PureWebView.a
    public void a(int i10) {
        this.f13840f = i10;
        if (this.f13839e && i10 == 0) {
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.TransparencyStatementActivity.2
                @Override // java.lang.Runnable
                public void run() {
                    if (TransparencyStatementActivity.this.f13838d != null) {
                        TransparencyStatementActivity.this.f13838d.setVisibility(0);
                    }
                }
            });
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public String b() {
        return f13835a;
    }

    public int g() {
        return R.string.hiad_choices_whythisad;
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        if (configuration == null) {
            return;
        }
        super.onConfigurationChanged(configuration);
        if (Build.VERSION.SDK_INT < 29) {
            return;
        }
        if (this.f13839e) {
            b(2);
            return;
        }
        int i10 = configuration.uiMode & 48;
        lw.b(f13835a, "currentNightMode=" + i10);
        if (32 == i10) {
            b(2);
        } else {
            b(0);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        boolean z10 = ah.z(this);
        this.f13839e = z10;
        if (z10) {
            setTheme(R.style.HiAdDeviceDefaultFullscreen);
        }
        super.onCreate(bundle);
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        try {
            if (menuItem.getItemId() != 16908332) {
                return super.onOptionsItemSelected(menuItem);
            }
            super.onBackPressed();
            return true;
        } catch (Throwable th2) {
            q.e("onOptionsItemSelected ex: ", f13835a, th2);
            return false;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onResume() {
        super.onResume();
        int i10 = this.f13840f;
        if (i10 == -1 || i10 == -2) {
            p();
        }
    }
}
