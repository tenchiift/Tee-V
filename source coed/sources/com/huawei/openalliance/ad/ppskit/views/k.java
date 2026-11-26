package com.huawei.openalliance.ad.ppskit.views;

import android.annotation.TargetApi;
import android.content.Context;
import android.graphics.Bitmap;
import android.net.Uri;
import android.net.http.SslError;
import android.os.Message;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.View;
import android.webkit.ClientCertRequest;
import android.webkit.HttpAuthHandler;
import android.webkit.SslErrorHandler;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.ip;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.sv;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import com.huawei.openalliance.ad.ppskit.utils.dt;
import com.huawei.openalliance.ad.ppskit.yq;
import com.unity3d.ads.adplayer.AndroidWebViewClient;
import java.io.File;
import java.io.FileInputStream;

/* JADX INFO: loaded from: classes3.dex */
class k extends com.huawei.openalliance.ad.ppskit.views.web.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19682a = "PPSWebViewClient";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private boolean f19683b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f19684c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private View f19685d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private sv f19686e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private WebViewClient f19687f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private WebViewClient f19688g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private yq f19689h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f19690i;
    private long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private ip f19691k;

    public k(yq yqVar) {
        this.f19689h = yqVar;
    }

    private WebResourceResponse a(Context context, String str) {
        return new WebResourceResponse(dt.b(str), "UTF-8", new FileInputStream(new File(a(context).c(context, ip.b(str)))));
    }

    private ip a(Context context) {
        if (this.f19691k == null) {
            this.f19691k = im.a(context, aw.iZ);
        }
        return this.f19691k;
    }

    private void a(WebView webView, boolean z10) {
        if (z10) {
            webView.loadUrl(AndroidWebViewClient.BLANK_PAGE);
            yq yqVar = this.f19689h;
            if (yqVar != null) {
                yqVar.i();
            }
        }
    }

    private boolean a(String str) {
        if (this.f19686e == null || str == null || TextUtils.equals(AndroidWebViewClient.BLANK_PAGE, str)) {
            return false;
        }
        if (this.f19684c) {
            this.f19684c = false;
            return false;
        }
        if (this.f19683b) {
            return false;
        }
        this.f19683b = true;
        return true;
    }

    private boolean a(String str, Context context) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        if (!af.a(context).C(de.j(str))) {
            return false;
        }
        lw.b(f19682a, "url is blocked");
        sv svVar = this.f19686e;
        if (svVar == null) {
            return true;
        }
        svVar.c();
        return true;
    }

    private void b(WebView webView) {
        lw.b(f19682a, "processError");
        this.f19684c = true;
        View view = this.f19685d;
        if (view == null || view.getVisibility() != 0) {
            return;
        }
        this.f19685d.setVisibility(8);
        if (this.f19690i) {
            this.f19685d.setProgress(0);
        } else {
            ((HiProgressBar) this.f19685d).a();
        }
    }

    public void a(View view, boolean z10) {
        this.f19685d = view;
        this.f19690i = z10;
        if (dh.c()) {
            lw.b(f19682a, "rtl language, set rtl direction.");
            if (z10) {
                view.setRotation(180.0f);
            } else {
                view.setLayoutDirection(1);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.web.f
    public void a(WebView webView, SslErrorHandler sslErrorHandler, final SslError sslError) {
        final boolean zEquals;
        if (this.f19689h != null) {
            zEquals = TextUtils.equals(de.b(sslError.getUrl(), "/"), de.b(this.f19689h.getCurrentPageUrl(), "/"));
            if (zEquals) {
                b(webView);
            }
        } else {
            zEquals = false;
        }
        WebViewClient webViewClient = this.f19687f;
        if (webViewClient != null) {
            webViewClient.onReceivedSslError(webView, sslErrorHandler, sslError);
        } else if (zEquals) {
            a(webView, true);
        }
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.k.4
            @Override // java.lang.Runnable
            public void run() {
                if (k.this.f19689h != null) {
                    k.this.f19689h.a(sslError.getUrl(), "onReceivedSslError", "mainframe:" + zEquals + ", SSL error: " + String.valueOf(sslError));
                }
            }
        });
    }

    public void a(WebViewClient webViewClient) {
        this.f19688g = webViewClient;
    }

    public void a(sv svVar) {
        this.f19686e = svVar;
    }

    public void b(WebViewClient webViewClient) {
        this.f19687f = webViewClient;
    }

    @Override // android.webkit.WebViewClient
    public void doUpdateVisitedHistory(WebView webView, String str, boolean z10) {
        WebViewClient webViewClient = this.f19687f;
        if (webViewClient != null) {
            webViewClient.doUpdateVisitedHistory(webView, str, z10);
        } else {
            super.doUpdateVisitedHistory(webView, str, z10);
        }
    }

    @Override // android.webkit.WebViewClient
    public void onFormResubmission(WebView webView, Message message, Message message2) {
        WebViewClient webViewClient = this.f19687f;
        if (webViewClient != null) {
            webViewClient.onFormResubmission(webView, message, message2);
        } else {
            super.onFormResubmission(webView, message, message2);
        }
    }

    @Override // android.webkit.WebViewClient
    public void onLoadResource(WebView webView, String str) {
        WebViewClient webViewClient = this.f19687f;
        if (webViewClient != null) {
            webViewClient.onLoadResource(webView, str);
        } else {
            super.onLoadResource(webView, str);
        }
    }

    @Override // android.webkit.WebViewClient
    @TargetApi(23)
    public void onPageCommitVisible(WebView webView, String str) {
        WebViewClient webViewClient = this.f19687f;
        if (webViewClient != null) {
            webViewClient.onPageCommitVisible(webView, str);
        } else {
            super.onPageCommitVisible(webView, str);
        }
    }

    @Override // android.webkit.WebViewClient
    public void onPageFinished(WebView webView, String str) {
        if (!webView.getSettings().getLoadsImagesAutomatically()) {
            webView.getSettings().setLoadsImagesAutomatically(true);
        }
        View view = this.f19685d;
        if (view != null) {
            view.setVisibility(8);
            if (this.f19690i) {
                this.f19685d.setProgress(100, true);
            } else {
                ((HiProgressBar) this.f19685d).setProgress(100);
            }
        }
        if (this.f19686e != null && a(str)) {
            if (lw.a()) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                lw.a(f19682a, "onPageFinished, load finish time is: %d", Long.valueOf(jCurrentTimeMillis));
                lw.a(f19682a, "onPageFinished, load time is: %d", Long.valueOf(jCurrentTimeMillis - this.j));
            }
            this.f19686e.b();
        }
        WebViewClient webViewClient = this.f19688g;
        if (webViewClient != null) {
            webViewClient.onPageFinished(webView, str);
        }
        WebViewClient webViewClient2 = this.f19687f;
        if (webViewClient2 != null) {
            webViewClient2.onPageFinished(webView, str);
        }
    }

    @Override // android.webkit.WebViewClient
    public void onPageStarted(WebView webView, String str, Bitmap bitmap) {
        Context context = webView.getContext();
        a(context);
        long jCurrentTimeMillis = System.currentTimeMillis();
        this.j = jCurrentTimeMillis;
        lw.a(f19682a, "onPageFinished, load start time is: %d", Long.valueOf(jCurrentTimeMillis));
        if (TextUtils.isEmpty(str)) {
            return;
        }
        yq yqVar = this.f19689h;
        if (yqVar != null) {
            yqVar.b(str);
        }
        if (Uri.parse(str) != null) {
            String strJ = de.j(str);
            if (!TextUtils.isEmpty(strJ) && af.a(context).C(strJ)) {
                if (this.f19686e != null) {
                    lw.c(f19682a, "url is blocked");
                    this.f19686e.c();
                }
                yq yqVar2 = this.f19689h;
                if (yqVar2 != null) {
                    yqVar2.j();
                    return;
                }
                return;
            }
        }
        WebViewClient webViewClient = this.f19688g;
        if (webViewClient != null) {
            webViewClient.onPageStarted(webView, str, bitmap);
        }
        WebViewClient webViewClient2 = this.f19687f;
        if (webViewClient2 != null) {
            webViewClient2.onPageStarted(webView, str, bitmap);
            return;
        }
        View view = this.f19685d;
        if (view != null) {
            view.setVisibility(0);
            if (this.f19690i) {
                this.f19685d.setProgress(0);
            } else {
                ((HiProgressBar) this.f19685d).a();
            }
        }
    }

    @Override // android.webkit.WebViewClient
    @TargetApi(21)
    public void onReceivedClientCertRequest(WebView webView, ClientCertRequest clientCertRequest) {
        WebViewClient webViewClient = this.f19687f;
        if (webViewClient != null) {
            webViewClient.onReceivedClientCertRequest(webView, clientCertRequest);
        } else {
            super.onReceivedClientCertRequest(webView, clientCertRequest);
        }
    }

    @Override // android.webkit.WebViewClient
    public void onReceivedError(WebView webView, final int i10, final String str, final String str2) {
        lw.c(f19682a, "onReceivedError, errorCode: %d description: %s", Integer.valueOf(i10), str);
        b(webView);
        WebViewClient webViewClient = this.f19687f;
        if (webViewClient != null) {
            webViewClient.onReceivedError(webView, i10, str, str2);
        } else {
            a(webView, true);
        }
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.k.1
            @Override // java.lang.Runnable
            public void run() {
                if (k.this.f19689h != null) {
                    k.this.f19689h.a(str2, "onReceivedError", "mainframe:true, errorCode:" + i10 + ", desc:" + str);
                }
            }
        });
    }

    @Override // android.webkit.WebViewClient
    @TargetApi(23)
    public void onReceivedError(WebView webView, final WebResourceRequest webResourceRequest, final WebResourceError webResourceError) {
        final boolean zIsForMainFrame = webResourceRequest.isForMainFrame();
        lw.c(f19682a, "onReceivedError, isForMainFrame:" + zIsForMainFrame + ", description:" + ((Object) webResourceError.getDescription()));
        if (zIsForMainFrame) {
            b(webView);
        }
        WebViewClient webViewClient = this.f19687f;
        if (webViewClient != null) {
            webViewClient.onReceivedError(webView, webResourceRequest, webResourceError);
        } else if (zIsForMainFrame) {
            a(webView, zIsForMainFrame);
        } else {
            super.onReceivedError(webView, webResourceRequest, webResourceError);
        }
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.k.2
            @Override // java.lang.Runnable
            public void run() {
                if (k.this.f19689h != null) {
                    k.this.f19689h.a(String.valueOf(webResourceRequest.getUrl()), "onReceivedError", "mainframe:" + String.valueOf(zIsForMainFrame) + ", errorCode:" + webResourceError.getErrorCode() + ", desc:" + String.valueOf(webResourceError.getDescription()));
                }
            }
        });
    }

    @Override // android.webkit.WebViewClient
    public void onReceivedHttpAuthRequest(WebView webView, HttpAuthHandler httpAuthHandler, String str, String str2) {
        WebViewClient webViewClient = this.f19687f;
        if (webViewClient != null) {
            webViewClient.onReceivedHttpAuthRequest(webView, httpAuthHandler, str, str2);
        } else {
            super.onReceivedHttpAuthRequest(webView, httpAuthHandler, str, str2);
        }
    }

    @Override // android.webkit.WebViewClient
    @TargetApi(23)
    public void onReceivedHttpError(WebView webView, final WebResourceRequest webResourceRequest, final WebResourceResponse webResourceResponse) {
        final boolean zIsForMainFrame = webResourceRequest.isForMainFrame();
        lw.c(f19682a, "onReceivedHttpError, isForMainFrame:" + zIsForMainFrame + ", ReasonPhrase:" + webResourceResponse.getReasonPhrase());
        if (zIsForMainFrame) {
            b(webView);
        }
        WebViewClient webViewClient = this.f19687f;
        if (webViewClient != null) {
            webViewClient.onReceivedHttpError(webView, webResourceRequest, webResourceResponse);
        } else if (zIsForMainFrame) {
            a(webView, zIsForMainFrame);
        } else {
            super.onReceivedHttpError(webView, webResourceRequest, webResourceResponse);
        }
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.k.3
            @Override // java.lang.Runnable
            public void run() {
                if (k.this.f19689h != null) {
                    k.this.f19689h.a(String.valueOf(webResourceRequest.getUrl()), "onReceivedHttpError", "mainframe:" + String.valueOf(zIsForMainFrame) + ", statusCode:" + webResourceResponse.getStatusCode() + ", reasonPhrase:" + webResourceResponse.getReasonPhrase());
                }
            }
        });
    }

    @Override // android.webkit.WebViewClient
    public void onReceivedLoginRequest(WebView webView, String str, String str2, String str3) {
        WebViewClient webViewClient = this.f19687f;
        if (webViewClient != null) {
            webViewClient.onReceivedLoginRequest(webView, str, str2, str3);
        } else {
            super.onReceivedLoginRequest(webView, str, str2, str3);
        }
    }

    @Override // android.webkit.WebViewClient
    public void onScaleChanged(WebView webView, float f10, float f11) {
        WebViewClient webViewClient = this.f19687f;
        if (webViewClient != null) {
            webViewClient.onScaleChanged(webView, f10, f11);
        } else {
            super.onScaleChanged(webView, f10, f11);
        }
    }

    @Override // android.webkit.WebViewClient
    public void onTooManyRedirects(WebView webView, Message message, Message message2) {
        WebViewClient webViewClient = this.f19687f;
        if (webViewClient != null) {
            webViewClient.onTooManyRedirects(webView, message, message2);
        } else {
            super.onTooManyRedirects(webView, message, message2);
        }
    }

    @Override // android.webkit.WebViewClient
    public void onUnhandledKeyEvent(WebView webView, KeyEvent keyEvent) {
        WebViewClient webViewClient = this.f19687f;
        if (webViewClient != null) {
            webViewClient.onUnhandledKeyEvent(webView, keyEvent);
        } else {
            super.onUnhandledKeyEvent(webView, keyEvent);
        }
    }

    @Override // android.webkit.WebViewClient
    @TargetApi(21)
    public WebResourceResponse shouldInterceptRequest(WebView webView, WebResourceRequest webResourceRequest) {
        String string = webResourceRequest.getUrl().toString();
        String strB = ip.b(string);
        lw.a(f19682a, "url is : %s, diskCache url is : %s", dp.a(string), dp.a(strB));
        Context context = webView.getContext();
        if (TextUtils.isEmpty(string) || context == null) {
            return super.shouldInterceptRequest(webView, webResourceRequest);
        }
        try {
            if (a(context).f(context, strB) && dt.a(string)) {
                lw.a(f19682a, "exist cacheFile. url: %s", dp.a(string));
                return a(context, string);
            }
            lw.a(f19682a, "not exist cacheFile. url: %s", dp.a(string));
            WebViewClient webViewClient = this.f19687f;
            return webViewClient != null ? webViewClient.shouldInterceptRequest(webView, webResourceRequest) : super.shouldInterceptRequest(webView, webResourceRequest);
        } catch (Exception e10) {
            lw.c(f19682a, "Read cache file met error: %s", e10.getClass().getSimpleName());
        }
    }

    @Override // android.webkit.WebViewClient
    public WebResourceResponse shouldInterceptRequest(WebView webView, String str) {
        String strB = ip.b(str);
        lw.a(f19682a, "url is : %s, diskCache url is : %s", dp.a(str), dp.a(strB));
        Context context = webView.getContext();
        if (TextUtils.isEmpty(str) || context == null) {
            return super.shouldInterceptRequest(webView, str);
        }
        try {
            if (a(context).f(context, strB) && dt.a(str)) {
                lw.a(f19682a, "exist cacheFile. url: %s", dp.a(str));
                return a(context, str);
            }
            lw.a(f19682a, "not exist cacheFile. url: %s", dp.a(str));
            WebViewClient webViewClient = this.f19687f;
            return webViewClient != null ? webViewClient.shouldInterceptRequest(webView, str) : super.shouldInterceptRequest(webView, str);
        } catch (Exception e10) {
            lw.d(f19682a, "Read cache file met error: %s", e10.getClass().getSimpleName());
        }
    }

    @Override // android.webkit.WebViewClient
    public boolean shouldOverrideKeyEvent(WebView webView, KeyEvent keyEvent) {
        WebViewClient webViewClient = this.f19687f;
        return webViewClient != null ? webViewClient.shouldOverrideKeyEvent(webView, keyEvent) : super.shouldOverrideKeyEvent(webView, keyEvent);
    }

    @Override // android.webkit.WebViewClient
    @TargetApi(24)
    public boolean shouldOverrideUrlLoading(WebView webView, WebResourceRequest webResourceRequest) {
        sv svVar;
        if (this.f19689h != null && webResourceRequest != null && webResourceRequest.getUrl() != null) {
            if (a(webResourceRequest.getUrl().toString(), webView.getContext())) {
                return true;
            }
            this.f19689h.b(webResourceRequest.getUrl().toString());
        }
        WebViewClient webViewClient = this.f19688g;
        if (webViewClient != null && this.f19687f != null) {
            return webViewClient.shouldOverrideUrlLoading(webView, webResourceRequest) || this.f19687f.shouldOverrideUrlLoading(webView, webResourceRequest);
        }
        if (webViewClient != null) {
            return webViewClient.shouldOverrideUrlLoading(webView, webResourceRequest);
        }
        if (webResourceRequest != null && (svVar = this.f19686e) != null && svVar.a(webView, webResourceRequest.getUrl())) {
            return true;
        }
        WebViewClient webViewClient2 = this.f19687f;
        return webViewClient2 != null ? webViewClient2.shouldOverrideUrlLoading(webView, webResourceRequest) : super.shouldOverrideUrlLoading(webView, webResourceRequest);
    }

    @Override // android.webkit.WebViewClient
    public boolean shouldOverrideUrlLoading(WebView webView, String str) {
        if (this.f19689h != null) {
            if (a(str, webView.getContext())) {
                return true;
            }
            this.f19689h.b(str);
        }
        WebViewClient webViewClient = this.f19688g;
        if (webViewClient != null && this.f19687f != null) {
            return webViewClient.shouldOverrideUrlLoading(webView, str) || this.f19687f.shouldOverrideUrlLoading(webView, str);
        }
        if (webViewClient != null) {
            return webViewClient.shouldOverrideUrlLoading(webView, str);
        }
        try {
            sv svVar = this.f19686e;
            if (svVar != null && svVar.a(webView, Uri.parse(str))) {
                return true;
            }
        } catch (Exception unused) {
            lw.c(f19682a, "shouldOverrideUrlLoading Exception");
        }
        WebViewClient webViewClient2 = this.f19687f;
        return webViewClient2 != null ? webViewClient2.shouldOverrideUrlLoading(webView, str) : super.shouldOverrideUrlLoading(webView, str);
    }
}
