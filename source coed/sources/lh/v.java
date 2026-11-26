package lh;

import ag.g0;
import ah.e2;
import ah.p2;
import ah.x2;
import android.os.Handler;
import android.view.SurfaceView;
import android.widget.FrameLayout;
import android.widget.VideoView;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.constant.cz;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Map;
import kg.g3;
import og.i0;
import sh.x0;
import sh.z0;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.SafeVideoView;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class v {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PlayerActivity f27973a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final nh.u f27974b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final FrameLayout f27975c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f27976d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public tg.h f27977e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public SurfaceView f27978f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f27979g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public WeakReference<ng.e> f27980h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f27981i;

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ ng.e f27983b;

        public a(ng.e eVar) {
            this.f27983b = eVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            v vVar = v.this;
            ng.e eVar = this.f27983b;
            try {
                v.a(vVar);
                vVar.f27980h = new WeakReference<>(eVar);
                HashMap<String, String> map = studio.scillarium.ottnavigator.a.f33449b;
                studio.scillarium.ottnavigator.a.f33455h = new WeakReference<>(eVar);
                String[] strArr = xa.k.f36809a;
                og.b0.a(ah.a.f(208537842089984L, strArr), ah.a.f(208589381697536L, strArr), "start");
                tg.h hVar = vVar.f27977e;
                if (hVar != null) {
                    hVar.f34466f = new b(vVar, eVar);
                    hVar.h(false);
                }
                e2.f761a.getClass();
                p2 p2Var = e2.f764d;
                String str = eVar.f29043a;
                p2Var.getClass();
                cg.k.l(am.bq, str);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class b implements pc.a<cc.o<? extends String, ? extends ng.e, ? extends fg.c>> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ ng.e f27984a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ v f27985b;

        public b(v vVar, ng.e eVar) {
            this.f27984a = eVar;
            this.f27985b = vVar;
        }

        @Override // pc.a
        public final Object invoke() {
            og.a0 a0Var = og.a0.f29882a;
            ng.e eVar = this.f27984a;
            og.m mVarA = og.a0.a(eVar);
            String strF = mVarA != null ? mVarA.f(eVar) : null;
            if (strF != null) {
                v vVar = this.f27985b;
                if (!vVar.f27976d && g3.S1.p() == 0) {
                    boolean z10 = m1.f35931a;
                    PlayerActivity playerActivity = vVar.f27973a;
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    m1.B(playerActivity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_codec_if_no_playback), 1500);
                }
                vVar.f27976d = true;
            }
            if (strF == null) {
                return null;
            }
            return new cc.o(strF, eVar, null);
        }
    }

    public v(nh.u uVar, PlayerActivity playerActivity) {
        this.f27973a = playerActivity;
        this.f27974b = uVar;
        FrameLayout frameLayout = (FrameLayout) playerActivity.findViewById(R.id.player_pip_layer);
        frameLayout.setVisibility(8);
        this.f27975c = frameLayout;
    }

    public static final void a(v vVar) {
        tg.h hVarA;
        FrameLayout frameLayout = vVar.f27975c;
        PlayerActivity playerActivity = vVar.f27973a;
        if (vVar.c()) {
            return;
        }
        int iP = g3.S1.p();
        if (iP == 0) {
            iP = g3.f26698k0.p();
        }
        if (iP == 0) {
            cc.n nVar = vh.p.f35950a;
            iP = !vh.p.k() ? 1 : 0;
        }
        if (iP == 3 && !hg.b.b()) {
            iP = 1;
        }
        if (iP == 1) {
            vVar.f27979g = false;
            hVarA = tg.h.a.a(playerActivity);
        } else if (iP == 3) {
            vVar.f27979g = false;
            hVarA = new tg.f(playerActivity);
        } else if (iP == 5 || iP != 6) {
            vVar.f27979g = true;
            hVarA = new tg.e(playerActivity);
        } else {
            vVar.f27979g = false;
            hVarA = new tg.a(playerActivity);
        }
        hVarA.a();
        SurfaceView safeVideoView = vVar.f27979g ? new SafeVideoView(playerActivity, null, 6) : new SurfaceView(playerActivity);
        vVar.f27977e = hVarA;
        vVar.f27978f = safeVideoView;
        vVar.f();
        frameLayout.setVisibility(0);
        safeVideoView.setClickable(false);
        safeVideoView.setFocusable(false);
        safeVideoView.setEnabled(false);
        safeVideoView.setZOrderMediaOverlay(true);
        frameLayout.addView(safeVideoView);
        if (vVar.f27979g) {
            hVarA.f34464d = (VideoView) safeVideoView;
        } else {
            hVarA.f34463c = safeVideoView;
        }
    }

    public final ng.e b() {
        WeakReference<ng.e> weakReference;
        if (c() && (weakReference = this.f27980h) != null) {
            return weakReference.get();
        }
        return null;
    }

    public final boolean c() {
        return this.f27975c.getVisibility() == 0;
    }

    public final void d(z0 z0Var) {
        String string;
        String strY = g3.T1.y(true);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_pip_place), new dh.h(z0Var, 5), 4);
        g3.f26686i.getClass();
        for (Map.Entry entry : ((Map) g3.f26715n.getValue()).entrySet()) {
            int iIntValue = ((Number) entry.getValue()).intValue();
            if (iIntValue == 0) {
                string = "";
            } else {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                string = studio.scillarium.ottnavigator.b.a.a().getString(iIntValue);
            }
            sh.h.d(hVar, string, null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(strY, entry.getKey())), kotlin.jvm.internal.l.a(strY, entry.getKey()), null, null, false, new u(entry, this, z0Var, 0), 62462);
        }
        hVar.g(this.f27973a);
    }

    public final void e(x0 x0Var) {
        String strY = g3.U1.y(true);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_pip_size), new ch.f(x0Var, 6), 4);
        g3.f26686i.getClass();
        for (Map.Entry entry : ((Map) g3.f26721o.getValue()).entrySet()) {
            sh.h.d(hVar, (CharSequence) entry.getValue(), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(strY, entry.getKey())), kotlin.jvm.internal.l.a(strY, entry.getKey()), null, null, false, new x2(entry, this, x0Var, 2), 62462);
        }
        hVar.g(this.f27973a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void f() {
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.f27975c.getLayoutParams();
        String strY = g3.T1.y(true);
        int i10 = 8388661;
        if (strY != null) {
            int iHashCode = strY.hashCode();
            if (iHashCode != 3137) {
                if (iHashCode != 3146) {
                    if (iHashCode != 3152) {
                        if (iHashCode != 3177) {
                            if (iHashCode != 3183) {
                                if (iHashCode != 3695) {
                                    if (iHashCode != 3704) {
                                        if (iHashCode == 3710) {
                                            strY.equals(cz.f14672a);
                                        }
                                    } else if (strY.equals("tl")) {
                                        i10 = 8388659;
                                    }
                                } else if (strY.equals("tc")) {
                                    i10 = 49;
                                }
                            } else if (strY.equals("cr")) {
                                i10 = 8388629;
                            }
                        } else if (strY.equals("cl")) {
                            i10 = 8388627;
                        }
                    } else if (strY.equals("br")) {
                        i10 = 8388693;
                    }
                } else if (strY.equals("bl")) {
                    i10 = 8388691;
                }
            } else if (strY.equals("bc")) {
                i10 = 81;
            }
        }
        layoutParams.gravity = i10;
        double dT = ((double) ((int) g3.U1.t(true))) * 0.01d;
        boolean z10 = m1.f35931a;
        cc.j jVarV = m1.v(this.f27973a);
        int iIntValue = ((Number) jVarV.f5588a).intValue();
        int iIntValue2 = ((Number) jVarV.f5589b).intValue();
        layoutParams.width = (int) (((double) iIntValue) * dT);
        layoutParams.height = (int) (((double) iIntValue2) * dT);
        SurfaceView surfaceView = this.f27978f;
        if (surfaceView != null) {
            FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(layoutParams.width, layoutParams.height);
            layoutParams2.gravity = 49;
            surfaceView.setLayoutParams(layoutParams2);
        }
    }

    public final void g(ng.e eVar) {
        cc.n nVar = g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        a aVar = new a(eVar);
        if (jLongValue <= 0) {
            ((Handler) g0.f588c.getValue()).post(aVar);
        } else {
            ((Handler) g0.f588c.getValue()).postDelayed(aVar, jLongValue);
        }
    }

    public final void h() {
        if (c()) {
            tg.h hVar = this.f27977e;
            if (hVar != null) {
                hVar.j();
            }
            SurfaceView surfaceView = this.f27978f;
            FrameLayout frameLayout = this.f27975c;
            frameLayout.removeView(surfaceView);
            tg.h hVar2 = this.f27977e;
            if (hVar2 != null) {
                hVar2.f34463c = null;
            }
            frameLayout.setVisibility(8);
            e2.f761a.getClass();
            e2.f764d.getClass();
            cg.k.l(am.bq, "");
            tg.h hVar3 = this.f27977e;
            if (hVar3 != null) {
                hVar3.b();
            }
            this.f27977e = null;
            this.f27978f = null;
        }
    }

    public final void i() {
        WeakReference<ng.e> weakReference;
        ng.e eVar;
        if (!c() || (weakReference = this.f27980h) == null || (eVar = weakReference.get()) == null) {
            return;
        }
        nh.u uVar = this.f27974b;
        if (!uVar.g() || eVar.equals(uVar.f29190b)) {
            return;
        }
        tg.h hVar = this.f27977e;
        if (hVar != null && hVar.k()) {
            h();
        }
        g(uVar.f29190b);
        PlayerActivity.B(this.f27973a, 0, null, eVar, null, 0, 0L, false, 112);
    }

    public final void j() {
        if (c()) {
            this.f27981i = !this.f27981i;
            i0 i0Var = this.f27973a.f33405s;
            if (i0Var == null) {
                i0Var = null;
            }
            i0Var.J();
            tg.h hVar = this.f27977e;
            if (hVar != null) {
                hVar.l();
            }
        }
    }
}
