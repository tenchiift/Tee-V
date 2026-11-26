package com.huawei.openalliance.ad.ppskit.views.web;

import android.annotation.TargetApi;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.text.TextUtils;
import android.view.View;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebView;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.n;
import com.huawei.openalliance.ad.ppskit.utils.w;
import com.huawei.openalliance.ad.ppskit.views.HiProgressBar;
import com.unity3d.ads.adplayer.AndroidWebViewClient;
import java.net.URISyntaxException;

/* JADX INFO: loaded from: classes3.dex */
public class g extends f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19905a = "g";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f19906b = "com.huawei.systemmanager";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f19907c = "com.hihonor.systemmanager";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f19908d = "com.huawei.dataprivacycenter.MainActivity";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private View f19909e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private b f19910f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f19911g = false;

    public g(b bVar) {
        this.f19910f = bVar;
    }

    private void a() {
        lw.b(f19905a, "onPageFinished");
        this.f19910f.c();
    }

    private boolean a(String str) {
        String str2 = f19906b;
        Context contextA = this.f19910f.a();
        if (contextA != null && !TextUtils.isEmpty(str)) {
            if (TextUtils.equals(str, "oobe://more")) {
                try {
                    Intent intent = new Intent();
                    if (!n.a(contextA, f19906b)) {
                        str2 = f19907c;
                    }
                    intent.setClassName(str2, f19908d);
                    intent.setClipData(aw.ko);
                    contextA.startActivity(intent);
                } catch (Exception e10) {
                    lw.c(f19905a, e10.getClass().getSimpleName());
                }
                return true;
            }
            if (!str.startsWith("http")) {
                try {
                    Intent uri = Intent.parseUri(str, 1);
                    uri.addCategory("android.intent.category.BROWSABLE");
                    uri.addFlags(268435456);
                    if (ay.b(contextA)) {
                        uri.addFlags(32768);
                    }
                    uri.setComponent(null);
                    uri.setSelector(null);
                    if (contextA.getPackageManager().queryIntentActivities(uri, 0).size() > 0) {
                        uri.setClipData(aw.ko);
                        contextA.startActivity(uri);
                    }
                } catch (URISyntaxException e11) {
                    lw.c(f19905a, e11.getClass().getSimpleName());
                }
                return true;
            }
        }
        return false;
    }

    private void b(String str) {
        w.a(this.f19910f.a(), str);
    }

    public void a(View view, boolean z10) {
        this.f19909e = view;
        this.f19911g = z10;
        if (dh.c()) {
            lw.b(f19905a, "rtl language, set rtl direction.");
            if (z10) {
                view.setRotation(180.0f);
            } else {
                view.setLayoutDirection(1);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.web.f
    public void a(WebView webView) {
        Context contextA;
        lw.b(f19905a, "onReceivedError");
        b bVar = this.f19910f;
        if (bVar == null || (((contextA = bVar.a()) == null || !dh.o(contextA)) && !ah.C(contextA))) {
            webView.loadUrl(AndroidWebViewClient.BLANK_PAGE);
            View view = this.f19909e;
            if (view != null && view.getVisibility() == 0) {
                this.f19909e.setVisibility(4);
            }
            b bVar2 = this.f19910f;
            if (bVar2 != null) {
                bVar2.b();
            }
        }
    }

    @Override // android.webkit.WebViewClient
    public void onPageFinished(WebView webView, String str) {
        View view = this.f19909e;
        if (view != null) {
            view.setVisibility(4);
            if (this.f19911g) {
                this.f19909e.setProgress(100, true);
            } else {
                ((HiProgressBar) this.f19909e).setProgress(100);
            }
        }
        a();
    }

    @Override // android.webkit.WebViewClient
    public void onPageStarted(WebView webView, String str, Bitmap bitmap) {
        lw.a(f19905a, "onPageStarted url=%s", str);
        View view = this.f19909e;
        if (view != null) {
            view.setVisibility(0);
        }
    }

    @Override // android.webkit.WebViewClient
    public void onReceivedError(WebView webView, int i10, String str, String str2) {
        super.onReceivedError(webView, i10, str, str2);
        lw.a(f19905a, "onReceivedError description:%s", str);
        a(webView);
    }

    @Override // android.webkit.WebViewClient
    @TargetApi(23)
    public void onReceivedError(WebView webView, WebResourceRequest webResourceRequest, WebResourceError webResourceError) {
        super.onReceivedError(webView, webResourceRequest, webResourceError);
        lw.a(f19905a, "onReceivedError error:%s", webResourceError.getDescription());
        a(webView);
    }

    @Override // android.webkit.WebViewClient
    @TargetApi(21)
    public boolean shouldOverrideUrlLoading(WebView webView, WebResourceRequest webResourceRequest) {
        lw.a(f19905a, "WebResourceRequest url=%s", webResourceRequest.getUrl().toString());
        String string = webResourceRequest.getUrl().toString();
        if (!a(string)) {
            b(string);
        }
        return true;
    }

    @Override // android.webkit.WebViewClient
    public boolean shouldOverrideUrlLoading(WebView webView, String str) {
        lw.a(f19905a, "shouldOverrideUrlLoading url=%s", str);
        if (!a(str)) {
            b(str);
        }
        return true;
    }
}
