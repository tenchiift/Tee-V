package com.huawei.openalliance.ad.ppskit.views.web;

import android.annotation.TargetApi;
import android.graphics.Bitmap;
import android.net.Uri;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.ProgressBar;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.sv;
import com.huawei.openalliance.ad.ppskit.yk;
import com.unity3d.ads.adplayer.AndroidWebViewClient;

/* JADX INFO: loaded from: classes3.dex */
public class e extends f {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f19891b = "PureWebViewClient";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected yk f19892a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ProgressBar f19893c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private WebViewClient f19894d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private sv f19895e;

    public e(yk ykVar) {
        this.f19892a = ykVar;
    }

    private void c() {
        lw.b(f19891b, "onPageFinished");
        this.f19892a.a();
    }

    public sv a() {
        return this.f19895e;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.web.f
    public void a(WebView webView) {
        lw.b(f19891b, "onReceivedError");
        webView.loadUrl(AndroidWebViewClient.BLANK_PAGE);
        ProgressBar progressBar = this.f19893c;
        if (progressBar != null && progressBar.getVisibility() == 0) {
            this.f19893c.setVisibility(4);
        }
        yk ykVar = this.f19892a;
        if (ykVar != null) {
            ykVar.i();
        }
    }

    public void a(WebViewClient webViewClient) {
        this.f19894d = webViewClient;
    }

    public void a(ProgressBar progressBar) {
        this.f19893c = progressBar;
    }

    public void a(sv svVar) {
        this.f19895e = svVar;
    }

    @Override // android.webkit.WebViewClient
    public void onPageFinished(WebView webView, String str) {
        if (!webView.getSettings().getLoadsImagesAutomatically()) {
            webView.getSettings().setLoadsImagesAutomatically(true);
        }
        ProgressBar progressBar = this.f19893c;
        if (progressBar != null) {
            progressBar.setVisibility(4);
            this.f19893c.setProgress(100);
        }
        c();
        WebViewClient webViewClient = this.f19894d;
        if (webViewClient != null) {
            webViewClient.onPageFinished(webView, str);
        }
    }

    @Override // android.webkit.WebViewClient
    public void onPageStarted(WebView webView, String str, Bitmap bitmap) {
        lw.a(f19891b, "onPageStarted url=%s", str);
        ProgressBar progressBar = this.f19893c;
        if (progressBar != null) {
            progressBar.setVisibility(0);
        }
        WebViewClient webViewClient = this.f19894d;
        if (webViewClient != null) {
            webViewClient.onPageStarted(webView, str, bitmap);
        }
    }

    @Override // android.webkit.WebViewClient
    public void onReceivedError(WebView webView, int i10, String str, String str2) {
        super.onReceivedError(webView, i10, str, str2);
        lw.a(f19891b, "onReceivedError description:%s", str);
        a(webView);
    }

    @Override // android.webkit.WebViewClient
    @TargetApi(23)
    public void onReceivedError(WebView webView, WebResourceRequest webResourceRequest, WebResourceError webResourceError) {
        super.onReceivedError(webView, webResourceRequest, webResourceError);
        lw.a(f19891b, "onReceivedError error:%s", webResourceError.getDescription());
        a(webView);
    }

    @Override // android.webkit.WebViewClient
    @TargetApi(24)
    public boolean shouldOverrideUrlLoading(WebView webView, WebResourceRequest webResourceRequest) {
        sv svVar;
        if (this.f19892a != null && webResourceRequest != null && webResourceRequest.getUrl() != null) {
            this.f19892a.b(webResourceRequest.getUrl().toString());
        }
        if (webResourceRequest != null && (svVar = this.f19895e) != null && svVar.a(webView, webResourceRequest.getUrl())) {
            return true;
        }
        WebViewClient webViewClient = this.f19894d;
        return webViewClient != null ? webViewClient.shouldOverrideUrlLoading(webView, webResourceRequest) : super.shouldOverrideUrlLoading(webView, webResourceRequest);
    }

    @Override // android.webkit.WebViewClient
    public boolean shouldOverrideUrlLoading(WebView webView, String str) {
        yk ykVar = this.f19892a;
        if (ykVar != null) {
            ykVar.b(str);
        }
        try {
            sv svVar = this.f19895e;
            if (svVar != null && svVar.a(webView, Uri.parse(str))) {
                return true;
            }
        } catch (Exception unused) {
            lw.c(f19891b, "shouldOverrideUrlLoading Exception");
        }
        WebViewClient webViewClient = this.f19894d;
        return webViewClient != null ? webViewClient.shouldOverrideUrlLoading(webView, str) : super.shouldOverrideUrlLoading(webView, str);
    }
}
