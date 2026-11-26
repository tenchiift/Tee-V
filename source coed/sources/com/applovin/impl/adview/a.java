package com.applovin.impl.adview;

import ah.p5;
import android.app.Activity;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.Uri;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebView;
import android.widget.RelativeLayout;
import androidx.appcompat.widget.y0;
import com.TryRoom;
import com.applovin.adview.AppLovinAdView;
import com.applovin.adview.AppLovinAdViewDisplayErrorCode;
import com.applovin.adview.AppLovinAdViewEventListener;
import com.applovin.adview.AppLovinFullscreenActivity;
import com.applovin.communicator.AppLovinCommunicator;
import com.applovin.communicator.AppLovinCommunicatorMessage;
import com.applovin.communicator.AppLovinCommunicatorSubscriber;
import com.applovin.impl.b5;
import com.applovin.impl.e2;
import com.applovin.impl.f2;
import com.applovin.impl.f6;
import com.applovin.impl.g8;
import com.applovin.impl.h2;
import com.applovin.impl.h4;
import com.applovin.impl.j4;
import com.applovin.impl.n2;
import com.applovin.impl.o1;
import com.applovin.impl.p8;
import com.applovin.impl.q7;
import com.applovin.impl.sdk.AppLovinAdServiceImpl;
import com.applovin.impl.sdk.AppLovinBroadcastManager;
import com.applovin.impl.sdk.SessionTracker;
import com.applovin.impl.sdk.ad.AppLovinAdImpl;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.impl.u6;
import com.applovin.impl.v2;
import com.applovin.impl.v4;
import com.applovin.impl.x2;
import com.applovin.impl.z4;
import com.applovin.sdk.AppLovinAd;
import com.applovin.sdk.AppLovinAdClickListener;
import com.applovin.sdk.AppLovinAdDisplayListener;
import com.applovin.sdk.AppLovinAdLoadListener;
import com.applovin.sdk.AppLovinAdSize;
import com.applovin.sdk.AppLovinSdk;
import com.applovin.sdk.AppLovinSdkUtils;
import com.iab.omid.library.applovin.adsession.FriendlyObstructionPurpose;
import j$.util.DesugarCollections;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicReference;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class a implements AppLovinCommunicatorSubscriber, AppLovinBroadcastManager.Receiver {
    private volatile AppLovinAdLoadListener A;
    private volatile AppLovinAdDisplayListener B;
    private volatile AppLovinAdViewEventListener C;
    private volatile AppLovinAdClickListener D;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Context f6117a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ViewGroup f6118b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private com.applovin.impl.sdk.l f6119c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private AppLovinAdServiceImpl f6120d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private com.applovin.impl.sdk.p f6121e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private AppLovinCommunicator f6122f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private b f6123g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private AppLovinAdSize f6125i;
    private String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private s.i f6126k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private com.applovin.impl.adview.c f6127l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private e f6128m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private com.applovin.impl.adview.b f6129n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private WebView f6130o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private k f6131p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private Runnable f6132q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private Runnable f6133r;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Map f6124h = DesugarCollections.synchronizedMap(new HashMap());

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private volatile com.applovin.impl.sdk.ad.b f6134s = null;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private volatile AppLovinAd f6135t = null;
    private f u = null;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private f f6136v = null;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private final AtomicReference f6137w = new AtomicReference();

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private final AtomicBoolean f6138x = new AtomicBoolean();

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private volatile boolean f6139y = false;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private volatile boolean f6140z = false;

    /* JADX INFO: renamed from: com.applovin.impl.adview.a$a, reason: collision with other inner class name */
    public class C0060a extends v4 {
        public C0060a() {
        }

        @Override // com.applovin.impl.v4
        public Map a() {
            return CollectionUtils.hashMap("name", "AdViewController:GAWebView");
        }
    }

    public interface b {
        void a(a aVar);
    }

    public class c implements Runnable {
        private c() {
        }

        public /* synthetic */ c(a aVar, C0060a c0060a) {
            this();
        }

        @Override // java.lang.Runnable
        public void run() {
            if (a.this.f6129n != null) {
                a.this.f6129n.setVisibility(8);
            }
        }
    }

    public class d implements Runnable {

        /* JADX INFO: renamed from: com.applovin.impl.adview.a$d$a, reason: collision with other inner class name */
        public class C0061a implements k.a {
            public C0061a() {
            }

            @Override // com.applovin.impl.adview.k.a
            public void a() {
                a.this.f6129n.addView(a.this.f6131p, new ViewGroup.LayoutParams(-1, -1));
            }

            @Override // com.applovin.impl.adview.k.a
            public void b() {
                com.applovin.impl.sdk.p unused = a.this.f6121e;
                if (com.applovin.impl.sdk.p.a()) {
                    a.this.f6121e.b("AppLovinAdView", "Watermark failed to render.");
                }
            }
        }

        private d() {
        }

        public /* synthetic */ d(a aVar, C0060a c0060a) {
            this();
        }

        @Override // java.lang.Runnable
        public void run() {
            if (a.this.f6134s != null) {
                if (a.this.f6129n == null) {
                    com.applovin.impl.sdk.p.h("AppLovinAdView", "Unable to render advertisement for ad #" + a.this.f6134s.getAdIdNumber() + ". Please make sure you are not calling AppLovinAdView.destroy() prematurely.");
                    v2.a(a.this.C, a.this.f6134s, (AppLovinAdView) null, AppLovinAdViewDisplayErrorCode.WEBVIEW_NOT_FOUND);
                    HashMap<String, String> mapHashMap = CollectionUtils.hashMap("source", "renderTask");
                    CollectionUtils.putStringIfValid("error_message", "Ad view failed to render due to null adView", mapHashMap);
                    a.this.f6119c.g().a(f2.G, a.this.f6134s, mapHashMap);
                    return;
                }
                a.this.u();
                com.applovin.impl.sdk.p unused = a.this.f6121e;
                if (com.applovin.impl.sdk.p.a()) {
                    a.this.f6121e.a("AppLovinAdView", "Rendering advertisement ad for #" + a.this.f6134s.getAdIdNumber() + "...");
                }
                a.b(a.this.f6129n, a.this.f6134s.getSize());
                if (a.this.f6131p != null) {
                    g8.c(a.this.f6131p);
                    a.this.f6131p = null;
                }
                e2 e2Var = new e2(a.this.f6124h, a.this.f6119c);
                if (e2Var.c()) {
                    a.this.f6131p = new k(e2Var, a.this.f6117a);
                    a.this.f6131p.a(new C0061a());
                }
                com.applovin.impl.adview.b unused2 = a.this.f6129n;
                a.this.f6129n.a(a.this.f6134s);
                if (a.this.f6134s.getSize() == AppLovinAdSize.INTERSTITIAL || a.this.f6140z) {
                    return;
                }
                com.applovin.impl.sdk.ad.b unused3 = a.this.f6134s;
            }
        }
    }

    public static class e implements AppLovinAdLoadListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final a f6145a;

        public e(a aVar, com.applovin.impl.sdk.l lVar) {
            if (aVar == null) {
                throw new IllegalArgumentException("No view specified");
            }
            if (lVar == null) {
                throw new IllegalArgumentException("No sdk specified");
            }
            this.f6145a = aVar;
        }

        private a a() {
            return this.f6145a;
        }

        @Override // com.applovin.sdk.AppLovinAdLoadListener
        public void adReceived(AppLovinAd appLovinAd) {
            a aVarA = a();
            if (aVarA != null) {
                aVarA.b(appLovinAd);
            } else {
                com.applovin.impl.sdk.p.h("AppLovinAdView", "Ad view has been garbage collected by the time an ad was received");
            }
        }

        @Override // com.applovin.sdk.AppLovinAdLoadListener
        public void failedToReceiveAd(int i10) {
            a aVarA = a();
            if (aVarA != null) {
                aVarA.b(i10);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(int i10) {
        try {
            if (this.A != null) {
                this.A.failedToReceiveAd(i10);
            }
        } catch (Throwable th2) {
            com.applovin.impl.sdk.p.c("AppLovinAdView", "Exception while running app load callback", th2);
            com.applovin.impl.sdk.l lVar = this.f6119c;
            if (lVar != null) {
                lVar.E().a("AppLovinAdView", "notifyAdLoadFailedCallback", th2);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(DialogInterface dialogInterface) {
        a();
    }

    private void a(AppLovinAdView appLovinAdView, com.applovin.impl.sdk.l lVar, AppLovinAdSize appLovinAdSize, String str, Context context) {
        if (appLovinAdView == null) {
            throw new IllegalArgumentException("No parent view specified");
        }
        if (lVar == null) {
            throw new IllegalArgumentException("No sdk specified");
        }
        if (appLovinAdSize == null) {
            throw new IllegalArgumentException("No ad size specified");
        }
        this.f6119c = lVar;
        this.f6120d = lVar.l();
        this.f6121e = lVar.Q();
        this.f6122f = AppLovinCommunicator.getInstance(context);
        this.f6125i = appLovinAdSize;
        this.j = str;
        if (!(context instanceof AppLovinFullscreenActivity)) {
            context = context.getApplicationContext();
        }
        this.f6117a = context;
        this.f6118b = appLovinAdView;
        this.f6127l = new com.applovin.impl.adview.c(this, lVar);
        C0060a c0060a = null;
        this.f6133r = new c(this, c0060a);
        this.f6132q = new d(this, c0060a);
        this.f6128m = new e(this, lVar);
        a(appLovinAdSize);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(AppLovinAd appLovinAd) {
        if (this.f6138x.compareAndSet(true, false)) {
            a(this.f6125i);
        }
        try {
            if (this.A != null) {
                this.A.adReceived(appLovinAd);
            }
        } catch (Throwable th2) {
            com.applovin.impl.sdk.p.h("AppLovinAdView", "Exception while running ad load callback: " + th2.getMessage());
            com.applovin.impl.sdk.l lVar = this.f6119c;
            if (lVar != null) {
                lVar.E().a("AppLovinAdView", "notifyAdLoadedCallback", th2);
            }
        }
    }

    private void a(Runnable runnable) {
        AppLovinSdkUtils.runOnUiThread(runnable);
    }

    private void a(String str) {
        if (this.f6134s == null || this.f6129n == null || !q7.a(this.f6134s.getSize()) || !StringUtils.isValidString(str)) {
            return;
        }
        this.f6129n.a(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(String str, String str2) {
        String strD = StringUtils.isValidString(str) ? androidx.mediarouter.media.x.d("gtag('event', '", str2, "', ", str, ");") : a0.a.b("gtag('event', '", str2, "')");
        if (((Boolean) this.f6119c.a(z4.U2)).booleanValue()) {
            p8.a(this.f6130o, strD, this.f6119c);
        } else {
            p8.a(this.f6130o, strD);
        }
    }

    private void a(String str, Map map) {
        a(p8.a(str, map));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(final int i10) {
        if (!this.f6140z) {
            a(this.f6133r);
        }
        a(new Runnable() { // from class: com.applovin.impl.adview.s
            @Override // java.lang.Runnable
            public final void run() {
                this.f6224a.a(i10);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(MotionEvent motionEvent) {
        if (this.u == null && (this.f6134s instanceof com.applovin.impl.sdk.ad.a) && this.f6129n != null) {
            com.applovin.impl.sdk.ad.a aVar = (com.applovin.impl.sdk.ad.a) this.f6134s;
            Context context = this.f6117a;
            Activity activityB = context instanceof Activity ? (Activity) context : g8.b(this.f6129n, this.f6119c);
            if (activityB == null || activityB.isFinishing()) {
                com.applovin.impl.sdk.p.h("AppLovinAdView", "Unable to expand ad. No Activity found.");
                if (aVar.f1() != null) {
                    AppLovinAdServiceImpl appLovinAdServiceImpl = this.f6120d;
                    i();
                }
                this.f6129n.a("javascript:al_onFailedExpand();");
                return;
            }
            ViewGroup viewGroup = this.f6118b;
            if (viewGroup != null) {
                viewGroup.removeView(this.f6129n);
            }
            f fVar = new f(aVar, this.f6129n, activityB, this.f6119c);
            this.u = fVar;
            fVar.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.applovin.impl.adview.t
                @Override // android.content.DialogInterface.OnDismissListener
                public final void onDismiss(DialogInterface dialogInterface) {
                    this.f6226a.a(dialogInterface);
                }
            });
            this.u.show();
            v2.c(this.C, this.f6134s, (AppLovinAdView) this.f6118b);
            if (this.f6134s.isOpenMeasurementEnabled()) {
                this.f6134s.getAdEventTracker().a((View) this.u.c());
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(View view, AppLovinAdSize appLovinAdSize) {
        int iApplyDimension;
        if (view == null) {
            return;
        }
        DisplayMetrics displayMetrics = view.getResources().getDisplayMetrics();
        AppLovinAdSize appLovinAdSize2 = AppLovinAdSize.INTERSTITIAL;
        int iApplyDimension2 = -1;
        if (appLovinAdSize == appLovinAdSize2 || appLovinAdSize == AppLovinAdSize.BANNER) {
            iApplyDimension = -1;
        } else {
            iApplyDimension = appLovinAdSize.getWidth() == -1 ? displayMetrics.widthPixels : (int) TypedValue.applyDimension(1, appLovinAdSize.getWidth(), displayMetrics);
        }
        if (appLovinAdSize != appLovinAdSize2 && appLovinAdSize != AppLovinAdSize.BANNER) {
            iApplyDimension2 = appLovinAdSize.getHeight() == -1 ? displayMetrics.heightPixels : (int) TypedValue.applyDimension(1, appLovinAdSize.getHeight(), displayMetrics);
        }
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams == null) {
            layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        }
        layoutParams.width = iApplyDimension;
        layoutParams.height = iApplyDimension2;
        if (layoutParams instanceof RelativeLayout.LayoutParams) {
            ((RelativeLayout.LayoutParams) layoutParams).addRule(13);
        }
        view.setLayoutParams(layoutParams);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(WebView webView) {
        this.f6134s.getAdEventTracker().c(webView);
        k kVar = this.f6131p;
        if (kVar == null || !kVar.a()) {
            this.f6134s.getAdEventTracker().a((View) webView);
        } else {
            h4 adEventTracker = this.f6134s.getAdEventTracker();
            k kVar2 = this.f6131p;
            adEventTracker.b(webView, Collections.singletonList(new j4(kVar2, FriendlyObstructionPurpose.NOT_VISIBLE, kVar2.getIdentifier())));
        }
        this.f6134s.getAdEventTracker().h();
        this.f6134s.getAdEventTracker().g();
    }

    private void b(String str) {
        if (((Boolean) this.f6119c.a(z4.I1)).booleanValue()) {
            a(str);
        }
    }

    private void b(String str, Map map) {
        a(p8.b(str, map));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(boolean z10) {
        if (this.f6129n != null && this.u != null) {
            a();
        }
        d(z10);
    }

    private void c() {
        a(new r(this, 0));
    }

    private void c(String str, Map map) {
        a(p8.c(str, map));
    }

    private void d() {
        a(new p5(this, 2));
    }

    private void d(String str, Map map) {
        a(p8.d(str, map));
    }

    private void d(boolean z10) {
        if (this.f6121e != null && com.applovin.impl.sdk.p.a() && com.applovin.impl.sdk.p.a()) {
            this.f6121e.a("AppLovinAdView", "Destroying...");
        }
        p8.b(this.f6129n, z10);
        this.f6129n = null;
        p8.b(this.f6130o, z10);
        this.f6130o = null;
        this.f6126k = null;
        this.A = null;
        this.B = null;
        this.D = null;
        this.C = null;
        AppLovinBroadcastManager.unregisterReceiver(this);
        this.f6140z = true;
    }

    private void m() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f6121e.a("AppLovinAdView", "handleApplicationPaused()");
        }
        b("javascript:al_onAppPaused();");
    }

    private void n() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f6121e.a("AppLovinAdView", "handleApplicationResumed()");
        }
        b("javascript:al_onAppResumed();");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void o() {
        this.f6129n.loadDataWithBaseURL("/", "<html></html>", "text/html", null, "");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void p() {
        com.applovin.impl.adview.b bVar;
        d();
        if (this.f6118b == null || (bVar = this.f6129n) == null || bVar.getParent() != null) {
            return;
        }
        this.f6118b.addView(this.f6129n);
        b(this.f6129n, this.f6134s.getSize());
        if (this.f6134s.isOpenMeasurementEnabled()) {
            this.f6134s.getAdEventTracker().a((View) this.f6129n);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void q() {
        if (this.u != null) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6121e.a("AppLovinAdView", "Detaching expanded ad: " + this.u.b());
            }
            this.f6136v = this.u;
            this.u = null;
            a(this.f6125i);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void r() {
        com.applovin.impl.sdk.ad.a aVarB;
        f fVar = this.f6136v;
        if (fVar == null && this.u == null) {
            return;
        }
        if (fVar != null) {
            aVarB = fVar.b();
            this.f6136v.dismiss();
            this.f6136v = null;
        } else {
            aVarB = this.u.b();
            this.u.dismiss();
            this.u = null;
        }
        v2.a(this.C, aVarB, (AppLovinAdView) this.f6118b);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void s() {
        f().loadUrl("chrome://crash");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void u() {
        com.applovin.impl.sdk.ad.b bVar = this.f6134s;
        x2 x2Var = new x2();
        x2Var.a().a(bVar).a(i());
        if (!q7.a(bVar.getSize())) {
            x2Var.a().a("Fullscreen Ad Properties").b(bVar);
        }
        x2Var.a(this.f6119c);
        x2Var.a();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6121e.a("AppLovinAdView", x2Var.toString());
        }
    }

    private void w() {
        if (this.f6134s.P0()) {
            int iC = this.f6119c.q().c();
            if (com.applovin.impl.sdk.j.a(iC)) {
                this.f6129n.a("javascript:al_muteSwitchOn();");
            } else if (iC == 2) {
                this.f6129n.a("javascript:al_muteSwitchOff();");
            }
        }
    }

    private void x() {
        if (q7.a(this.f6125i)) {
            if (((Boolean) this.f6119c.a(z4.I1)).booleanValue()) {
                AppLovinBroadcastManager.registerReceiver(this, new IntentFilter(SessionTracker.ACTION_APPLICATION_PAUSED));
                AppLovinBroadcastManager.registerReceiver(this, new IntentFilter(SessionTracker.ACTION_APPLICATION_RESUMED));
            }
            if (((Boolean) this.f6119c.a(z4.J1)).booleanValue()) {
                AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.custom_tabs_shown"));
                AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.custom_tabs_hidden"));
                AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.custom_tabs_failure"));
            }
            AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.custom_intent_launch_success"));
            AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.custom_intent_launch_failure"));
            if (((Boolean) this.f6119c.a(z4.K1)).booleanValue()) {
                AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.external_redirect_success"));
                AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.external_redirect_failure"));
            }
            if (((Boolean) this.f6119c.a(z4.L1)).booleanValue()) {
                AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.preload_success"));
                AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.preload_failure"));
            }
        }
    }

    public void A() {
        x();
        if (this.f6134s != null) {
            com.applovin.impl.g.a(this.f6129n, this.f6119c);
        }
        b("javascript:al_onAttachedToWindow();");
    }

    public void B() {
        if (this.f6139y) {
            if (this.f6134s == null || !this.f6134s.Z0()) {
                v2.b(this.B, this.f6134s);
            }
            if (this.f6134s != null && this.f6134s.isOpenMeasurementEnabled() && q7.a(this.f6134s.getSize())) {
                this.f6134s.getAdEventTracker().f();
            }
            if (this.f6129n != null && this.u != null) {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6121e.a("AppLovinAdView", "onDetachedFromWindowCalled with expanded ad present");
                }
                c();
            } else if (com.applovin.impl.sdk.p.a()) {
                this.f6121e.a("AppLovinAdView", "onDetachedFromWindowCalled without an expanded ad present");
            }
            b("javascript:al_onDetachedFromWindow();");
        }
    }

    public void C() {
        if (!this.f6139y || this.f6140z) {
            return;
        }
        this.f6140z = true;
    }

    public void D() {
        if (this.f6139y) {
            AppLovinAd appLovinAd = (AppLovinAd) this.f6137w.getAndSet(null);
            if (appLovinAd != null) {
                c(appLovinAd);
            }
            this.f6140z = false;
        }
    }

    public void a() {
        a(new p(this, 0));
    }

    public void a(Uri uri) {
        Context context = this.f6117a;
        Activity activityB = context instanceof Activity ? (Activity) context : g8.b(this.f6129n, this.f6119c);
        if (activityB instanceof AppLovinFullscreenActivity) {
            AppLovinFullscreenActivity appLovinFullscreenActivity = (AppLovinFullscreenActivity) activityB;
            boolean booleanQueryParameter = uri.getBooleanQueryParameter("hide_status_bar", appLovinFullscreenActivity.isHidingStatusBar());
            boolean booleanQueryParameter2 = uri.getBooleanQueryParameter("hide_navigation_bar", appLovinFullscreenActivity.isHidingNavigationBar());
            appLovinFullscreenActivity.configureSystemUiBars(booleanQueryParameter, booleanQueryParameter2, uri.getBooleanQueryParameter("hide_no_bar", (booleanQueryParameter || booleanQueryParameter2) ? false : true), uri.getBooleanQueryParameter("allow_ad_rendering_within_display_cutout", appLovinFullscreenActivity.isAllowingAdRenderingWithinDisplayCutout()));
        }
    }

    public void a(MotionEvent motionEvent) {
        a(new q(0, this, motionEvent));
    }

    public void a(WebView webView, String str) {
        if (this.f6134s == null) {
            return;
        }
        a(new n(webView, 0));
        if (((Boolean) this.f6119c.a(z4.C6)).booleanValue()) {
            String strL = this.f6134s.l();
            if (str == null || strL == null || !str.startsWith(strL)) {
                return;
            }
        }
        try {
            if (this.f6134s != this.f6135t) {
                this.f6135t = this.f6134s;
                w();
                com.applovin.impl.adview.b bVar = this.f6129n;
                if (this.B != null) {
                    this.f6119c.z().d(this.f6134s);
                    if (this.f6134s.t0()) {
                        this.f6119c.g().a(f2.F, this.f6134s, CollectionUtils.hashMap("details", h2.b(this.f6134s)));
                    } else {
                        this.f6119c.g().a(f2.E, this.f6134s, CollectionUtils.hashMap("duration_ms", String.valueOf(SystemClock.elapsedRealtime() - this.f6134s.A())));
                        v2.a(this.B, this.f6134s);
                    }
                    if (this.f6134s.Q0()) {
                        String str2 = (String) this.f6119c.r0().a(b5.T, "");
                        JSONObject jSONObject = new JSONObject();
                        JsonUtils.putString(jSONObject, "template_browser_package_name", str2);
                        this.f6129n.a("javascript:al_onAdViewRendered(" + jSONObject + ");");
                    } else {
                        this.f6129n.a("javascript:al_onAdViewRendered();");
                    }
                    if (this.f6134s.t0()) {
                        this.f6129n.a("javascript:al_onAdRestored( '" + this.f6134s.a0() + "' );");
                    }
                }
                if ((this.f6134s instanceof com.applovin.impl.sdk.ad.a) && this.f6134s.isOpenMeasurementEnabled()) {
                    this.f6119c.s0().a(new u6(this.f6119c, "StartOMSDK", new c5.z(1, this, webView)), f6.b.OTHER, 500L);
                }
            }
        } catch (Throwable th2) {
            com.applovin.impl.sdk.p.c("AppLovinAdView", "Exception while notifying ad display listener", th2);
            com.applovin.impl.sdk.l lVar = this.f6119c;
            if (lVar != null) {
                lVar.E().a("AppLovinAdView", "onAdHtmlLoaded", th2);
            }
        }
    }

    public void a(AppLovinAdView appLovinAdView, Context context, AppLovinAdSize appLovinAdSize, String str, AppLovinSdk appLovinSdk, AttributeSet attributeSet) {
        if (appLovinAdView == null) {
            throw new IllegalArgumentException("No parent view specified");
        }
        if (context == null) {
            com.applovin.impl.sdk.p.h("AppLovinAdView", "Unable to build AppLovinAdView: no context provided. Please use a different constructor for this view.");
            return;
        }
        if (appLovinAdSize == null && (appLovinAdSize = com.applovin.impl.s.a(attributeSet)) == null) {
            appLovinAdSize = AppLovinAdSize.BANNER;
        }
        AppLovinAdSize appLovinAdSize2 = appLovinAdSize;
        if (appLovinSdk == null) {
            appLovinSdk = AppLovinSdk.getInstance(context);
        }
        if (appLovinSdk != null) {
            a(appLovinAdView, appLovinSdk.a(), appLovinAdSize2, str, context);
            if (com.applovin.impl.s.b(attributeSet)) {
                t();
            }
        }
    }

    public void a(AppLovinAdViewEventListener appLovinAdViewEventListener) {
        this.C = appLovinAdViewEventListener;
    }

    public void a(b bVar) {
        this.f6123g = bVar;
    }

    public void a(com.applovin.impl.sdk.ad.b bVar, AppLovinAdView appLovinAdView, Uri uri, MotionEvent motionEvent) {
        a aVar;
        com.applovin.impl.sdk.ad.b bVar2;
        if (appLovinAdView != null) {
            AppLovinAdServiceImpl appLovinAdServiceImpl = this.f6120d;
            aVar = this;
            bVar2 = bVar;
        } else {
            aVar = this;
            bVar2 = bVar;
            if (com.applovin.impl.sdk.p.a()) {
                aVar.f6121e.b("AppLovinAdView", "Unable to process ad click - AppLovinAdView destroyed prematurely");
            }
        }
        v2.a(aVar.D, bVar2);
    }

    public void a(AppLovinAd appLovinAd, String str) {
        if (appLovinAd == null) {
            throw new IllegalArgumentException("No ad specified");
        }
        q7.b(appLovinAd, this.f6119c);
        if (!this.f6139y) {
            com.applovin.impl.sdk.p.i("AppLovinAdView", "Unable to render ad: AppLovinAdView is not initialized.");
            return;
        }
        if (appLovinAd.getSize() != AppLovinAdSize.INTERSTITIAL) {
            Map mapA = h2.a((AppLovinAdImpl) appLovinAd);
            CollectionUtils.putStringIfValid("source", "renderAd", mapA);
            this.f6119c.g().d(f2.D, mapA);
        }
        com.applovin.impl.sdk.ad.b bVar = (com.applovin.impl.sdk.ad.b) q7.a(appLovinAd, this.f6119c);
        if (bVar == null) {
            com.applovin.impl.sdk.p.h("AppLovinAdView", "Unable to retrieve the loaded ad: " + appLovinAd);
            v2.a(this.B, "Unable to retrieve the loaded ad");
            Map mapA2 = h2.a((AppLovinAdImpl) appLovinAd);
            CollectionUtils.putStringIfValid("source", "noAdToRender", mapA2);
            CollectionUtils.putStringIfValid("error_message", "Unable to retrieve the loaded ad", mapA2);
            this.f6119c.g().d(f2.G, mapA2);
            return;
        }
        if (bVar == this.f6134s) {
            com.applovin.impl.sdk.p.h("AppLovinAdView", "Attempting to show ad again: " + bVar);
            if (((Boolean) this.f6119c.a(z4.M1)).booleanValue()) {
                if (this.B instanceof n2) {
                    v2.a(this.B, "Attempting to show ad again");
                } else {
                    if (q7.c(this.f6119c)) {
                        throw new IllegalStateException("Attempting to show ad again");
                    }
                    this.f6119c.g().a(f2.f6567b1, bVar, CollectionUtils.hashMap("source", "attemptingAdReRender"));
                }
            }
            HashMap<String, String> mapHashMap = CollectionUtils.hashMap("source", "attemptingAdReRender");
            CollectionUtils.putStringIfValid("error_message", "Attempting to show ad again", mapHashMap);
            this.f6119c.g().a(f2.G, bVar, mapHashMap);
            return;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f6121e.a("AppLovinAdView", "Rendering ad #" + bVar.getAdIdNumber() + " (" + bVar.getSize() + ")");
        }
        v2.b(this.B, this.f6134s);
        if (this.f6134s != null && this.f6134s.isOpenMeasurementEnabled()) {
            this.f6134s.getAdEventTracker().f();
        }
        this.f6137w.set(null);
        this.f6135t = null;
        this.f6134s = bVar;
        if (this.f6134s.isCustomTabsEnabled()) {
            this.f6126k = this.f6119c.A().a(this);
            this.f6119c.A().b(this.f6134s.getCustomTabsWarmupUrls(), this.f6126k);
        }
        if (!this.f6140z && q7.a(this.f6125i)) {
            this.f6119c.l();
        }
        if (this.u != null) {
            c();
        }
        a(this.f6132q);
    }

    public void a(AppLovinAdClickListener appLovinAdClickListener) {
        this.D = appLovinAdClickListener;
    }

    public void a(AppLovinAdDisplayListener appLovinAdDisplayListener) {
        this.B = appLovinAdDisplayListener;
    }

    public void a(AppLovinAdLoadListener appLovinAdLoadListener) {
        this.A = appLovinAdLoadListener;
    }

    public void a(AppLovinAdSize appLovinAdSize) {
        try {
            com.applovin.impl.adview.b bVar = new com.applovin.impl.adview.b(this.f6127l, this.f6119c, this.f6117a);
            this.f6129n = bVar;
            bVar.setBackgroundColor(0);
            this.f6129n.setWillNotCacheDrawing(false);
            this.f6118b.setBackgroundColor(0);
            this.f6118b.addView(this.f6129n);
            b(this.f6129n, appLovinAdSize);
            if (!this.f6139y) {
                a(this.f6133r);
            }
            a(new androidx.core.view.insets.b(this, 2));
            this.f6139y = true;
        } catch (Throwable th2) {
            com.applovin.impl.sdk.p.c("AppLovinAdView", "Failed to initialize AdWebView", th2);
            this.f6119c.E().a("AppLovinAdView", "initAdWebView", th2);
            this.f6138x.set(true);
        }
    }

    public void a(String str, Object obj) {
        this.f6124h.put(str, obj);
    }

    public void a(final boolean z10) {
        a(new Runnable() { // from class: com.applovin.impl.adview.o
            @Override // java.lang.Runnable
            public final void run() {
                this.f6215a.b(z10);
            }
        });
    }

    public void b() {
        a(true);
    }

    public void b(Uri uri) {
        if (this.f6134s == null || !this.f6134s.x0()) {
            return;
        }
        if (this.f6130o == null) {
            this.f6119c.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6119c.Q().a("AppLovinAdView", "GA is not initialized. Cannot fire GA event");
                return;
            }
            return;
        }
        String queryParameter = uri.getQueryParameter("event_name");
        String queryParameter2 = uri.getQueryParameter("event_params_json");
        if (!TextUtils.isEmpty(queryParameter)) {
            a(new u(this, queryParameter2, queryParameter, 0));
            return;
        }
        this.f6119c.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6119c.Q().a("AppLovinAdView", "Invalid GA event name. Cannot fire GA event");
        }
    }

    public void b(AppLovinAd appLovinAd) {
        if (appLovinAd == null) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6121e.b("AppLovinAdView", "No provided when to the view controller");
            }
            b(-1);
        } else {
            if (this.f6140z) {
                this.f6137w.set(appLovinAd);
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6121e.a("AppLovinAdView", "Ad view has paused when an ad was received, ad saved for later");
                }
            } else {
                c(appLovinAd);
            }
            a(new com.applovin.adview.a(1, this, appLovinAd));
        }
    }

    public void c(int i10) {
        String strA = g8.a(i10);
        if (com.applovin.impl.sdk.p.a()) {
            this.f6121e.a("AppLovinAdView", "onWindowVisibilityChanged( " + strA + " )");
        }
        b(a0.a.b("javascript:al_onWindowVisibilityChanged( ", strA, " );"));
    }

    public void c(Uri uri) {
        if (this.f6134s != null && this.f6134s.x0() && this.f6130o == null) {
            String queryParameter = uri.getQueryParameter("tracking_id");
            if (TextUtils.isEmpty(queryParameter)) {
                this.f6119c.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6119c.Q().b("AppLovinAdView", "Invalid tracking id. Cannot initialize GA");
                    return;
                }
                return;
            }
            WebView webView = new WebView(this.f6117a);
            this.f6130o = webView;
            webView.setWebViewClient(new C0060a());
            this.f6130o.getSettings().setJavaScriptEnabled(true);
            this.f6130o.loadDataWithBaseURL((String) this.f6119c.a(z4.f9160t7), "<html><head><link rel=\"icon\" href=\"data:,\"><G-SCRIPT_TAG></head><body></body></html>".replace("<G-SCRIPT_TAG>", "TryRoom".replace("<G-TRACKING_ID>", queryParameter)), "text/html", "UTF-8", null);
        }
    }

    public void c(WebView webView) {
        a(webView, (String) null);
    }

    public void c(AppLovinAd appLovinAd) {
        a(appLovinAd, (String) null);
    }

    public void c(boolean z10) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f6121e.a("AppLovinAdView", "onWindowFocusChanged( " + z10 + " )");
        }
        b("javascript:al_onWindowFocusChanged( " + z10 + " );");
    }

    public AppLovinAdViewEventListener e() {
        return this.C;
    }

    public com.applovin.impl.adview.b f() {
        return this.f6129n;
    }

    public com.applovin.impl.sdk.ad.b g() {
        return this.f6134s;
    }

    @Override // com.applovin.communicator.AppLovinCommunicatorEntity
    public String getCommunicatorId() {
        return "a";
    }

    public s.i h() {
        return this.f6126k;
    }

    public AppLovinAdView i() {
        return (AppLovinAdView) this.f6118b;
    }

    public com.applovin.impl.sdk.l j() {
        return this.f6119c;
    }

    public AppLovinAdSize k() {
        return this.f6125i;
    }

    public String l() {
        return this.j;
    }

    @Override // com.applovin.communicator.AppLovinCommunicatorSubscriber
    public void onMessageReceived(AppLovinCommunicatorMessage appLovinCommunicatorMessage) {
        if ("crash_applovin_ad_webview".equals(appLovinCommunicatorMessage.getTopic())) {
            a(new y0(this, 1));
        }
    }

    @Override // com.applovin.impl.sdk.AppLovinBroadcastManager.Receiver
    public void onReceive(Intent intent, Map map) {
        String action = intent.getAction();
        if (action == null) {
            return;
        }
        switch (action) {
            case "com.applovin.custom_intent_launch_failure":
            case "com.applovin.custom_intent_launch_success":
                a(action, map);
                break;
            case "com.applovin.external_redirect_success":
            case "com.applovin.external_redirect_failure":
                c(action, map);
                break;
            case "com.applovin.custom_tabs_failure":
            case "com.applovin.custom_tabs_hidden":
            case "com.applovin.custom_tabs_shown":
                b(action, map);
                break;
            case "com.applovin.application_paused":
                m();
                break;
            case "com.applovin.application_resumed":
                n();
                break;
            case "com.applovin.preload_success":
            case "com.applovin.preload_failure":
                d(action, map);
                break;
        }
    }

    public void t() {
        if (this.f6119c == null || this.f6128m == null || this.f6117a == null || !this.f6139y) {
            com.applovin.impl.sdk.p.i("AppLovinAdView", "Unable to load next ad: AppLovinAdView is not initialized.");
            return;
        }
        AppLovinAdServiceImpl appLovinAdServiceImpl = this.f6120d;
        String str = this.j;
        AppLovinAdSize appLovinAdSize = this.f6125i;
        e eVar = this.f6128m;
        TryRoom.DianePie();
    }

    public void v() {
        if ((this.f6117a instanceof o1) && this.f6134s != null && this.f6134s.M() == com.applovin.impl.sdk.ad.b.EnumC0076b.DISMISS) {
            ((o1) this.f6117a).dismiss("postitial_click");
        }
    }

    public void y() {
        if (this.u != null || this.f6136v != null) {
            a();
            return;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f6121e.a("AppLovinAdView", "Ad: " + this.f6134s + " closed.");
        }
        a(this.f6133r);
        v2.b(this.B, this.f6134s);
        this.f6134s = null;
    }

    public void z() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f6121e.a("AppLovinAdView", "AdView fully watched...");
        }
        b bVar = this.f6123g;
        if (bVar != null) {
            bVar.a(this);
        }
    }
}
