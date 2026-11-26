package com.applovin.impl;

import android.app.Activity;
import android.os.SystemClock;
import android.view.ViewGroup;
import com.applovin.adview.AppLovinFullscreenActivity;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.sdk.AppLovinAdClickListener;
import com.applovin.sdk.AppLovinAdDisplayListener;
import com.applovin.sdk.AppLovinAdVideoPlaybackListener;
import com.applovin.sdk.AppLovinSdkUtils;
import com.iab.omid.library.applovin.adsession.FriendlyObstructionPurpose;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class z1 extends y1 {
    private final a2 N;
    private i0 O;
    private long P;
    private final AtomicBoolean Q;

    public class a implements y1.g {
        public a() {
        }

        @Override // com.applovin.impl.y1.g
        public void a(y1 y1Var) {
            ((AppLovinFullscreenActivity) z1.this.f8910d).setPresenter(y1Var);
            z1.this.r();
            y1Var.w();
        }

        @Override // com.applovin.impl.y1.g
        public void a(String str, Throwable th2) {
            HashMap<String, String> mapHashMap = CollectionUtils.hashMap("source", "recreateFullscreenAdPresenterAfterRenderProcessGone");
            CollectionUtils.putStringIfValid("error_message", str, mapHashMap);
            CollectionUtils.putStringIfValid("top_main_method", th2.toString(), mapHashMap);
            z1.this.f8908b.g().a(f2.G, z1.this.f8907a, mapHashMap);
            z1.this.e(false);
            z1.this.f8910d.finish();
        }
    }

    public z1(com.applovin.impl.sdk.ad.b bVar, Activity activity, Map map, com.applovin.impl.sdk.l lVar, AppLovinAdClickListener appLovinAdClickListener, AppLovinAdDisplayListener appLovinAdDisplayListener, AppLovinAdVideoPlaybackListener appLovinAdVideoPlaybackListener) {
        super(bVar, activity, map, lVar, appLovinAdClickListener, appLovinAdDisplayListener, appLovinAdVideoPlaybackListener);
        this.N = new a2(this.f8907a, this.f8910d, this.f8908b);
        this.Q = new AtomicBoolean();
    }

    private long C() {
        com.applovin.impl.sdk.ad.b bVar = this.f8907a;
        if (!(bVar instanceof com.applovin.impl.sdk.ad.a)) {
            return 0L;
        }
        float fI1 = ((com.applovin.impl.sdk.ad.a) bVar).i1();
        if (fI1 <= 0.0f) {
            fI1 = this.f8907a.s();
        }
        return (long) ((((double) this.f8907a.z()) / 100.0d) * q7.c(fI1));
    }

    private int D() {
        i0 i0Var;
        int iMin = 100;
        if (h()) {
            if (((Boolean) this.f8908b.a(z4.f9084l1)).booleanValue()) {
                com.applovin.impl.sdk.ad.b bVar = this.f8907a;
                if (0 == 0) {
                    return 0;
                }
            }
            if (!E() && (i0Var = this.O) != null) {
                iMin = (int) Math.min(100.0d, ((this.P - i0Var.b()) / this.P) * 100.0d);
            }
            if (com.applovin.impl.sdk.p.a()) {
                this.f8909c.a("AppLovinFullscreenActivity", "Ad engaged at " + iMin + "%");
            }
        }
        return iMin;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void F() {
        y1.a(this.f8907a, this.F, this.G, this.H, null, this.f8908b, this.f8910d, new a());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void G() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f8909c.a("AppLovinFullscreenActivity", "Marking ad as fully watched");
        }
        this.Q.set(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void H() {
        this.f8923r = SystemClock.elapsedRealtime();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void I() {
        ArrayList arrayList = new ArrayList();
        com.applovin.impl.adview.g gVar = this.f8916k;
        if (gVar != null) {
            arrayList.add(new j4(gVar, FriendlyObstructionPurpose.CLOSE_AD, "close button"));
        }
        com.applovin.impl.adview.k kVar = this.j;
        if (kVar != null && kVar.a()) {
            com.applovin.impl.adview.k kVar2 = this.j;
            arrayList.add(new j4(kVar2, FriendlyObstructionPurpose.NOT_VISIBLE, kVar2.getIdentifier()));
        }
        this.f8907a.getAdEventTracker().b(b(), arrayList);
    }

    @Override // com.applovin.impl.y1
    public void A() {
        this.N.a(this.f8917l);
        this.f8923r = SystemClock.elapsedRealtime();
        this.Q.set(true);
    }

    public boolean E() {
        if (!(this.K && this.f8907a.a1()) && h()) {
            return this.Q.get();
        }
        return true;
    }

    public void J() {
        long jR;
        long millis = 0;
        if (this.f8907a.Q() >= 0 || this.f8907a.R() >= 0) {
            if (this.f8907a.Q() >= 0) {
                jR = this.f8907a.Q();
            } else {
                if (this.f8907a.W0()) {
                    int iI1 = (int) ((com.applovin.impl.sdk.ad.a) this.f8907a).i1();
                    if (iI1 > 0) {
                        millis = TimeUnit.SECONDS.toMillis(iI1);
                    } else {
                        int iS = (int) this.f8907a.s();
                        if (iS > 0) {
                            millis = TimeUnit.SECONDS.toMillis(iS);
                        }
                    }
                }
                jR = (long) ((((double) this.f8907a.R()) / 100.0d) * millis);
            }
            c(jR);
        }
    }

    @Override // com.applovin.impl.y1
    public void a(ViewGroup viewGroup) {
        this.N.a(this.f8916k, this.j, b(), viewGroup);
        if (((Boolean) this.f8908b.a(z4.f9018d6)).booleanValue() || !a(false)) {
            com.applovin.impl.adview.k kVar = this.j;
            if (kVar != null) {
                kVar.b();
            }
            b();
            com.applovin.impl.sdk.ad.b bVar = this.f8907a;
            a("javascript:al_onPoststitialShow();", this.f8907a.y());
            if (h()) {
                long jC = C();
                this.P = jC;
                if (jC > 0) {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f8909c.a("AppLovinFullscreenActivity", a0.g.d(new StringBuilder("Scheduling timer for ad fully watched in "), this.P, "ms..."));
                    }
                    this.O = i0.a(this.P, this.f8908b, new com.applovin.impl.adview.r(this, 6));
                }
            }
            if (this.f8916k != null) {
                if (this.f8907a.s() >= 0) {
                    a(this.f8916k, this.f8907a.s(), new androidx.appcompat.widget.x0(this, 4));
                } else {
                    this.f8916k.setVisibility(0);
                }
            }
            J();
            this.f8908b.s0().a(new u6(this.f8908b, "updateMainViewOM", new androidx.appcompat.widget.y0(this, 5)), f6.b.OTHER, TimeUnit.SECONDS.toMillis(1L));
            p();
            super.c(q7.e(this.f8908b));
        }
    }

    @Override // com.applovin.impl.y1
    public void a(String str) {
        if (!((Boolean) this.f8908b.a(z4.T6)).booleanValue()) {
            com.applovin.impl.sdk.ad.b bVar = this.f8907a;
            if (bVar != null) {
                bVar.a(str);
            }
            m();
        }
        i0 i0Var = this.O;
        if (i0Var != null) {
            i0Var.a();
            this.O = null;
        }
        super.a(str);
    }

    @Override // com.applovin.impl.y1
    public void b(long j) {
    }

    @Override // com.applovin.impl.y1
    public void e() {
        super.e();
        A();
    }

    @Override // com.applovin.impl.y1
    public void f() {
        super.f();
        int iD = this.f8907a.D();
        if (iD <= 0 || !(this.f8910d instanceof AppLovinFullscreenActivity)) {
            A();
            return;
        }
        if (this.f8907a.U() >= iD) {
            A();
            return;
        }
        e(true);
        this.f8907a.F0();
        com.applovin.impl.sdk.ad.b bVar = this.f8907a;
        a("attempting_reshow_from_render_process_gone");
        AppLovinSdkUtils.runOnUiThreadDelayed(new na(this, 4), this.f8907a.h());
    }

    @Override // com.applovin.impl.y1
    public void m() {
        super.a(D(), false, E(), -2L);
    }

    @Override // com.applovin.impl.y1
    public void v() {
    }

    @Override // com.applovin.impl.y1
    public void w() {
        a((ViewGroup) null);
    }

    @Override // com.applovin.impl.y1
    public void x() {
        super.x();
        this.Q.set(true);
    }
}
