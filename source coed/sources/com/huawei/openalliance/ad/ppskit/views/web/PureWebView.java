package com.huawei.openalliance.ad.ppskit.views.web;

import android.annotation.TargetApi;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.util.AttributeSet;
import android.view.View;
import android.webkit.WebChromeClient;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.sl;
import com.huawei.openalliance.ad.ppskit.sv;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.dt;
import com.huawei.openalliance.ad.ppskit.yk;
import com.unity3d.ads.adplayer.AndroidWebViewClient;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PureWebView extends RelativeLayout implements PureNetworkLoadStatusView.a, PureNetworkLoadStatusView.b, yk {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19851a = "PureWebView";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ProgressBar f19852b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private PureNetworkLoadStatusView f19853c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private WebView f19854d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private String f19855e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private sv f19856f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private e f19857g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Handler f19858h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private long f19859i;
    private boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private int f19860k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private a f19861l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private final Runnable f19862m;

    public interface a {
        void a(int i10);
    }

    public class b extends WebChromeClient {
        private b() {
        }

        @Override // android.webkit.WebChromeClient
        public void onProgressChanged(WebView webView, int i10) {
            PureWebView.this.a(i10);
            super.onProgressChanged(webView, i10);
        }

        @Override // android.webkit.WebChromeClient
        public void onReceivedTitle(WebView webView, String str) {
            super.onReceivedTitle(webView, str);
        }
    }

    public PureWebView(Context context) {
        super(context);
        this.j = false;
        this.f19862m = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.web.PureWebView.1
            @Override // java.lang.Runnable
            public void run() {
                if (PureWebView.this.f19860k < 100) {
                    PureWebView.this.i();
                    PureWebView.this.f19854d.stopLoading();
                }
            }
        };
        a(context);
    }

    public PureWebView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.j = false;
        this.f19862m = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.web.PureWebView.1
            @Override // java.lang.Runnable
            public void run() {
                if (PureWebView.this.f19860k < 100) {
                    PureWebView.this.i();
                    PureWebView.this.f19854d.stopLoading();
                }
            }
        };
        a(context);
    }

    public PureWebView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.j = false;
        this.f19862m = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.web.PureWebView.1
            @Override // java.lang.Runnable
            public void run() {
                if (PureWebView.this.f19860k < 100) {
                    PureWebView.this.i();
                    PureWebView.this.f19854d.stopLoading();
                }
            }
        };
    }

    @TargetApi(21)
    public PureWebView(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.j = false;
        this.f19862m = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.web.PureWebView.1
            @Override // java.lang.Runnable
            public void run() {
                if (PureWebView.this.f19860k < 100) {
                    PureWebView.this.i();
                    PureWebView.this.f19854d.stopLoading();
                }
            }
        };
        a(context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(int i10) {
        ProgressBar progressBar;
        lw.a(f19851a, "handleProgressChanged:" + i10);
        this.f19860k = i10;
        if (this.j || (progressBar = this.f19852b) == null) {
            return;
        }
        if (i10 == 100) {
            progressBar.setVisibility(8);
            return;
        }
        if (progressBar.getVisibility() == 8) {
            this.f19852b.setVisibility(0);
        }
        this.f19852b.setProgress(i10);
    }

    private void a(long j) {
        if (this.f19858h == null) {
            this.f19858h = new Handler(Looper.getMainLooper());
        }
        this.f19858h.removeCallbacks(this.f19862m);
        this.f19858h.postDelayed(this.f19862m, j);
    }

    private void a(Context context) {
        View.inflate(context, R.layout.pure_web_layout, this);
        this.f19854d = (WebView) findViewById(R.id.content_webview);
        this.f19852b = (ProgressBar) findViewById(R.id.web_progress);
        PureNetworkLoadStatusView pureNetworkLoadStatusView = (PureNetworkLoadStatusView) findViewById(R.id.status_view);
        this.f19853c = pureNetworkLoadStatusView;
        if (pureNetworkLoadStatusView != null) {
            pureNetworkLoadStatusView.setState(1);
            this.f19853c.setOnEmptyClickListener(this);
            this.f19853c.setClickable(true);
            this.f19853c.setOnConfigurationChangedListener(this);
        }
        this.f19856f = new sl(context, this);
        this.f19854d.setWebChromeClient(new b());
        WebView webView = this.f19854d;
        e eVar = new e(this);
        this.f19857g = eVar;
        webView.setWebViewClient(eVar);
        this.f19857g.a(this.f19856f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(String str, long j) {
        lw.a(f19851a, "startLoad");
        this.f19860k = 0;
        PureNetworkLoadStatusView pureNetworkLoadStatusView = this.f19853c;
        if (pureNetworkLoadStatusView != null) {
            pureNetworkLoadStatusView.setState(1);
        }
        this.f19854d.setVisibility(4);
        if (j > 0) {
            a(j);
        }
        this.f19856f.a(str, getWebView());
    }

    @Override // com.huawei.openalliance.ad.ppskit.yk
    public void a() {
        lw.a(f19851a, "showPageFinishPage");
        PureNetworkLoadStatusView pureNetworkLoadStatusView = this.f19853c;
        if (pureNetworkLoadStatusView == null) {
            return;
        }
        int currentState = pureNetworkLoadStatusView.getCurrentState();
        lw.a(f19851a, "state:%s", Integer.valueOf(currentState));
        if (this.f19853c.getCurrentState() == 1 && ah.e(getContext())) {
            this.f19853c.setState(0);
            WebView webView = this.f19854d;
            if (webView != null) {
                webView.setVisibility(0);
                this.f19854d.requestFocus();
            }
        }
        a aVar = this.f19861l;
        if (aVar != null) {
            aVar.a(currentState);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.web.PureNetworkLoadStatusView.b
    public void a(final View view) {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.web.PureWebView.2
            @Override // java.lang.Runnable
            public void run() {
                if (view.getId() == R.id.privacy_set_network) {
                    dh.r(PureWebView.this.getContext());
                    return;
                }
                if (ah.e(PureWebView.this.getContext())) {
                    PureWebView pureWebView = PureWebView.this;
                    pureWebView.b(pureWebView.getCurrentPageUrl(), PureWebView.this.f19859i);
                } else if (PureWebView.this.f19853c != null) {
                    PureWebView.this.f19853c.setState(-2);
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.web.PureNetworkLoadStatusView.a
    public void a(PureNetworkLoadStatusView pureNetworkLoadStatusView) {
        WebView webView;
        View rootView;
        if (pureNetworkLoadStatusView == null || (webView = this.f19854d) == null || (rootView = webView.getRootView()) == null || rootView.getParent() != null) {
            return;
        }
        pureNetworkLoadStatusView.addView(rootView);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yk
    public void a(Object obj, String str) {
        this.f19856f.a(obj, str, getWebView());
    }

    @Override // com.huawei.openalliance.ad.ppskit.yk
    public void a(String str) {
        a(str, 0L);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yk
    public void a(final String str, final long j) {
        this.f19859i = j;
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.web.PureWebView.3
            @Override // java.lang.Runnable
            public void run() {
                PureWebView.this.f19855e = str;
                PureWebView.this.b();
                PureWebView.this.b(str, j);
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.yq
    public void a(String str, String str2, String str3) {
    }

    public void b() {
        WebView webView = getWebView();
        if (webView == null) {
            return;
        }
        webView.setBackgroundColor(0);
        dt.a(webView);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yq
    public void b(String str) {
        this.f19855e = str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yq
    public String getCurrentPageUrl() {
        return this.f19855e;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yk
    public WebView getWebView() {
        return this.f19854d;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yq
    public void i() {
        PureNetworkLoadStatusView pureNetworkLoadStatusView;
        int i10;
        if (this.f19853c == null) {
            return;
        }
        if (ah.e(getContext())) {
            pureNetworkLoadStatusView = this.f19853c;
            i10 = -1;
        } else {
            pureNetworkLoadStatusView = this.f19853c;
            i10 = -2;
        }
        pureNetworkLoadStatusView.setState(i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yq
    public void j() {
        WebView webView = this.f19854d;
        if (webView != null) {
            webView.loadUrl(AndroidWebViewClient.BLANK_PAGE);
        }
        ProgressBar progressBar = this.f19852b;
        if (progressBar != null) {
            progressBar.setVisibility(8);
        }
    }

    public void setOnLoadFinishedListener(a aVar) {
        this.f19861l = aVar;
    }

    public void setProcessBarNeedHide(boolean z10) {
        this.j = z10;
        ProgressBar progressBar = this.f19852b;
        if (progressBar != null) {
            progressBar.setVisibility(z10 ? 8 : 0);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yk
    public void setWebViewClient(WebViewClient webViewClient) {
        this.f19857g.a(webViewClient);
    }
}
