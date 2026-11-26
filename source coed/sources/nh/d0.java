package nh;

import ag.g0;
import ah.a1;
import ah.l5;
import ah.m2;
import ah.r0;
import ah.u1;
import ah.y0;
import android.os.Handler;
import com.applovin.impl.v8;
import kg.e3;
import kg.g3;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.Bread;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;

/* JADX INFO: loaded from: classes4.dex */
public final class d0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final u f29107a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f29108b = (int) g3.f26654b3.t(true);

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ ng.e f29110b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Bread f29111c;

        public a(ng.e eVar, Bread bread) {
            this.f29110b = eVar;
            this.f29111c = bread;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                PlayerActivity.B(d0.this.f29107a.f29189a, 0, null, this.f29110b, this.f29111c, 7, 0L, false, 96);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public d0(u uVar) {
        this.f29107a = uVar;
    }

    public static void c(d0 d0Var, ng.h hVar, long j) {
        u uVar = d0Var.f29107a;
        ng.e eVar = uVar.f29190b;
        Bread bread = uVar.f29193e;
        PlayerLayerOverlayView playerLayerOverlayView = uVar.f29189a.f33406t;
        if (playerLayerOverlayView == null) {
            playerLayerOverlayView = null;
        }
        playerLayerOverlayView.a(null);
        cc.n nVar = g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        c0 c0Var = new c0(d0Var, eVar, hVar, bread, j);
        if (jLongValue <= 0) {
            ((Handler) g0.f588c.getValue()).post(c0Var);
        } else {
            ((Handler) g0.f588c.getValue()).postDelayed(c0Var, jLongValue);
        }
    }

    public static void e(d0 d0Var, ng.e eVar, int i10) {
        u uVar = d0Var.f29107a;
        if ((i10 & 1) != 0) {
            eVar = uVar.f29190b;
        }
        d0Var.d(eVar, uVar.f29193e);
    }

    public final void a(String str) {
        u uVar;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred), (pc.a) null, 6);
        u uVar2 = this.f29107a;
        sh.h.h(hVar, uVar2.f29190b.displayName(), null, 2);
        sh.h.h(hVar, str, null, 2);
        hVar.f32809f = "\n";
        r0.b bVar2 = r0.f995a;
        ng.e eVar = uVar2.f29190b;
        int i10 = 7;
        if (r0.f995a.f998a.isEmpty() || r0.f995a.f998a.get(eVar) == null) {
            uVar = uVar2;
        } else {
            uVar = uVar2;
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_another_media_source), null, null, false, false, null, 398, null, null, null, null, false, null, null, false, new m2(this, i10), 65470);
        }
        Integer num = 15;
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.retry), uVar.f29190b.f29045c, null, false, false, null, 2103, null, null, null, null, false, null, new ag.a0((long) (num.doubleValue() * 1000)), false, new eg.a(this, 5), 49084);
        sh.h.d(hVar, e3.f26563i.k(), null, null, false, false, null, 471, null, null, null, null, false, null, null, false, new u1(this, 7), 65470);
        sh.h.d(hVar, v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec_details), ")"), null, null, false, false, null, 1040, null, null, null, null, false, null, null, false, new y0(this, 8), 65470);
        sh.h.d(hVar, e3.P.k(), null, null, false, false, null, 1635, null, null, null, null, false, null, null, false, new l5(this, 9), 65470);
        sh.h.d(hVar, e3.O.k(), null, null, false, false, null, 1633, null, null, null, null, false, null, null, false, new a1(this, 8), 65470);
        hVar.g(uVar.f29189a);
    }

    public final void b(Integer num) {
        u uVar = this.f29107a;
        if (num != null) {
            uVar.f29189a.J = num.intValue();
        } else {
            uVar.f29189a.J++;
        }
    }

    public final void d(ng.e eVar, Bread bread) {
        PlayerLayerOverlayView playerLayerOverlayView = this.f29107a.f29189a.f33406t;
        if (playerLayerOverlayView == null) {
            playerLayerOverlayView = null;
        }
        playerLayerOverlayView.a(null);
        cc.n nVar = g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        a aVar = new a(eVar, bread);
        if (jLongValue <= 0) {
            ((Handler) g0.f588c.getValue()).post(aVar);
        } else {
            ((Handler) g0.f588c.getValue()).postDelayed(aVar, jLongValue);
        }
    }
}
