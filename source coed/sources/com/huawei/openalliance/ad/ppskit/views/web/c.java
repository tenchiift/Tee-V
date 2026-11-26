package com.huawei.openalliance.ad.ppskit.views.web;

import android.annotation.SuppressLint;
import android.content.Context;
import android.text.TextUtils;
import android.webkit.JavascriptInterface;
import android.webkit.WebView;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.ip;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import com.huawei.openalliance.ad.ppskit.utils.dt;
import com.huawei.openalliance.ad.ppskit.utils.r;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class c implements d.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19871a = "PreloadWebView";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @SuppressLint({"StaticFieldLeak"})
    private static c f19872b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final byte[] f19873c = new byte[0];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f19874i = 2000;
    private static final int j = 2000;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private WebView f19875d;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f19878g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f19879h;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Map<String, Integer> f19877f = new HashMap(5);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private d f19876e = new d(this);

    public static class a {
        private a() {
        }

        @JavascriptInterface
        public boolean isPreload() {
            lw.a(c.f19871a, "isPreload:true");
            return true;
        }
    }

    public class b extends f {
        public b() {
        }

        @Override // android.webkit.WebViewClient
        public void onLoadResource(WebView webView, String str) {
            lw.a(c.f19871a, "onLoadResource. url: %s", dp.a(str));
            int iIntValue = c.this.f19877f.get(c.this.f19878g) == null ? 0 : ((Integer) c.this.f19877f.get(c.this.f19878g)).intValue();
            if (!dt.a(str) || iIntValue >= c.this.f19879h) {
                lw.a(c.f19871a, "don't download url: %s", dp.a(str));
            } else {
                c.this.f19877f.put(c.this.f19878g, Integer.valueOf(iIntValue + 1));
                c.b(webView.getContext(), str);
            }
            super.onLoadResource(webView, str);
        }
    }

    private c(Context context) {
        WebView webView = new WebView(context);
        this.f19875d = webView;
        dt.a(webView);
        this.f19875d.setWebViewClient(new b());
        this.f19875d.addJavascriptInterface(new a(), aw.cR);
        dh.n(context);
    }

    public static c a(Context context) {
        c cVar;
        synchronized (f19873c) {
            try {
                if (f19872b == null) {
                    f19872b = new c(context);
                }
                cVar = f19872b;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return cVar;
    }

    private static void b() {
        synchronized (f19873c) {
            f19872b = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(final Context context, final String str) {
        final ip ipVarA = im.a(context, aw.iZ);
        ipVarA.b(context, ConfigSpHandler.a(context).J().longValue());
        ipVarA.a(context, aw.f14312jb);
        ipVarA.a(context, 100);
        r.n(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.web.c.1
            @Override // java.lang.Runnable
            public void run() {
                SourceParam sourceParam = new SourceParam();
                sourceParam.b(false);
                sourceParam.c(true);
                sourceParam.e(aw.iZ);
                sourceParam.b(2000);
                sourceParam.c(2000);
                sourceParam.c(str);
                com.huawei.openalliance.ad.ppskit.sourcefetch.d dVarA = new com.huawei.openalliance.ad.ppskit.sourcefetch.b(context, sourceParam).a();
                if (dVarA != null) {
                    String strA = dVarA.a();
                    if (TextUtils.isEmpty(strA)) {
                        return;
                    }
                    lw.a(c.f19871a, "download url is : %s , filePath is : %s", dp.a(str), dp.a(ipVarA.c(context, strA)));
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.web.d.a
    public void a() {
        WebView webView = this.f19875d;
        if (webView != null) {
            webView.destroy();
        }
        this.f19875d = null;
        this.f19876e = null;
        b();
    }

    public void a(String str, int i10) {
        if (de.a(str)) {
            return;
        }
        lw.a(f19871a, "preLoad: %s", dp.a(str));
        this.f19878g = str;
        this.f19875d.loadUrl(str);
        this.f19876e.a();
        this.f19876e.b();
        this.f19879h = i10;
    }
}
