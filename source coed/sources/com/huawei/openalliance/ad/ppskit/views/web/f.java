package com.huawei.openalliance.ad.ppskit.views.web;

import android.content.Context;
import android.net.http.SslError;
import android.os.Handler;
import android.os.Looper;
import android.webkit.RenderProcessGoneDetail;
import android.webkit.SslErrorHandler;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.dn;

/* JADX INFO: loaded from: classes3.dex */
public class f extends WebViewClient {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19896a = "f";

    public void a(WebView webView) {
    }

    public void a(final WebView webView, SslErrorHandler sslErrorHandler, SslError sslError) {
        lw.a(f19896a, "handleSslError");
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.web.f.2
            @Override // java.lang.Runnable
            public void run() {
                f.this.a(webView);
            }
        });
    }

    @Override // android.webkit.WebViewClient
    public void onReceivedSslError(final WebView webView, final SslErrorHandler sslErrorHandler, final SslError sslError) {
        String str = f19896a;
        lw.c(str, "onReceivedSslError %s", sslError);
        if (webView == null) {
            if (sslErrorHandler != null) {
                sslErrorHandler.cancel();
                return;
            }
            return;
        }
        try {
            lw.b(str, "WebView ssl check");
            h.a(sslErrorHandler, sslError, sslError.getUrl(), webView.getContext().getApplicationContext(), new i.a() { // from class: com.huawei.openalliance.ad.ppskit.views.web.f.1
                @Override // com.huawei.openalliance.ad.ppskit.views.web.i.a
                public void a(Context context, String str2) {
                    lw.a(f.f19896a, "onProceed:%s", str2);
                    dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.web.f.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            SslErrorHandler sslErrorHandler2 = sslErrorHandler;
                            if (sslErrorHandler2 != null) {
                                sslErrorHandler2.proceed();
                            }
                        }
                    });
                }

                @Override // com.huawei.openalliance.ad.ppskit.views.web.i.a
                public void b(Context context, String str2) {
                    lw.a(f.f19896a, "onCancel:%s", str2);
                    dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.web.f.1.2
                        @Override // java.lang.Runnable
                        public void run() {
                            AnonymousClass1 anonymousClass1 = AnonymousClass1.this;
                            f.this.a(webView, sslErrorHandler, sslError);
                        }
                    });
                }
            });
        } catch (Exception | NoClassDefFoundError e10) {
            lw.c(f19896a, e10.getClass().getSimpleName());
            if (sslErrorHandler != null) {
                sslErrorHandler.cancel();
            }
        }
    }

    @Override // android.webkit.WebViewClient
    public boolean onRenderProcessGone(WebView webView, RenderProcessGoneDetail renderProcessGoneDetail) {
        return true;
    }
}
