package com.huawei.opendevice.open;

import ag.h0;
import android.annotation.TargetApi;
import android.app.ActionBar;
import android.app.Activity;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Color;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.webkit.ConsoleMessage;
import android.webkit.JavascriptInterface;
import android.webkit.WebChromeClient;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import android.widget.Toolbar;
import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.activity.SafeActivity;
import com.huawei.openalliance.ad.ppskit.aj;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.cd;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.ag;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bt;
import com.huawei.openalliance.ad.ppskit.utils.ci;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.views.HiProgressBar;
import com.huawei.openalliance.ad.ppskit.views.web.NetworkLoadStatusView;
import com.huawei.openalliance.ad.ppskit.views.web.g;
import com.huawei.openalliance.ad.ppskit.xs;
import com.huawei.uikit.phone.hwprogressbar.widget.HwProgressBar;
import d7.j;
import ha.a0;
import ha.z;
import java.lang.ref.WeakReference;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public abstract class BaseWebActivity extends SafeActivity implements NetworkLoadStatusView.a, com.huawei.openalliance.ad.ppskit.views.web.b, a0 {
    public boolean X;
    public NetworkLoadStatusView Y;
    public WebView Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public View f20835a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public View f20836b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public String f20837c0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public ci f20844j0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final f f20838d0 = new f();

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f20839e0 = false;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public boolean f20840f0 = true;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public boolean f20841g0 = false;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public boolean f20842h0 = false;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public boolean f20843i0 = false;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final z f20845k0 = new z();

    public class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ View f20846a;

        public a(View view) {
            this.f20846a = view;
        }

        @Override // java.lang.Runnable
        public final void run() {
            WebView webView;
            int id2 = this.f20846a.getId();
            BaseWebActivity baseWebActivity = BaseWebActivity.this;
            if (id2 == R.id.privacy_set_network) {
                dh.r(baseWebActivity);
            } else {
                if (!ah.e(baseWebActivity) || (webView = baseWebActivity.Z) == null) {
                    return;
                }
                webView.loadUrl(baseWebActivity.f20837c0);
            }
        }
    }

    public class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ String f20848a;

        public b(String str) {
            this.f20848a = str;
        }

        @Override // java.lang.Runnable
        public final void run() {
            WebView webView = BaseWebActivity.this.Z;
            if (webView != null) {
                webView.loadUrl(this.f20848a);
            }
        }
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public BaseWebActivity f20850a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f20851b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f20852c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f20853d;

        public static String a(String str) {
            if (TextUtils.isEmpty(str)) {
                return "";
            }
            return str.length() == 1 ? "0".concat(str) : str;
        }

        @JavascriptInterface
        public String getPkgName() {
            return this.f20850a.getPackageName();
        }

        @JavascriptInterface
        public boolean isDarkMode() {
            return dh.s(this.f20850a);
        }

        @JavascriptInterface
        public boolean isEMuiVersion10() {
            return ah.e();
        }

        @JavascriptInterface
        public boolean isEinkDevice() {
            return ah.C(this.f20850a);
        }

        @JavascriptInterface
        public boolean isHarmonyOS() {
            return this.f20853d;
        }

        @JavascriptInterface
        public boolean isPortableScreenDevice() {
            return ah.D(this.f20850a);
        }

        @JavascriptInterface
        public boolean isSpanVisible(String str) {
            return ConfigSpHandler.a(this.f20850a).t(str);
        }

        @JavascriptInterface
        public boolean isTv() {
            return ah.z(this.f20850a);
        }

        @JavascriptInterface
        public String queryAdsBrainLables() {
            return com.huawei.openalliance.ad.ppskit.utils.f.u(this.f20850a);
        }

        @JavascriptInterface
        public int queryApiLevel() {
            return Build.VERSION.SDK_INT;
        }

        @JavascriptInterface
        public String querySite() {
            return dh.E(this.f20850a);
        }

        /* JADX WARN: Code duplicated, block: B:12:0x0015 A[Catch: Exception -> 0x000f, TryCatch #0 {Exception -> 0x000f, blocks: (B:3:0x0006, B:5:0x000a, B:12:0x0015, B:14:0x002c, B:10:0x0011, B:13:0x0021), top: B:18:0x0006 }] */
        @JavascriptInterface
        public String queryThemeColor() {
            int color;
            BaseWebActivity baseWebActivity = this.f20850a;
            try {
                if (this.f20853d && !this.f20852c) {
                    color = baseWebActivity.getResources().getColor(R.color.hiad_emui_accent);
                } else if (this.f20851b) {
                    color = baseWebActivity.getResources().getColor(R.color.hiad_dark_mode_tag_color);
                } else {
                    color = baseWebActivity.getResources().getColor(R.color.hiad_emui_accent);
                }
                StringBuffer stringBuffer = new StringBuffer("#");
                String hexString = Integer.toHexString(Color.alpha(color));
                String hexString2 = Integer.toHexString(Color.red(color));
                String hexString3 = Integer.toHexString(Color.green(color));
                String hexString4 = Integer.toHexString(Color.blue(color));
                String strA = a(hexString);
                String strA2 = a(hexString2);
                String strA3 = a(hexString3);
                String strA4 = a(hexString4);
                stringBuffer.append(strA);
                stringBuffer.append(strA2);
                stringBuffer.append(strA3);
                stringBuffer.append(strA4);
                lw.a("BaseWebActivity", " color=%s", stringBuffer.toString());
                return stringBuffer.toString().toUpperCase(Locale.ENGLISH);
            } catch (Exception e10) {
                lw.b("BaseWebActivity", "catch theme color exception:".concat(e10.getClass().getName()));
                return "#FF007DFF";
            }
        }

        @JavascriptInterface
        public boolean showMore() {
            return s.g(this.f20850a) && ah.e();
        }
    }

    public static class d implements a0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public WeakReference<a0> f20854a;

        @Override // ha.a0
        public final void a(z zVar) {
            a0 a0Var = this.f20854a.get();
            if (a0Var != null) {
                a0Var.a(zVar);
            }
        }
    }

    public static final class e implements View.OnLongClickListener {
        @Override // android.view.View.OnLongClickListener
        public final boolean onLongClick(View view) {
            return true;
        }
    }

    public class f extends WebChromeClient {
        public f() {
        }

        @Override // android.webkit.WebChromeClient
        public final boolean onConsoleMessage(ConsoleMessage consoleMessage) {
            if (lw.a()) {
                lw.a("BaseWebActivity", "logFromJs: %s", consoleMessage.message());
            }
            return super.onConsoleMessage(consoleMessage);
        }

        @Override // android.webkit.WebChromeClient
        public final void onProgressChanged(WebView webView, int i10) {
            BaseWebActivity.this.a(i10);
            super.onProgressChanged(webView, i10);
        }
    }

    public static void c(BaseWebActivity baseWebActivity) {
        WindowManager.LayoutParams attributes = baseWebActivity.getWindow().getAttributes();
        try {
            attributes.getClass().getDeclaredField("layoutInDisplayCutoutMode").setInt(attributes, 1);
            baseWebActivity.getWindow().setAttributes(attributes);
        } catch (Throwable unused) {
            lw.c("BaseWebActivity", "setLayoutMode error");
        }
    }

    public String Q() {
        return null;
    }

    public final void R() {
        LayoutInflater layoutInflater;
        int i10;
        WebSettings settings;
        ActionBar actionBar = getActionBar();
        if (ag.a(getApplicationContext()).b()) {
            if (actionBar != null) {
                actionBar.hide();
            }
        } else if (actionBar != null) {
            actionBar.setDisplayHomeAsUpEnabled(true);
            if (!this.f20839e0) {
                layoutInflater = getLayoutInflater();
                i10 = R.layout.action_bar_title_layout;
            } else if (this.f20842h0) {
                dh.a((Activity) this);
                layoutInflater = getLayoutInflater();
                i10 = R.layout.action_bar_title_layout_hm;
            } else if (d() != 0) {
                actionBar.setTitle(d());
            }
            b(actionBar, layoutInflater.inflate(i10, (ViewGroup) null));
        }
        View viewFindViewById = findViewById(R.id.content_statement);
        this.f20835a0 = viewFindViewById;
        viewFindViewById.setFitsSystemWindows(true);
        this.Z = (WebView) findViewById(R.id.content_webview);
        if (this.f20843i0) {
            HwProgressBar hwProgressBar = new HwProgressBar(this, (AttributeSet) null, ga.c.Widget_Emui_HwProgressBar_Horizontal);
            this.f20836b0 = hwProgressBar;
            hwProgressBar.setProgressDrawable(getResources().getDrawable(ga.b.hwprogressbar_horizontal_emui));
            this.f20836b0.setFlickerEnable(true);
        } else {
            this.f20836b0 = new HiProgressBar(this);
        }
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, ay.a(this, 2.0f));
        layoutParams.addRule(2, R.id.content_webview);
        ((LinearLayout) this.f20835a0).addView(this.f20836b0, 0, layoutParams);
        WebView webView = this.Z;
        if (webView != null) {
            webView.setBackgroundColor(0);
        }
        WebView webView2 = this.Z;
        if (webView2 != null && (settings = webView2.getSettings()) != null) {
            if (this.f20841g0) {
                settings.setTextZoom(100);
            }
            settings.setLoadsImagesAutomatically(true);
            settings.setUseWideViewPort(true);
            settings.setLoadWithOverviewMode(true);
            settings.setJavaScriptEnabled(true);
            settings.setAllowFileAccess(false);
            settings.setCacheMode(2);
            settings.setSupportZoom(true);
            settings.setBuiltInZoomControls(true);
            settings.setDisplayZoomControls(false);
            settings.setGeolocationEnabled(false);
            settings.setAllowContentAccess(false);
            onConfigurationChanged(getResources().getConfiguration());
        }
        g gVar = new g(this);
        gVar.a(this.f20836b0, this.f20843i0);
        WebView webView3 = this.Z;
        if (webView3 != null) {
            webView3.setWebChromeClient(this.f20838d0);
            this.Z.setWebViewClient(gVar);
            WebView webView4 = this.Z;
            c cVar = new c();
            cVar.f20851b = true;
            cVar.f20852c = false;
            cVar.f20853d = false;
            cVar.f20850a = this;
            aj ajVarA = s.a(this);
            cVar.f20851b = ay.b(this);
            cVar.f20852c = ah.z(this);
            cVar.f20853d = ajVarA.f() || s.a();
            webView4.addJavascriptInterface(cVar, aw.dj);
            this.Z.requestFocus();
        }
        d(this);
        d dVar = new d();
        dVar.f20854a = new WeakReference<>(this);
        h0.f597d = dVar;
        NetworkLoadStatusView networkLoadStatusView = (NetworkLoadStatusView) findViewById(R.id.status_view);
        this.Y = networkLoadStatusView;
        if (networkLoadStatusView != null) {
            networkLoadStatusView.setState(1);
            this.Y.setOnEmptyClickListener(this);
            this.Y.setClickable(true);
            this.Y.setFitsSystemWindows(true);
        }
        if (!this.f20842h0 || this.f20841g0) {
            return;
        }
        int color = getResources().getColor(R.color.hiad_emui_color_subbg);
        this.f20835a0.setBackgroundColor(color);
        this.Y.setBackgroundColor(color);
    }

    public final void S() {
        View decorView;
        try {
            Window window = getWindow();
            if (window == null || (decorView = window.getDecorView()) == null) {
                return;
            }
            decorView.setSystemUiVisibility(decorView.getSystemUiVisibility() | 4098);
        } catch (Throwable unused) {
            lw.b("BaseWebActivity", "hideNavigation error ");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.web.b
    public final Context a() {
        return this;
    }

    public final void a(int i10) {
        View view = this.f20836b0;
        if (view != null) {
            if (i10 == 100) {
                view.setVisibility(8);
                return;
            }
            if (view.getVisibility() == 8) {
                this.f20836b0.setVisibility(0);
            }
            if (this.f20843i0) {
                this.f20836b0.setProgress(i10, true);
            } else {
                ((HiProgressBar) this.f20836b0).setProgress(i10);
            }
        }
    }

    @Override // ha.a0
    public final void a(z zVar) {
        lw.b("BaseWebActivity", "onPrivacyInfoUpdate");
        z zVar2 = this.f20845k0;
        zVar2.getClass();
        long j = zVar.f23936c;
        if (j != -1) {
            zVar2.f23936c = j;
        }
        long j10 = zVar.f23937d;
        if (j10 != -1) {
            zVar2.f23937d = j10;
        }
        zVar2.f23934a = zVar.f23934a;
        zVar2.f23935b = zVar.f23935b;
        zVar2.f23938e = zVar.f23938e;
        zVar2.f23939f = zVar.f23939f;
    }

    public final void a(String str) {
        lw.b("BaseWebActivity", "onGrsSuccess");
        this.f20837c0 = str;
        dn.a(new b(str));
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.web.b
    public final void b() {
        NetworkLoadStatusView networkLoadStatusView;
        int i10;
        if (this.Y == null) {
            return;
        }
        if (ah.e(this)) {
            networkLoadStatusView = this.Y;
            i10 = -1;
        } else {
            networkLoadStatusView = this.Y;
            i10 = -2;
        }
        networkLoadStatusView.setState(i10);
    }

    public final void b(ActionBar actionBar, View view) {
        actionBar.setDisplayShowTitleEnabled(false);
        actionBar.setDisplayShowCustomEnabled(true);
        actionBar.setCustomView(view);
        actionBar.setElevation(0.0f);
        try {
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -2);
            Toolbar toolbar = (Toolbar) view.getParent();
            if (toolbar != null) {
                toolbar.setLayoutParams(layoutParams);
                if (this.f20842h0) {
                    toolbar.setBackgroundColor(getResources().getColor(R.color.hiad_emui_color_subbg));
                }
                view.post(new ha.b(this, view, toolbar));
            }
        } catch (Throwable unused) {
            lw.c("BaseWebActivity", "setCustomToolBar error.");
        }
        if (d() != 0) {
            ((TextView) findViewById(R.id.custom_action_bar_title)).setText(d());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.web.b
    public final void c() {
        NetworkLoadStatusView networkLoadStatusView = this.Y;
        if (networkLoadStatusView == null) {
            return;
        }
        if (networkLoadStatusView.getCurrentState() == 1 && ah.e(this)) {
            this.Y.setState(0);
        }
        this.Y.setState(1);
    }

    public int d() {
        return 0;
    }

    public void d(BaseWebActivity baseWebActivity) {
    }

    @TargetApi(29)
    public final void e(int i10) {
        WebView webView;
        WebSettings settings;
        if (Build.VERSION.SDK_INT < 29 || (webView = this.Z) == null || (settings = webView.getSettings()) == null) {
            return;
        }
        settings.setForceDark(i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public final void finish() {
        super.finish();
        if (this.f20844j0 == null) {
            this.f20844j0 = new ci(this);
        }
        this.f20844j0.a(2);
    }

    public int h() {
        return 0;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.web.NetworkLoadStatusView.a
    public void onClick(View view) {
        dn.a(new a(view));
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        int i10 = configuration.uiMode & 48;
        lw.b("BaseWebActivity", "currentNightMode=" + i10);
        if (ah.z(getApplicationContext())) {
            e(0);
        } else if (32 == i10) {
            e(2);
        } else {
            e(0);
        }
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0087  */
    /* JADX WARN: Code duplicated, block: B:31:0x0099  */
    /* JADX WARN: Code duplicated, block: B:35:0x00b4 A[Catch: all -> 0x00b8, RuntimeException -> 0x00ba, TryCatch #2 {RuntimeException -> 0x00ba, all -> 0x00b8, blocks: (B:33:0x00ae, B:35:0x00b4, B:40:0x00bc, B:42:0x00c0, B:43:0x00c8), top: B:48:0x00ae }] */
    /* JADX WARN: Code duplicated, block: B:42:0x00c0 A[Catch: all -> 0x00b8, RuntimeException -> 0x00ba, TryCatch #2 {RuntimeException -> 0x00ba, all -> 0x00b8, blocks: (B:33:0x00ae, B:35:0x00b4, B:40:0x00bc, B:42:0x00c0, B:43:0x00c8), top: B:48:0x00ae }] */
    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        int identifier;
        aj ajVarA;
        boolean z10;
        try {
            if (this.f20840f0 && s.a()) {
                identifier = R.style.HiAdDroiSettingTheme;
            } else {
                if (s.c(this)) {
                    identifier = getResources().getIdentifier("androidhwext:style/Theme.Emui.WithActionBar", null, null);
                    if (identifier > 0) {
                    }
                    bt.a(this, 3);
                    boolean zO = dh.o(this);
                    lw.b("BaseWebActivity", "is oobe: " + zO);
                    if (getResources().getConfiguration().orientation == 2 && !zO) {
                        getWindow().setFlags(1024, 1024);
                    }
                    ci ciVar = new ci(this);
                    this.f20844j0 = ciVar;
                    ciVar.a(1);
                    ajVarA = s.a(this);
                    this.f20840f0 = ay.b(this);
                    this.f20841g0 = ah.z(this);
                    if (!ajVarA.f() || s.a()) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    this.f20842h0 = z10;
                    this.f20843i0 = this.f20841g0 && z10 && ajVarA.a(cd.f14497a);
                    dh.n(this);
                    super.onCreate(bundle);
                    this.f20839e0 = s.b(this);
                    this.X = ay.c(this);
                    if (dh.o(this)) {
                        S();
                    }
                    if (this.f20840f0) {
                        xs.a(new j());
                    }
                    c(this);
                    setContentView(h());
                    R();
                    dh.a(this.f20835a0, this);
                    return;
                }
                identifier = R.style.HiAdDeviceDefault;
            }
            if (dh.o(this)) {
                S();
            }
            if (this.f20840f0) {
                xs.a(new j());
            }
            c(this);
            setContentView(h());
            R();
            dh.a(this.f20835a0, this);
            return;
        } catch (RuntimeException e10) {
            r.h(e10, "onCreate ", "BaseWebActivity");
            return;
        } catch (Throwable th2) {
            q.e("onCreate ex: ", "BaseWebActivity", th2);
            return;
        }
        setTheme(identifier);
        bt.a(this, 3);
        boolean zO2 = dh.o(this);
        lw.b("BaseWebActivity", "is oobe: " + zO2);
        if (getResources().getConfiguration().orientation == 2) {
            getWindow().setFlags(1024, 1024);
        }
        ci ciVar2 = new ci(this);
        this.f20844j0 = ciVar2;
        ciVar2.a(1);
        ajVarA = s.a(this);
        this.f20840f0 = ay.b(this);
        this.f20841g0 = ah.z(this);
        if (ajVarA.f()) {
            z10 = true;
        } else {
            z10 = true;
        }
        this.f20842h0 = z10;
        this.f20843i0 = this.f20841g0 && z10 && ajVarA.a(cd.f14497a);
        dh.n(this);
        super.onCreate(bundle);
        this.f20839e0 = s.b(this);
        this.X = ay.c(this);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public final void onDestroy() {
        super.onDestroy();
        h0.f597d = null;
    }

    @Override // android.app.Activity
    public final boolean onOptionsItemSelected(MenuItem menuItem) {
        try {
            if (menuItem.getItemId() != 16908332) {
                return super.onOptionsItemSelected(menuItem);
            }
            super.onBackPressed();
            return true;
        } catch (RuntimeException e10) {
            r.h(e10, "onOptionsItemSelected ", "BaseWebActivity");
            return false;
        } catch (Throwable th2) {
            q.e("onOptionsItemSelected ex: ", "BaseWebActivity", th2);
            return false;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public final void onPause() {
        z zVar;
        super.onPause();
        if (dh.o(this) || (zVar = this.f20845k0) == null) {
            return;
        }
        if (lw.a()) {
            lw.a("BaseWebActivity", "onPause, record privacy close time.");
        }
        zVar.f23937d = ay.d();
        zVar.f23934a = Q();
        new com.huawei.openalliance.ad.ppskit.aw(getApplicationContext()).a(zVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public final void onResume() {
        z zVar;
        super.onResume();
        if (dh.o(this)) {
            S();
        }
        if (dh.o(this) || (zVar = this.f20845k0) == null) {
            return;
        }
        if (lw.a()) {
            lw.a("BaseWebActivity", "onResume, record privacy open time.");
        }
        zVar.f23936c = ay.d();
    }
}
