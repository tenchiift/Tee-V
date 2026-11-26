package com.applovin.impl;

import android.app.Activity;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Configuration;
import android.database.ContentObserver;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import com.applovin.adview.AppLovinAdView;
import com.applovin.adview.AppLovinFullscreenActivity;
import com.applovin.adview.AppLovinFullscreenImmersiveActivity;
import com.applovin.impl.sdk.AppLovinBroadcastManager;
import com.applovin.impl.sdk.ad.AppLovinAdImpl;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.sdk.AppLovinAd;
import com.applovin.sdk.AppLovinAdClickListener;
import com.applovin.sdk.AppLovinAdDisplayListener;
import com.applovin.sdk.AppLovinAdSize;
import com.applovin.sdk.AppLovinAdType;
import com.applovin.sdk.AppLovinAdVideoPlaybackListener;
import com.applovin.sdk.AppLovinSdkUtils;
import com.ctc.wstx.cfg.InputConfigFlags;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public abstract class y1 implements AppLovinBroadcastManager.Receiver, com.applovin.impl.adview.a.b {
    protected int A;
    protected int B;
    protected boolean C;
    private ContentObserver D;
    private Float E;
    protected AppLovinAdClickListener F;
    protected AppLovinAdDisplayListener G;
    protected AppLovinAdVideoPlaybackListener H;
    protected j7 I;
    protected j7 J;
    protected boolean K;
    private final j0 L;
    private boolean M;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected final com.applovin.impl.sdk.ad.b f8907a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected final com.applovin.impl.sdk.l f8908b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected final com.applovin.impl.sdk.p f8909c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected Activity f8910d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final int f8911e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final Handler f8912f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final com.applovin.impl.b f8913g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final com.applovin.impl.sdk.j.a f8914h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private AppLovinAdView f8915i;
    protected com.applovin.impl.adview.k j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    protected final com.applovin.impl.adview.g f8916k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    protected final com.applovin.impl.adview.g f8917l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    protected final long f8918m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private final AtomicBoolean f8919n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private final AtomicBoolean f8920o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private boolean f8921p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private boolean f8922q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    protected long f8923r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    protected long f8924s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private boolean f8925t;
    protected boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    protected int f8926v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    protected boolean f8927w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private int f8928x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private final ArrayList f8929y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    protected int f8930z;

    public class a implements AppLovinAdDisplayListener {
        public a() {
        }

        @Override // com.applovin.sdk.AppLovinAdDisplayListener
        public void adDisplayed(AppLovinAd appLovinAd) {
            com.applovin.impl.sdk.p pVar = y1.this.f8909c;
            if (com.applovin.impl.sdk.p.a()) {
                y1.this.f8909c.a("AppLovinFullscreenActivity", "Web content rendered");
            }
        }

        @Override // com.applovin.sdk.AppLovinAdDisplayListener
        public void adHidden(AppLovinAd appLovinAd) {
            com.applovin.impl.sdk.p pVar = y1.this.f8909c;
            if (com.applovin.impl.sdk.p.a()) {
                y1.this.f8909c.a("AppLovinFullscreenActivity", "Closing from WebView");
            }
            y1.this.a("web_view");
        }
    }

    public class b implements com.applovin.impl.sdk.j.a {
        public b() {
        }

        @Override // com.applovin.impl.sdk.j.a
        public void a(int i10) {
            y1 y1Var = y1.this;
            if (y1Var.B != com.applovin.impl.sdk.j.f8327h) {
                y1Var.C = true;
            }
            com.applovin.impl.adview.b bVarF = y1Var.f8915i.getController().f();
            if (bVarF == null) {
                com.applovin.impl.sdk.p pVar = y1.this.f8909c;
                if (com.applovin.impl.sdk.p.a()) {
                    y1.this.f8909c.k("AppLovinFullscreenActivity", "Unable to handle ringer mode change: no valid web view.");
                }
            } else if (com.applovin.impl.sdk.j.a(i10) && !com.applovin.impl.sdk.j.a(y1.this.B)) {
                bVarF.a("javascript:al_muteSwitchOn();");
            } else if (i10 == 2) {
                bVarF.a("javascript:al_muteSwitchOff();");
            }
            y1.this.B = i10;
        }
    }

    public class c extends com.applovin.impl.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ com.applovin.impl.sdk.l f8933a;

        public c(com.applovin.impl.sdk.l lVar) {
            this.f8933a = lVar;
        }

        private boolean a(Activity activity) {
            return activity.getClass().getName().equals(q7.a(activity.getApplicationContext(), "AppLovinFullscreenActivity", this.f8933a));
        }

        @Override // com.applovin.impl.b, android.app.Application.ActivityLifecycleCallbacks
        public void onActivityCreated(Activity activity, Bundle bundle) {
            if (!y1.this.z() && a(activity)) {
                y1.this.d();
            }
        }

        @Override // com.applovin.impl.b, android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStarted(Activity activity) {
            if (y1.this.z() && a(activity)) {
                y1.this.d();
            }
        }
    }

    public class d extends ContentObserver {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ com.applovin.impl.sdk.l f8935a;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public d(Handler handler, com.applovin.impl.sdk.l lVar) {
            super(handler);
            this.f8935a = lVar;
        }

        @Override // android.database.ContentObserver
        public void onChange(boolean z10) {
            Float fB = this.f8935a.q().b();
            if (fB == null || y1.this.E == null || fB.equals(y1.this.E)) {
                return;
            }
            String str = fB.floatValue() > y1.this.E.floatValue() ? "volume_up" : "volume_down";
            JSONObject jSONObject = new JSONObject();
            JsonUtils.putDouble(jSONObject, "volume", fB.floatValue());
            y1.this.e("javascript:al_onVolumeChangedEvent('" + str + "'," + jSONObject + ");");
            y1.this.E = fB;
        }
    }

    public class e extends com.applovin.impl.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ u4 f8937a;

        public e(u4 u4Var) {
            this.f8937a = u4Var;
        }

        @Override // com.applovin.impl.b, android.app.Application.ActivityLifecycleCallbacks
        public void onActivityResumed(Activity activity) {
            if (activity instanceof AppLovinFullscreenActivity) {
                this.f8937a.b(null);
                y1.this.f8908b.e().b(this);
            }
        }
    }

    public class f implements j0.c {
        public f() {
        }

        @Override // com.applovin.impl.j0.c
        public void a(int i10, int i11) {
            Map mapA = h2.a((AppLovinAdImpl) y1.this.f8907a);
            mapA.putAll(h2.a(y1.this.f8907a));
            mapA.put("details", "detection_count=" + i10 + ",total_checks=" + i11);
            y1.this.f8908b.E().d(f2.T0, mapA);
        }

        @Override // com.applovin.impl.j0.c
        public void a(int i10, int i11, int i12) {
            Map mapA = h2.a((AppLovinAdImpl) y1.this.f8907a);
            mapA.putAll(h2.a(y1.this.f8907a));
            mapA.put("details", "detections_to_report=" + i10 + ",detection_count=" + i11 + ",total_checks=" + i12);
            y1.this.f8908b.E().d(f2.U0, mapA);
            if (((Boolean) y1.this.f8908b.a(z4.f9192x6)).booleanValue()) {
                y1.this.x();
            }
            if (((Boolean) y1.this.f8908b.a(z4.Q0)).booleanValue()) {
                y1.this.f8908b.I().c(y1.this.f8907a, com.applovin.impl.sdk.l.p());
            }
            if (((Boolean) y1.this.f8908b.a(z4.f9159t6)).booleanValue()) {
                y1.this.a("black_view_auto_dismiss");
                return;
            }
            y1 y1Var = y1.this;
            y1Var.M = ((Boolean) y1Var.f8908b.a(z4.f9167u6)).booleanValue();
            if (((Boolean) y1.this.f8908b.a(z4.f9175v6)).booleanValue()) {
                y1.this.A();
            }
        }
    }

    public interface g {
        void a(y1 y1Var);

        void a(String str, Throwable th2);
    }

    public class h implements AppLovinAdClickListener, View.OnClickListener {
        private h() {
        }

        public /* synthetic */ h(y1 y1Var, a aVar) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void a() {
            y1.this.f8923r = SystemClock.elapsedRealtime();
        }

        @Override // com.applovin.sdk.AppLovinAdClickListener
        public void adClicked(AppLovinAd appLovinAd) {
            com.applovin.impl.sdk.p pVar = y1.this.f8909c;
            if (com.applovin.impl.sdk.p.a()) {
                y1.this.f8909c.a("AppLovinFullscreenActivity", "Clicking through graphic");
            }
            v2.a(y1.this.F, appLovinAd);
            y1.this.A++;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            y1 y1Var = y1.this;
            if (view != y1Var.f8916k || !((Boolean) y1Var.f8908b.a(z4.f8996b2)).booleanValue()) {
                com.applovin.impl.sdk.p pVar = y1.this.f8909c;
                if (com.applovin.impl.sdk.p.a()) {
                    y1.this.f8909c.b("AppLovinFullscreenActivity", "Unhandled click on widget: " + view);
                    return;
                }
                return;
            }
            y1.f(y1.this);
            if (y1.this.f8907a.O0()) {
                y1.this.e("javascript:al_onCloseButtonTapped(" + y1.this.f8928x + "," + y1.this.f8930z + "," + y1.this.A + ");");
            }
            List listH = y1.this.f8907a.H();
            com.applovin.impl.sdk.p pVar2 = y1.this.f8909c;
            if (com.applovin.impl.sdk.p.a()) {
                y1.this.f8909c.a("AppLovinFullscreenActivity", "Handling close button tap " + y1.this.f8928x + " with multi close delay: " + listH);
            }
            if (listH == null || listH.size() <= y1.this.f8928x) {
                y1.this.a("native_close_button");
                return;
            }
            y1.this.f8929y.add(Long.valueOf(SystemClock.elapsedRealtime() - y1.this.f8923r));
            List listF = y1.this.f8907a.F();
            if (listF != null && listF.size() > y1.this.f8928x) {
                y1 y1Var2 = y1.this;
                y1Var2.f8916k.a((com.applovin.impl.adview.e.a) listF.get(y1Var2.f8928x));
            }
            com.applovin.impl.sdk.p pVar3 = y1.this.f8909c;
            if (com.applovin.impl.sdk.p.a()) {
                y1.this.f8909c.a("AppLovinFullscreenActivity", "Scheduling next close button with delay: " + listH.get(y1.this.f8928x));
            }
            y1.this.f8916k.setVisibility(8);
            y1 y1Var3 = y1.this;
            y1Var3.a(y1Var3.f8916k, ((Integer) listH.get(y1Var3.f8928x)).intValue(), new ec(this, 0));
        }
    }

    public y1(com.applovin.impl.sdk.ad.b bVar, Activity activity, Map map, com.applovin.impl.sdk.l lVar, AppLovinAdClickListener appLovinAdClickListener, AppLovinAdDisplayListener appLovinAdDisplayListener, AppLovinAdVideoPlaybackListener appLovinAdVideoPlaybackListener) {
        Handler handler = new Handler(Looper.getMainLooper());
        this.f8912f = handler;
        this.f8918m = SystemClock.elapsedRealtime();
        this.f8919n = new AtomicBoolean();
        this.f8920o = new AtomicBoolean();
        this.f8923r = -1L;
        this.f8928x = 0;
        this.f8929y = new ArrayList();
        this.f8930z = 0;
        this.A = 0;
        this.B = com.applovin.impl.sdk.j.f8327h;
        this.M = false;
        this.f8907a = bVar;
        this.f8908b = lVar;
        this.f8909c = lVar.Q();
        this.f8910d = activity;
        this.f8911e = bVar.T();
        this.F = appLovinAdClickListener;
        this.G = appLovinAdDisplayListener;
        this.H = appLovinAdVideoPlaybackListener;
        this.L = new j0(lVar);
        h hVar = new h(this, null);
        if (((Boolean) lVar.a(z4.f9137r2)).booleanValue()) {
            AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.render_process_gone"));
        }
        if (((Boolean) lVar.a(z4.x2)).booleanValue()) {
            AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.al_onPoststitialShow_evaluation_error"));
        }
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.custom_tabs_shown"));
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.custom_tabs_hidden"));
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.custom_tabs_failure"));
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.custom_intent_launch_success"));
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.custom_intent_launch_failure"));
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.external_redirect_success"));
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.external_redirect_failure"));
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.preload_success"));
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.preload_failure"));
        w1 w1Var = new w1(lVar.A0(), AppLovinAdSize.INTERSTITIAL, activity);
        this.f8915i = w1Var;
        w1Var.setAdClickListener(hVar);
        this.f8915i.setAdDisplayListener(new a());
        bVar.i().putString("ad_view_address", g8.a(this.f8915i));
        this.f8915i.getController().a(this);
        e2 e2Var = new e2(map, lVar);
        if (e2Var.c()) {
            this.j = new com.applovin.impl.adview.k(e2Var, activity);
        }
        lVar.l();
        List listH = bVar.H();
        if (bVar.s() >= 0 || listH != null) {
            com.applovin.impl.adview.g gVar = new com.applovin.impl.adview.g(bVar.q(), activity);
            this.f8916k = gVar;
            gVar.setVisibility(8);
            gVar.setOnClickListener(hVar);
        } else {
            this.f8916k = null;
        }
        com.applovin.impl.adview.g gVar2 = new com.applovin.impl.adview.g(com.applovin.impl.adview.e.a.WHITE_ON_TRANSPARENT, activity);
        this.f8917l = gVar2;
        gVar2.setOnClickListener(new dc(this, 0));
        if (bVar.V0()) {
            this.f8914h = new b();
        } else {
            this.f8914h = null;
        }
        this.f8913g = new c(lVar);
        if (bVar.R0()) {
            this.E = lVar.q().b();
            this.D = new d(handler, lVar);
            activity.getContentResolver().registerContentObserver(Settings.System.CONTENT_URI.buildUpon().appendPath("volume_music_speaker").build(), false, this.D);
        }
    }

    private void B() {
        if (this.f8914h != null) {
            this.f8908b.q().a(this.f8914h);
        }
        if (this.f8913g != null) {
            this.f8908b.e().a(this.f8913g);
        }
    }

    private u4 a(long j) {
        u4 u4Var = new u4("bringAdActivityToFront");
        e eVar = new e(u4Var);
        this.f8908b.e().a(eVar);
        Intent intent = new Intent(this.f8910d, (Class<?>) (this.f8907a.L0() ? AppLovinFullscreenImmersiveActivity.class : AppLovinFullscreenActivity.class));
        intent.setFlags(InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID);
        this.f8910d.startActivity(intent);
        a(new c5.x0(this, eVar, u4Var, 3), j);
        return u4Var;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(View view) {
        a("backup_close_button");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(com.applovin.impl.adview.g gVar, Runnable runnable) {
        gVar.bringToFront();
        runnable.run();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(com.applovin.impl.b bVar, u4 u4Var) {
        this.f8908b.e().b(bVar);
        if (u4Var.d()) {
            return;
        }
        u4Var.a((Object) null);
    }

    public static void a(com.applovin.impl.sdk.ad.b bVar, AppLovinAdClickListener appLovinAdClickListener, AppLovinAdDisplayListener appLovinAdDisplayListener, AppLovinAdVideoPlaybackListener appLovinAdVideoPlaybackListener, Map map, com.applovin.impl.sdk.l lVar, Activity activity, g gVar) {
        y1 b2Var;
        if (bVar instanceof r7) {
            try {
                b2Var = new b2(bVar, activity, map, lVar, appLovinAdClickListener, appLovinAdDisplayListener, appLovinAdVideoPlaybackListener);
            } catch (Throwable th2) {
                gVar.a("Failed to create FullscreenVastVideoAdPresenter with sdk: " + lVar + " and throwable: " + th2.getMessage(), th2);
                return;
            }
        } else if (0 != 0) {
            try {
                b2Var = new c2(bVar, activity, map, lVar, appLovinAdClickListener, appLovinAdDisplayListener, appLovinAdVideoPlaybackListener);
            } catch (Throwable th3) {
                gVar.a("Failed to create FullscreenVideoAdPresenter with sdk: " + lVar + " and throwable: " + th3.getMessage(), th3);
                return;
            }
        } else {
            try {
                b2Var = new z1(bVar, activity, map, lVar, appLovinAdClickListener, appLovinAdDisplayListener, appLovinAdVideoPlaybackListener);
            } catch (Throwable th4) {
                gVar.a("Failed to create FullscreenGraphicAdPresenter with sdk: " + lVar + " and throwable: " + th4.getMessage(), th4);
                return;
            }
        }
        b2Var.B();
        gVar.a(b2Var);
    }

    private void a(String str, String str2, Map map) {
        HashMap map2 = new HashMap(map);
        CollectionUtils.putStringIfValid("error_message", str, map2);
        CollectionUtils.putStringIfValid("details", str2, map2);
        this.f8908b.E().a(f2.V0, "missingCachedAdResources", map2);
    }

    private void a(String str, Map map) {
        e(p8.a(str, map));
    }

    private void a(List list, com.applovin.impl.sdk.ad.a aVar) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.a("AppLovinFullscreenActivity", "Restoring original URLs for missing non-required cached resources: " + list);
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        aVar.b(list);
        HashMap<String, String> mapHashMap = CollectionUtils.hashMap("duration_ms", String.valueOf(System.currentTimeMillis() - jCurrentTimeMillis));
        CollectionUtils.putStringIfValid("details", list.toString(), mapHashMap);
        this.f8908b.g().a(f2.L, aVar, mapHashMap);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(boolean z10, Void r10, Void r11) {
        if (z10) {
            return;
        }
        f("app_relaunch_bring_to_front_failed");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void b(com.applovin.impl.adview.g gVar, Runnable runnable) {
        g8.a(gVar, 400L, new ka(2, gVar, runnable));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(String str) {
        com.applovin.impl.adview.b bVarF;
        AppLovinAdView appLovinAdView = this.f8915i;
        if (appLovinAdView == null || (bVarF = appLovinAdView.getController().f()) == null) {
            return;
        }
        bVarF.a(str);
    }

    private void b(String str, Map map) {
        e(p8.b(str, map));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void c(com.applovin.impl.adview.g gVar, Runnable runnable) {
        AppLovinSdkUtils.runOnUiThread(new ta(2, gVar, runnable));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(String str) {
        com.applovin.impl.sdk.p.h("AppLovinFullscreenActivity", "Dismissing on-screen ad due to " + str);
        try {
            a(str);
        } catch (Throwable th2) {
            com.applovin.impl.sdk.p.c("AppLovinFullscreenActivity", "Failed to dismiss ad.", th2);
            try {
                l();
            } catch (Throwable unused) {
            }
        }
    }

    private void c(String str, Map map) {
        e(p8.c(str, map));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d() {
        if (!z()) {
            f("app_relaunch");
            return;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.d("AppLovinFullscreenActivity", "App relaunch detected with launcher activity. Will attempt to re-show the ad");
        }
        this.f8921p = true;
        long jF = this.f8907a.f();
        if (jF < 0) {
            return;
        }
        a(new c5.o1(this, 3), jF);
    }

    private void d(String str, Map map) {
        e(p8.d(str, map));
    }

    public static /* synthetic */ int f(y1 y1Var) {
        int i10 = y1Var.f8928x;
        y1Var.f8928x = i10 + 1;
        return i10;
    }

    private void f(String str) {
        if (this.f8920o.get()) {
            return;
        }
        AppLovinSdkUtils.runOnUiThread(new z8(5, this, str));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void j() {
        if (this.f8907a.T() <= this.f8911e && !com.applovin.impl.d.d(this.f8910d)) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f8909c.d("AppLovinFullscreenActivity", "Ad reshow timed out. Will attempt to bring existing ad activity to front.");
            }
            this.f8921p = false;
            long jC = this.f8907a.c();
            if (jC > 0) {
                a(jC).a(u4.f8700i, new c5.r(this));
            } else {
                f("app_relaunch_reshow_timed_out");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void k() {
        if (this.f8907a.A0().getAndSet(true)) {
            return;
        }
        this.f8908b.s0().a((k5) new p6(this.f8907a, this.f8908b), f6.b.OTHER);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean z() {
        return a() >= 0;
    }

    public abstract void A();

    public long a() {
        com.applovin.impl.sdk.ad.b bVar = this.f8907a;
        if (bVar == null) {
            return -1L;
        }
        return bVar.g();
    }

    public void a(int i10, KeyEvent keyEvent) {
        if (this.f8909c == null || !com.applovin.impl.sdk.p.a()) {
            return;
        }
        this.f8909c.d("AppLovinFullscreenActivity", "onKeyDown(int, KeyEvent) -  " + i10 + ", " + keyEvent);
    }

    public void a(int i10, boolean z10, boolean z11, long j) {
        if (this.f8921p || this.f8922q || !this.f8919n.compareAndSet(false, true)) {
            return;
        }
        com.applovin.impl.sdk.ad.b bVar = this.f8907a;
        if (0 != 0 || h()) {
            v2.a(this.H, this.f8907a, i10, z11);
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime() - this.f8918m;
        this.f8908b.l();
        com.applovin.impl.sdk.ad.b bVar2 = this.f8907a;
        TimeUnit.MILLISECONDS.toSeconds(jElapsedRealtime);
        long jElapsedRealtime2 = this.f8923r != -1 ? SystemClock.elapsedRealtime() - this.f8923r : -1L;
        this.f8908b.l().trackFullScreenAdClosed(this.f8907a, jElapsedRealtime2, this.f8929y, j, this.C, this.B);
        if (com.applovin.impl.sdk.p.a()) {
            com.applovin.impl.sdk.p pVar = this.f8909c;
            StringBuilder sb2 = new StringBuilder("Video ad ended at percent: ");
            sb2.append(i10);
            sb2.append("%, elapsedTime: ");
            sb2.append(jElapsedRealtime);
            sb2.append("ms, skipTimeMillis: ");
            sb2.append(j);
            sb2.append("ms, closeTimeMillis: ");
            pVar.a("AppLovinFullscreenActivity", a0.g.d(sb2, jElapsedRealtime2, "ms"));
        }
    }

    public void a(Configuration configuration) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.d("AppLovinFullscreenActivity", "onConfigurationChanged(Configuration) -  " + configuration);
        }
    }

    public abstract void a(ViewGroup viewGroup);

    @Override // com.applovin.impl.adview.a.b
    public void a(com.applovin.impl.adview.a aVar) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.a("AppLovinFullscreenActivity", "Fully watched from ad web view...");
        }
        this.K = true;
    }

    public void a(com.applovin.impl.adview.g gVar, long j, Runnable runnable) {
        if (j >= ((Long) this.f8908b.a(z4.f8988a2)).longValue()) {
            return;
        }
        this.J = j7.a(TimeUnit.SECONDS.toMillis(j), this.f8908b, new com.applovin.impl.mediation.ads.h(5, gVar, runnable));
    }

    public void a(p0.a aVar, p0.a aVar2, p0.a aVar3) {
        if (((Boolean) this.f8908b.a(z4.J4)).booleanValue()) {
            HashMap map = new HashMap();
            map.put("orientation", q7.b(this.f8910d));
            if (aVar != null) {
                map.put("display_cutout_insets", aVar.e());
            }
            if (aVar2 != null) {
                map.put("status_bar_insets", aVar2.e());
            }
            if (aVar3 != null) {
                map.put("nav_bar_insets", aVar3.e());
            }
            e(p8.a(map));
        }
    }

    public void a(Runnable runnable, long j) {
        AppLovinSdkUtils.runOnUiThreadDelayed(runnable, j, this.f8912f);
    }

    public void a(String str) {
        this.f8925t = true;
        long jElapsedRealtime = SystemClock.elapsedRealtime() - this.f8918m;
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.d("AppLovinFullscreenActivity", "Dismissing ad after " + TimeUnit.MILLISECONDS.toSeconds(jElapsedRealtime) + " seconds from source: " + str);
        }
        com.applovin.impl.sdk.ad.b bVar = this.f8907a;
        if (bVar != null) {
            bVar.getAdEventTracker().f();
        }
        this.f8912f.removeCallbacksAndMessages(null);
        com.applovin.impl.sdk.ad.b bVar2 = this.f8907a;
        a("javascript:al_onPoststitialDismiss();", bVar2 != null ? bVar2.x() : 0L);
        if (((Boolean) this.f8908b.a(z4.T6)).booleanValue()) {
            com.applovin.impl.sdk.ad.b bVar3 = this.f8907a;
            if (bVar3 != null) {
                bVar3.a(str);
            }
            m();
        }
        l();
        this.L.b();
        if (this.f8914h != null) {
            this.f8908b.q().b(this.f8914h);
        }
        if (this.f8913g != null) {
            this.f8908b.e().b(this.f8913g);
        }
        if (this.D != null) {
            this.f8910d.getContentResolver().unregisterContentObserver(this.D);
            this.D = null;
        }
        if (i()) {
            if (this.f8922q) {
                return;
            }
            ((AppLovinFullscreenActivity) this.f8910d).finishFromSdk();
        } else {
            this.f8908b.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f8908b.Q().a("AppLovinFullscreenActivity", "Fullscreen ad shown in container view dismissed, destroying the presenter.");
            }
            r();
        }
    }

    public void a(String str, long j) {
        if (j < 0 || !StringUtils.isValidString(str)) {
            return;
        }
        a(new ga(1, this, str), j);
    }

    public void a(boolean z10, long j) {
        if (this.f8907a.J0()) {
            a(z10 ? "javascript:al_mute();" : "javascript:al_unmute();", j);
        }
    }

    public boolean a(boolean z10) {
        List listA = q7.a(z10, this.f8907a, this.f8908b, this.f8910d);
        if (listA.isEmpty()) {
            return false;
        }
        if (((Boolean) this.f8908b.a(z4.X0)).booleanValue() && !q7.a(listA, this.f8907a)) {
            a(listA, (com.applovin.impl.sdk.ad.a) this.f8907a);
            return false;
        }
        String str = "Missing ad resources: " + listA;
        Map mapA = h2.a((AppLovinAdImpl) this.f8907a);
        if (!((Boolean) this.f8908b.a(z4.Z5)).booleanValue()) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f8909c.b("AppLovinFullscreenActivity", "Streaming ad due to missing ad resources: " + listA);
            }
            this.f8907a.G0();
            a(str, "Streaming ad", mapA);
            return false;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.b("AppLovinFullscreenActivity", "Dismissing ad due to missing resources: " + listA);
        }
        if (((Boolean) this.f8908b.a(z4.f9009c6)).booleanValue()) {
            AppLovinAdDisplayListener appLovinAdDisplayListener = this.G;
            if (appLovinAdDisplayListener instanceof n2) {
                v2.a(appLovinAdDisplayListener, "Missing ad resources");
            }
        } else {
            p2.a(this.f8907a, this.G, "Missing ad resources", (Throwable) null, (AppLovinFullscreenActivity) null);
        }
        a("missing_ad_resources");
        a(str, "Failing ad display", mapA);
        HashMap<String, String> mapHashMap = CollectionUtils.hashMap("source", "missingCachedAdResources");
        CollectionUtils.putStringIfValid("error_message", str, mapHashMap);
        this.f8908b.g().a(f2.G, this.f8907a, mapHashMap);
        return ((Boolean) this.f8908b.a(z4.f9000b6)).booleanValue();
    }

    public AppLovinAdView b() {
        return this.f8915i;
    }

    public abstract void b(long j);

    public void b(boolean z10) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.d("AppLovinFullscreenActivity", "onWindowFocusChanged(boolean) - " + z10);
        }
        d("javascript:al_onWindowFocusChanged( " + z10 + " );");
        j7 j7Var = this.J;
        if (j7Var != null) {
            if (z10) {
                j7Var.e();
            } else {
                j7Var.d();
            }
        }
    }

    public int c() {
        int iU = this.f8907a.u();
        return (iU <= 0 && ((Boolean) this.f8908b.a(z4.f9120p2)).booleanValue()) ? this.f8926v + 1 : iU;
    }

    public void c(long j) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.a("AppLovinFullscreenActivity", "Scheduling report reward in " + TimeUnit.MILLISECONDS.toSeconds(j) + " seconds...");
        }
        this.I = j7.a(j, this.f8908b, new bb(this, 2));
    }

    public void c(boolean z10) {
        a(z10, ((Long) this.f8908b.a(z4.f9128q2)).longValue());
        if (!this.f8907a.t0()) {
            v2.a(this.G, this.f8907a);
        }
        this.f8908b.J().a(this.f8907a);
        if (!this.f8907a.t0()) {
            com.applovin.impl.sdk.ad.b bVar = this.f8907a;
            if (0 != 0 || h()) {
                v2.a(this.H, this.f8907a);
            }
        }
        new p4(this.f8910d).a(this.f8907a);
        com.applovin.impl.sdk.ad.b bVar2 = this.f8907a;
    }

    public void d(String str) {
        if (this.f8907a.w0()) {
            a(str, 0L);
        }
    }

    public void d(boolean z10) {
        this.f8921p = z10;
    }

    public void e() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.d("AppLovinFullscreenActivity", "Handling al_onPoststitialShow evaluation error");
        }
    }

    public void e(String str) {
        a(str, 0L);
    }

    public void e(boolean z10) {
        this.f8922q = z10;
    }

    public void f() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.d("AppLovinFullscreenActivity", "Handling render process crash");
        }
        this.u = true;
    }

    public boolean g() {
        return this.f8925t;
    }

    public boolean h() {
        return AppLovinAdType.INCENTIVIZED == this.f8907a.getType();
    }

    public boolean i() {
        return this.f8910d instanceof AppLovinFullscreenActivity;
    }

    public void l() {
        if (this.f8921p || this.f8922q || !this.f8920o.compareAndSet(false, true)) {
            return;
        }
        v2.b(this.G, this.f8907a);
        this.f8908b.J().b(this.f8907a);
        HashMap map = new HashMap();
        com.applovin.impl.sdk.ad.b bVar = this.f8907a;
        if (bVar != null) {
            CollectionUtils.putStringIfValid("source", bVar.w(), map);
            CollectionUtils.putStringIfValid("details", h2.b(this.f8907a), map);
        }
        this.f8908b.g().a(f2.H, this.f8907a, map);
    }

    public abstract void m();

    public void n() {
        j7 j7Var = this.I;
        if (j7Var != null) {
            j7Var.d();
        }
    }

    public void o() {
        j7 j7Var = this.I;
        if (j7Var != null) {
            j7Var.e();
        }
    }

    @Override // com.applovin.impl.sdk.AppLovinBroadcastManager.Receiver
    public void onReceive(Intent intent, Map map) {
        String action = intent.getAction();
        if (action == null) {
            return;
        }
        switch (action) {
            case "com.applovin.al_onPoststitialShow_evaluation_error":
                e();
                break;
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
            case "com.applovin.render_process_gone":
                if (!this.u) {
                    f();
                    break;
                }
                break;
            case "com.applovin.preload_success":
            case "com.applovin.preload_failure":
                d(action, map);
                break;
        }
    }

    public void p() {
        com.applovin.impl.adview.b bVarF;
        if (this.f8915i == null || !this.f8907a.u0() || (bVarF = this.f8915i.getController().f()) == null) {
            return;
        }
        this.L.a(bVarF, new f());
    }

    public void q() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.d("AppLovinFullscreenActivity", "onBackPressed()");
        }
        if (this.M) {
            a("back_button");
        }
        if (this.f8907a.O0()) {
            e("javascript:onBackPressed();");
        }
    }

    public void r() {
        AppLovinAdView appLovinAdView = this.f8915i;
        if (appLovinAdView != null) {
            ViewParent parent = appLovinAdView.getParent();
            this.f8915i.destroy();
            this.f8915i = null;
            if ((parent instanceof ViewGroup) && i()) {
                ((ViewGroup) parent).removeAllViews();
            }
        }
        m();
        l();
        this.F = null;
        this.G = null;
        this.H = null;
        this.f8910d = null;
        AppLovinBroadcastManager.unregisterReceiver(this);
    }

    public void s() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.d("AppLovinFullscreenActivity", "onPause()");
        }
        d("javascript:al_onAppPaused();");
        n();
    }

    public void t() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.d("AppLovinFullscreenActivity", "onResume()");
        }
        d("javascript:al_onAppResumed();");
        o();
    }

    public void u() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.d("AppLovinFullscreenActivity", "onStop()");
        }
    }

    public abstract void v();

    public abstract void w();

    public void x() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.d("AppLovinFullscreenActivity", "Setting ad fully watched");
        }
        this.K = true;
    }

    public boolean y() {
        return this.f8921p;
    }
}
