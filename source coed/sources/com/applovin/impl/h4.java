package com.applovin.impl;

import android.view.View;
import android.webkit.WebView;
import com.applovin.impl.sdk.AppLovinAdBase;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.sdk.AppLovinSdkUtils;
import com.iab.omid.library.applovin.adsession.AdEvents;
import com.iab.omid.library.applovin.adsession.AdSession;
import com.iab.omid.library.applovin.adsession.AdSessionConfiguration;
import com.iab.omid.library.applovin.adsession.AdSessionContext;
import com.iab.omid.library.applovin.adsession.ErrorType;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class h4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected final AppLovinAdBase f6797a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected final com.applovin.impl.sdk.l f6798b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected final com.applovin.impl.sdk.p f6799c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected final String f6800d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected boolean f6801e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected AdSession f6802f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected AdEvents f6803g;

    public h4(AppLovinAdBase appLovinAdBase) {
        this.f6797a = appLovinAdBase;
        this.f6798b = appLovinAdBase.getSdk();
        this.f6799c = appLovinAdBase.getSdk().Q();
        String string = "AdEventTracker:" + appLovinAdBase.getAdIdNumber();
        if (StringUtils.isValidString(appLovinAdBase.getDspName())) {
            StringBuilder sbF = androidx.appcompat.app.t.f(string, ":");
            sbF.append(appLovinAdBase.getDspName());
            string = sbF.toString();
        }
        this.f6800d = string;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(View view, List list) {
        this.f6802f.registerAdView(view);
        this.f6802f.removeAllFriendlyObstructions();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            j4 j4Var = (j4) it.next();
            if (j4Var.c() != null) {
                try {
                    this.f6802f.addFriendlyObstruction(j4Var.c(), j4Var.b(), j4Var.a());
                } catch (Throwable th2) {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f6799c.a(this.f6800d, "Failed to add friendly obstruction (" + j4Var + ")", th2);
                    }
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(String str) {
        this.f6802f.error(ErrorType.VIDEO, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(String str, Runnable runnable) {
        try {
            if (this.f6801e) {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6799c.a(this.f6800d, "Running operation: " + str);
                }
                runnable.run();
            }
        } catch (Throwable th2) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6799c.a(this.f6800d, "Failed to run operation: " + str, th2);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b() {
        this.f6801e = false;
        this.f6802f.finish();
        this.f6802f = null;
        this.f6803g = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(WebView webView) {
        AdSessionContext adSessionContextA;
        if (!this.f6797a.isOpenMeasurementEnabled()) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6799c.d(this.f6800d, "Skip starting session - Open Measurement disabled");
                return;
            }
            return;
        }
        if (this.f6802f != null) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6799c.k(this.f6800d, "Attempting to start session again for ad: " + this.f6797a);
                return;
            }
            return;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f6799c.a(this.f6800d, "Starting session");
        }
        AdSessionConfiguration adSessionConfigurationA = a();
        if (adSessionConfigurationA == null || (adSessionContextA = a(webView)) == null) {
            return;
        }
        try {
            AdSession adSessionCreateAdSession = AdSession.createAdSession(adSessionConfigurationA, adSessionContextA);
            this.f6802f = adSessionCreateAdSession;
            try {
                this.f6803g = AdEvents.createAdEvents(adSessionCreateAdSession);
                a(this.f6802f);
                this.f6802f.start();
                this.f6801e = true;
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6799c.a(this.f6800d, "Session started");
                }
            } catch (Throwable th2) {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6799c.a(this.f6800d, "Failed to create ad events", th2);
                }
            }
        } catch (Throwable th3) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6799c.a(this.f6800d, "Failed to create session", th3);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c() {
        this.f6803g.impressionOccurred();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d() {
        AdEvents adEvents = this.f6803g;
    }

    public abstract AdSessionConfiguration a();

    public abstract AdSessionContext a(WebView webView);

    public void a(View view) {
        b(view, Collections.EMPTY_LIST);
    }

    public void a(AdSession adSession) {
    }

    public void b(View view, List list) {
        b("update main view: " + view, new t9(this, view, list, 0));
    }

    public void b(String str) {
        b("track error", new r9(0, this, str));
    }

    public void b(String str, Runnable runnable) {
        AppLovinSdkUtils.runOnUiThread(new s9(this, str, runnable, 0));
    }

    public void c(WebView webView) {
        AppLovinSdkUtils.runOnUiThread(new c5.z(2, this, webView));
    }

    public void e() {
        c(null);
    }

    public void f() {
        b("stop session", new androidx.core.view.insets.b(this, 4));
    }

    public void g() {
        b("track impression event", new na(this, 3));
    }

    public void h() {
        b("track loaded", new com.applovin.impl.adview.r(this, 3));
    }
}
