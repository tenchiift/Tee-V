package com.applovin.impl.adview;

import android.content.Context;
import android.net.Uri;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.webkit.WebSettings;
import com.applovin.impl.h2;
import com.applovin.impl.l0;
import com.applovin.impl.p0;
import com.applovin.impl.p8;
import com.applovin.impl.q7;
import com.applovin.impl.r7;
import com.applovin.impl.sdk.ad.AppLovinAdImpl;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.impl.u7;
import com.applovin.impl.v4;
import com.applovin.impl.z4;
import com.applovin.impl.z7;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class b extends l0 {
    private static final Set j = Collections.newSetFromMap(new WeakHashMap());

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final Object f6168k = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final com.applovin.impl.sdk.p f6169c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6170d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private com.applovin.impl.sdk.ad.b f6171e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f6172f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f6173g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final List f6174h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final Object f6175i;

    public class a extends v4 {
        public a() {
        }

        @Override // com.applovin.impl.v4
        public Map a() {
            return CollectionUtils.hashMap("name", "AdWebView");
        }
    }

    public b(c cVar, com.applovin.impl.sdk.l lVar, Context context) {
        super(context);
        this.f6174h = new ArrayList();
        this.f6175i = new Object();
        if (lVar == null) {
            throw new IllegalArgumentException("No sdk specified.");
        }
        this.f6170d = lVar;
        this.f6169c = lVar.Q();
        Integer num = (Integer) lVar.a(z4.K6);
        if (num.intValue() > 0) {
            synchronized (f6168k) {
                Set set = j;
                set.add(this);
                q7.a("AdWebView", set.size(), num.intValue(), lVar.E());
            }
        }
        setBackgroundColor(0);
        WebSettings settings = getSettings();
        settings.setSupportMultipleWindows(false);
        settings.setJavaScriptEnabled(true);
        setWebViewClient(cVar != null ? cVar : new a());
        setWebChromeClient(new com.applovin.impl.t(cVar != null ? cVar.d() : null, lVar));
        setVerticalScrollBarEnabled(false);
        setHorizontalScrollBarEnabled(false);
        setScrollBarStyle(33554432);
        if (p0.g() && ((Boolean) lVar.a(z4.f9036f6)).booleanValue()) {
            setWebViewRenderProcessClient(new d(lVar).a());
        }
        setOnTouchListener(new v());
        setOnLongClickListener(new View.OnLongClickListener() { // from class: com.applovin.impl.adview.w
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return this.f6231a.a(view);
            }
        });
    }

    private String a(String str, String str2) {
        if (StringUtils.isValidString(str)) {
            return str.replace("{SOURCE}", str2);
        }
        return null;
    }

    private void a(String str, String str2, String str3, com.applovin.impl.sdk.l lVar, r7 r7Var) {
        String strA = a(str3, str);
        if (StringUtils.isValidString(strA)) {
            if (com.applovin.impl.sdk.p.a()) {
                a0.g.g("Rendering webview for VAST ad with resourceContents : ", strA, this.f6169c, "AdWebView");
            }
            loadDataWithBaseURL(str2, strA, "text/html", null, "");
            return;
        }
        String strA2 = a((String) lVar.a(z4.T4), str);
        if (!StringUtils.isValidString(strA2)) {
            if (com.applovin.impl.sdk.p.a()) {
                a0.g.g("Rendering webview for VAST ad with resourceURL : ", str, this.f6169c, "AdWebView");
            }
            loadUrl(str);
            return;
        }
        if (r7Var.x1() && r7Var.isOpenMeasurementEnabled()) {
            strA2 = lVar.g0().a(strA2, h2.a((AppLovinAdImpl) r7Var));
        }
        if (com.applovin.impl.sdk.p.a()) {
            a0.g.g("Rendering webview for VAST ad with resourceContents : ", strA2, this.f6169c, "AdWebView");
        }
        loadDataWithBaseURL(str2, strA2, "text/html", null, "");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean a(View view) {
        if (!com.applovin.impl.sdk.p.a()) {
            return true;
        }
        this.f6169c.a("AdWebView", "Received a LongClick event.");
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(View view, MotionEvent motionEvent) {
        if (view.hasFocus()) {
            return false;
        }
        view.requestFocus();
        return false;
    }

    private void b() {
        synchronized (this.f6175i) {
            try {
                Iterator it = this.f6174h.iterator();
                while (it.hasNext()) {
                    p8.a(this, (String) it.next(), "AdWebView", this.f6170d);
                }
                this.f6174h.clear();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(com.applovin.impl.sdk.ad.b bVar) {
        if (this.f6172f) {
            com.applovin.impl.sdk.p.h("AdWebView", "Ad can not be loaded in a destroyed webview");
            return;
        }
        this.f6171e = bVar;
        try {
            applySettings(bVar);
            if (q7.a(bVar.getSize())) {
                setVisibility(0);
            }
            bVar.a(SystemClock.elapsedRealtime());
            if (bVar instanceof com.applovin.impl.sdk.ad.a) {
                loadDataWithBaseURL(bVar.l(), ((com.applovin.impl.sdk.ad.a) bVar).h1(), "text/html", null, "");
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6169c.a("AdWebView", "AppLovinAd rendered");
                    return;
                }
                return;
            }
            if (bVar instanceof r7) {
                r7 r7Var = (r7) bVar;
                u7 u7VarG1 = r7Var.g1();
                if (u7VarG1 == null) {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f6169c.a("AdWebView", "No companion ad provided.");
                        return;
                    }
                    return;
                }
                z7 z7VarE = u7VarG1.e();
                Uri uriC = z7VarE.c();
                String string = uriC != null ? uriC.toString() : "";
                String strB = z7VarE.b();
                String strI1 = r7Var.i1();
                if (!StringUtils.isValidString(string) && !StringUtils.isValidString(strB)) {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f6169c.b("AdWebView", "Unable to load companion ad. No resources provided.");
                        return;
                    }
                    return;
                }
                if (z7VarE.d() == z7.a.STATIC) {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f6169c.a("AdWebView", "Rendering WebView for static VAST ad");
                    }
                    String strA = a((String) this.f6170d.a(z4.S4), string);
                    if (r7Var.x1() && r7Var.isOpenMeasurementEnabled() && r7Var.y1()) {
                        strA = this.f6170d.g0().a(strA, h2.a((AppLovinAdImpl) bVar));
                    }
                    loadDataWithBaseURL(bVar.l(), strA, "text/html", null, "");
                    return;
                }
                if (z7VarE.d() == z7.a.HTML) {
                    if (!StringUtils.isValidString(strB)) {
                        if (StringUtils.isValidString(string)) {
                            if (com.applovin.impl.sdk.p.a()) {
                                this.f6169c.a("AdWebView", "Preparing to load HTML VAST ad resourceUri");
                            }
                            a(string, bVar.l(), strI1, this.f6170d, r7Var);
                            return;
                        }
                        return;
                    }
                    String strA2 = a(strI1, strB);
                    String str = StringUtils.isValidString(strA2) ? strA2 : strB;
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f6169c.a("AdWebView", "Rendering WebView for HTML VAST ad with resourceContents: " + str);
                    }
                    loadDataWithBaseURL(bVar.l(), str, "text/html", null, "");
                    return;
                }
                String str2 = string;
                if (z7VarE.d() != z7.a.IFRAME) {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f6169c.b("AdWebView", "Failed to render VAST companion ad of invalid type");
                        return;
                    }
                    return;
                }
                if (StringUtils.isValidString(str2)) {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f6169c.a("AdWebView", "Preparing to load iFrame VAST ad resourceUri");
                    }
                    a(str2, bVar.l(), strI1, this.f6170d, r7Var);
                } else if (StringUtils.isValidString(strB)) {
                    String strA3 = a(strI1, strB);
                    String str3 = StringUtils.isValidString(strA3) ? strA3 : strB;
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f6169c.a("AdWebView", "Rendering WebView for iFrame VAST ad with resourceContents: " + str3);
                    }
                    loadDataWithBaseURL(bVar.l(), str3, "text/html", null, "");
                }
            }
        } catch (Throwable th2) {
            throw new RuntimeException("Unable to render AppLovin ad (" + (bVar != null ? String.valueOf(bVar.getAdIdNumber()) : "null") + ") - " + th2);
        }
    }

    public void a(String str) {
        if (!((Boolean) this.f6170d.a(z4.C6)).booleanValue()) {
            p8.a(this, str, "AdWebView", this.f6170d);
        } else {
            if (this.f6173g) {
                p8.a(this, str, "AdWebView", this.f6170d);
                return;
            }
            synchronized (this.f6174h) {
                this.f6174h.add(str);
            }
        }
    }

    @Override // android.webkit.WebView, android.view.View
    public void computeScroll() {
    }

    @Override // android.webkit.WebView
    public void destroy() {
        this.f6172f = true;
        this.f6173g = false;
        super.destroy();
    }

    public com.applovin.impl.sdk.ad.b getCurrentAd() {
        return this.f6171e;
    }

    @Override // android.webkit.WebView, android.view.View
    public void onScrollChanged(int i10, int i11, int i12, int i13) {
    }

    @Override // android.view.View
    public void scrollTo(int i10, int i11) {
    }

    public void setAdHtmlLoaded(boolean z10) {
        this.f6173g = z10;
        if (z10 && ((Boolean) this.f6170d.a(z4.C6)).booleanValue()) {
            b();
        }
    }
}
