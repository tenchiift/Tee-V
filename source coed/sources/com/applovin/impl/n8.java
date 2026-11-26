package com.applovin.impl;

import android.webkit.RenderProcessGoneDetail;
import android.webkit.WebView;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.sdk.AppLovinPostbackListener;
import com.applovin.sdk.AppLovinSdkUtils;
import j$.util.DesugarCollections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class n8 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f7685a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.applovin.impl.sdk.p f7686b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private WebView f7687c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f7688d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Set f7689e = DesugarCollections.synchronizedSet(new HashSet());

    public class a extends v4 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final boolean f7690a;

        public a(boolean z10) {
            this.f7690a = z10;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void b() {
            n8.this.f7687c.destroy();
            n8.this.f7687c = null;
        }

        @Override // com.applovin.impl.v4
        public Map a() {
            return CollectionUtils.hashMap("name", "WebTrackerManagerWebViewClient");
        }

        @Override // android.webkit.WebViewClient
        public void onPageFinished(WebView webView, String str) {
            if (this.f7690a) {
                com.applovin.impl.sdk.p unused = n8.this.f7686b;
                if (com.applovin.impl.sdk.p.a()) {
                    n8.this.f7686b.a("WebTrackerManager", "Successfully initialized web view for postbacks");
                }
                n8.this.f7688d = true;
            }
        }

        @Override // com.applovin.impl.v4, android.webkit.WebViewClient
        public boolean onRenderProcessGone(WebView webView, RenderProcessGoneDetail renderProcessGoneDetail) {
            if (webView == n8.this.f7687c) {
                AppLovinSdkUtils.runOnUiThread(new na(this, 0));
            } else {
                n8.this.b(webView);
            }
            return super.onRenderProcessGone(webView, renderProcessGoneDetail);
        }
    }

    public n8(com.applovin.impl.sdk.l lVar) {
        this.f7685a = lVar;
        this.f7686b = lVar.Q();
    }

    private WebView a(String str) {
        return a(str, false);
    }

    private WebView a(String str, boolean z10) {
        q7.b();
        WebView webViewB = q7.b(com.applovin.impl.sdk.l.p(), "web tracker");
        if (webViewB == null) {
            return null;
        }
        webViewB.getSettings().setJavaScriptEnabled(true);
        webViewB.setWebViewClient(new a(z10 && c()));
        webViewB.loadData("<html><head><link rel=\"icon\" href=\"data:,\">" + str + "</head><body></body></html>", "text/html", "UTF-8");
        return webViewB;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a() {
        WebView webViewA = a("<script>window.al_firePostback = function(url) {\n    setTimeout(function() {\n        var img = new Image();\n        img.src = url;\n    }, 100);\n}\n</script>", true);
        this.f7687c = webViewA;
        if (webViewA == null && com.applovin.impl.sdk.p.a()) {
            this.f7686b.b("WebTrackerManager", "Failed to preload postback web view");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public void b(WebView webView) {
        if (webView == null || !this.f7689e.remove(webView)) {
            return;
        }
        AppLovinSdkUtils.runOnUiThread(new androidx.appcompat.widget.x0(webView, 2));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(AppLovinPostbackListener appLovinPostbackListener, String str, boolean z10, String str2, String str3) {
        if (z10) {
            appLovinPostbackListener.onPostbackSuccess(str);
            return;
        }
        appLovinPostbackListener.onPostbackFailure(str, -1);
        Map map = CollectionUtils.map("top_main_method", "firePostback");
        map.put("source", "evaluateJavascriptFailed");
        map.put("url", str);
        CollectionUtils.putStringIfValid("error_message", str3, map);
        this.f7685a.E().d(f2.f6593k1, map);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(com.applovin.impl.sdk.network.e eVar, AppLovinPostbackListener appLovinPostbackListener) {
        String strAppendQueryParameters = StringUtils.appendQueryParameters(eVar.f(), eVar.i(), ((Boolean) this.f7685a.a(z4.f9104n3)).booleanValue());
        if (this.f7687c == null) {
            WebView webViewA = a("<script>window.al_firePostback = function(url) {\n    setTimeout(function() {\n        var img = new Image();\n        img.src = url;\n    }, 100);\n}\n</script>", true);
            this.f7687c = webViewA;
            if (webViewA == null) {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7686b.b("WebTrackerManager", "Failed to fire postback since web view could not be created");
                }
                appLovinPostbackListener.onPostbackFailure(strAppendQueryParameters, -1);
                return;
            }
        }
        if (!c() || this.f7688d) {
            String strB = a0.a.b("al_firePostback('", strAppendQueryParameters, "')");
            if (((Boolean) this.f7685a.a(z4.U2)).booleanValue()) {
                p8.a(this.f7687c, strB, this.f7685a).a(this.f7685a.s0().a("evaluateJavascriptPromise"), (u4.b) new com.applovin.impl.mediation.p(this, appLovinPostbackListener, strAppendQueryParameters));
                return;
            } else {
                p8.a(this.f7687c, strB);
                appLovinPostbackListener.onPostbackSuccess(strAppendQueryParameters);
                return;
            }
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f7686b.b("WebTrackerManager", "Failed to fire postback since web view was not initialized in time");
        }
        HashMap<String, String> mapHashMap = CollectionUtils.hashMap("top_main_method", "firePostback");
        mapHashMap.put("source", "webViewNotInitialized");
        mapHashMap.put("url", strAppendQueryParameters);
        this.f7685a.E().d(f2.f6593k1, mapHashMap);
        appLovinPostbackListener.onPostbackFailure(strAppendQueryParameters, -1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(String str) {
        WebView webViewA = a(str);
        if (webViewA != null) {
            this.f7689e.add(webViewA);
            AppLovinSdkUtils.runOnUiThreadDelayed(new ma(0, this, webViewA), ((Integer) this.f7685a.a(z4.O2)).intValue());
        } else if (com.applovin.impl.sdk.p.a()) {
            this.f7686b.b("WebTrackerManager", "Failed to fire tracker since web view could not be created");
        }
    }

    private boolean c() {
        return ((Boolean) this.f7685a.a(z4.T2)).booleanValue();
    }

    public void a(com.applovin.impl.sdk.network.e eVar, AppLovinPostbackListener appLovinPostbackListener) {
        AppLovinSdkUtils.runOnUiThread(new com.applovin.impl.mediation.ads.j(this, eVar, appLovinPostbackListener, 1));
    }

    public void b() {
        AppLovinSdkUtils.runOnUiThread(new ec(this, 3));
    }

    public void b(String str) {
        if (!AppLovinSdkUtils.isValidString(str)) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7686b.b("WebTrackerManager", "Failed to fire tracker due to empty script string");
            }
        } else if (str.startsWith("<script")) {
            AppLovinSdkUtils.runOnUiThread(new aa(1, this, str));
        } else if (com.applovin.impl.sdk.p.a()) {
            this.f7686b.b("WebTrackerManager", "Failed to fire tracker due to improperly formatted script tag");
        }
    }
}
