package nh;

import ag.g0;
import ah.d1;
import ah.e2;
import ah.p2;
import ah.r2;
import ah.u3;
import ah.v0;
import ah.x3;
import android.app.Activity;
import android.content.Intent;
import android.os.Handler;
import android.view.SurfaceView;
import android.widget.FrameLayout;
import com.google.android.exoplayer.text.SubtitleLayout;
import com.google.android.exoplayer2.ui.SubtitleView;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import java.lang.ref.WeakReference;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import jg.y0;
import kg.e3;
import kg.g3;
import og.i0;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.Bread;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;
import studio.scillarium.ottnavigator.ui.views.SafeVideoView;
import studio.scillarium.ottnavigator.ui.views.SubtitleOverlayContainer;

/* JADX INFO: loaded from: classes4.dex */
public final class u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PlayerActivity f29189a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ng.e f29190b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f29191c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ng.h f29192d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Bread f29193e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f29194f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f29195g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f29196h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public cc.j<ng.e, Bread> f29197i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ng.h f29198k;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public e.a f29200m;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f29202o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Integer f29203p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public PlayerLayerOverlayView.a f29204q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f29205r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f29206s;
    public int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f29208v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public int f29209w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public xg.b f29210x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public i0.b f29211y;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public h f29199l = new h(null);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public double f29201n = 1.0d;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public List<? extends ng.h> f29207t = dc.u.f21755a;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final cc.n f29212z = new cc.n(new r2(this, 6));

    public static final class a {
        /* JADX WARN: Code duplicated, block: B:57:0x015e  */
        /* JADX WARN: Code duplicated, block: B:78:0x01c1  */
        /* JADX WARN: Code duplicated, block: B:80:0x01cd  */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r2v0, types: [pc.a] */
        /* JADX WARN: Type inference failed for: r2v2, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r2v23 */
        /* JADX WARN: Type inference failed for: r2v24 */
        /* JADX WARN: Type inference failed for: r5v8, types: [java.util.Map] */
        public static void a(final Activity activity, final int i10, final ng.e eVar, ng.h hVar, final Bread bread, long j, Map map, boolean z10, boolean z11, int i11, int i12) {
            long j10;
            og.a0.a aVarL;
            cc.j jVar;
            long jLongValue;
            s sVar;
            ag.z<String, String> zVar;
            og.m mVarA;
            Integer num;
            ?? D = 0;
            D = 0;
            final ng.h hVar2 = (i12 & 8) != 0 ? null : hVar;
            final long j11 = (i12 & 32) != 0 ? 0L : j;
            final Map map2 = (i12 & 64) != 0 ? null : map;
            final boolean z12 = (i12 & 128) != 0 ? false : z10;
            final boolean z13 = (i12 & 256) != 0 ? false : z11;
            int i13 = (i12 & 512) != 0 ? 0 : i11;
            if (activity == null || activity.isFinishing()) {
                return;
            }
            cc.n nVar = g0.f588c;
            if (eVar.u()) {
                x3.d(activity, 1, true, new pc.a() { // from class: nh.p
                    @Override // pc.a
                    public final Object invoke() {
                        u.a.a(activity, i10, eVar, hVar2, bread, j11, map2, z12, z13, 0, 512);
                        return cc.r.f5602a;
                    }
                });
                return;
            }
            if (z13 || (mVarA = og.a0.a(eVar)) == null || (num = mVarA.a().f30066b) == null) {
                j10 = 0;
            } else {
                j10 = 0;
                long j12 = 1000;
                if (uc.j.w(((int) ((System.currentTimeMillis() + g0.f586a) / j12)) / 2, (int) ((System.currentTimeMillis() + g0.f586a) / j12)).a(num.intValue())) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    sh.h hVar3 = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_reports_sub_expired), (pc.a) D, 6);
                    sh.h.h(hVar3, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_stream_not_reachable_no_resource), null, 2);
                    Integer num2 = 20;
                    sh.h.d(hVar3, studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_ignore), null, null, false, false, null, null, null, null, null, null, false, null, new ag.a0((long) (num2.doubleValue() * 1000)), false, new pc.a() { // from class: nh.q
                        @Override // pc.a
                        public final Object invoke() {
                            u.a.a(activity, i10, eVar, hVar2, bread, j11, map2, z12, true, 0, 512);
                            return cc.r.f5602a;
                        }
                    }, 49150);
                    sh.h.d(hVar3, studio.scillarium.ottnavigator.b.a.a().getString(R.string.reload_data), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new y0(3, mVarA, activity), 65534);
                    hVar3.g(activity);
                    return;
                }
            }
            CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
            ng.c cVarG = bread.G();
            if (cVarG == null) {
                cVarG = eVar.f29048f;
            }
            d1.d(eVar, cVarG, hVar2);
            if (eVar.a("ext") == null) {
                if (g3.f26693j1.l(true)) {
                    g3.f26686i.getClass();
                    ?? G = g3.a.g();
                    aVarL = og.a0.l(eVar);
                    if (aVarL != null) {
                        D = zVar.d("cdc");
                    }
                    jVar = (cc.j) G.get(D);
                    if (jVar != null) {
                        Integer num3 = -1;
                        jLongValue = num3.longValue();
                        sVar = new s(activity, i10, eVar, hVar2, bread, j11, i13, map2, z12);
                        if (jLongValue <= j10) {
                            ((Handler) g0.f588c.getValue()).post(sVar);
                            return;
                        } else {
                            ((Handler) g0.f588c.getValue()).postDelayed(sVar, jLongValue);
                            return;
                        }
                    }
                    Integer num4 = -1;
                    jLongValue = num4.longValue();
                    sVar = new s(activity, i10, eVar, hVar2, bread, j11, i13, map2, z12);
                    if (jLongValue <= j10) {
                        ((Handler) g0.f588c.getValue()).post(sVar);
                        return;
                    } else {
                        ((Handler) g0.f588c.getValue()).postDelayed(sVar, jLongValue);
                        return;
                    }
                }
                e2.f761a.getClass();
                e2.f764d.getClass();
                if (p2.e(eVar) != 4) {
                    g3.f26686i.getClass();
                    ?? G2 = g3.a.g();
                    aVarL = og.a0.l(eVar);
                    if (aVarL != null && (zVar = aVarL.f29897m) != null) {
                        D = zVar.d("cdc");
                    }
                    jVar = (cc.j) G2.get(D);
                    if ((jVar != null || ((Number) jVar.f5588a).intValue() != 4) && g3.f26698k0.p() != 4) {
                        Integer num5 = -1;
                        jLongValue = num5.longValue();
                        sVar = new s(activity, i10, eVar, hVar2, bread, j11, i13, map2, z12);
                        if (jLongValue <= j10) {
                            ((Handler) g0.f588c.getValue()).post(sVar);
                            return;
                        } else {
                            ((Handler) g0.f588c.getValue()).postDelayed(sVar, jLongValue);
                            return;
                        }
                    }
                }
            }
            e2.f(e2.f761a, new r(hVar2, eVar, i10 == 0, activity));
            if (z12) {
                activity.finish();
            }
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Activity f29213a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final FrameLayout f29214b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public WeakReference<SurfaceView> f29215c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public WeakReference<SurfaceView> f29216d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final SubtitleView f29217e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public WeakReference<SurfaceView> f29218f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public SafeVideoView f29219g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public SubtitleLayout f29220h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final cc.n f29221i = new cc.n(new u3(this, 6));

        public b(Activity activity) {
            this.f29213a = activity;
            this.f29214b = (FrameLayout) activity.findViewById(R.id.player_surface_holder);
            this.f29217e = (SubtitleView) activity.findViewById(R.id.video_exo_subtitles);
        }

        public final SubtitleOverlayContainer a() {
            return (SubtitleOverlayContainer) this.f29221i.getValue();
        }

        public final SurfaceView b() {
            SurfaceView surfaceView;
            WeakReference<SurfaceView> weakReference = this.f29215c;
            if (weakReference != null && (surfaceView = weakReference.get()) != null) {
                return surfaceView;
            }
            SurfaceView surfaceView2 = new SurfaceView(this.f29213a);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
            layoutParams.gravity = 17;
            cc.r rVar = cc.r.f5602a;
            this.f29214b.addView(surfaceView2, layoutParams);
            this.f29215c = new WeakReference<>(surfaceView2);
            return surfaceView2;
        }

        public final void c() {
            SurfaceView surfaceView;
            SurfaceView surfaceView2;
            WeakReference<SurfaceView> weakReference = this.f29216d;
            FrameLayout frameLayout = this.f29214b;
            if (weakReference != null && (surfaceView2 = weakReference.get()) != null) {
                frameLayout.removeView(surfaceView2);
            }
            this.f29216d = null;
            WeakReference<SurfaceView> weakReference2 = this.f29218f;
            if (weakReference2 != null && (surfaceView = weakReference2.get()) != null) {
                frameLayout.removeView(surfaceView);
            }
            this.f29218f = null;
        }
    }

    public u(PlayerActivity playerActivity, ng.e eVar) {
        this.f29189a = playerActivity;
        this.f29190b = eVar;
    }

    public final PlayerActivity a() {
        return this.f29189a;
    }

    public final ng.e b() {
        return this.f29190b;
    }

    public final long c() {
        if (this.f29191c == 1) {
            ng.h hVar = this.f29192d;
            if (hVar != null) {
                return hVar.p();
            }
            return 0L;
        }
        i0.b bVar = this.f29211y;
        if (bVar != null) {
            return bVar.f30023a;
        }
        return 0L;
    }

    public final String d(long j) {
        if (this.f29191c == 1) {
            og.a0 a0Var = og.a0.f29882a;
            og.m mVarA = og.a0.a(this.f29190b);
            if (mVarA != null) {
                return mVarA.m(this.f29190b, this.f29192d, (int) (j / 1000));
            }
            return null;
        }
        og.a0 a0Var2 = og.a0.f29882a;
        og.m mVarA2 = og.a0.a(this.f29190b);
        if (mVarA2 != null) {
            return mVarA2.f(this.f29190b);
        }
        return null;
    }

    public final boolean e() {
        return this.f29191c == 1;
    }

    public final boolean f() {
        i0.b bVar = this.f29211y;
        if (bVar == null) {
            return true;
        }
        i0 i0Var = this.f29189a.f33405s;
        if (i0Var == null) {
            i0Var = null;
        }
        return i0Var.h() >= bVar.f30023a - ((long) 15000);
    }

    public final boolean g() {
        return this.f29191c == 0;
    }

    public final boolean h() {
        return this.f29191c == 0 && !this.f29190b.f29052k && this.f29211y != null && g3.C1.l(true);
    }

    public final boolean i(long j) {
        ng.h hVar;
        if (!g()) {
            return false;
        }
        ng.h hVar2 = this.f29192d;
        if (hVar2 != null && this.f29198k != null) {
            cc.n nVar = g0.f588c;
            if (hVar2.p() + hVar2.u() >= System.currentTimeMillis() + g0.f586a && ((!hVar2.x() || j % ((long) 10) != 9) && ((hVar = this.f29198k) == null || !hVar.x() || j % ((long) 100) != 29))) {
                return false;
            }
        }
        return true;
    }

    public final boolean j(e3 e3Var) {
        l lVar = this.f29189a.H;
        if (lVar == null) {
            lVar = null;
        }
        return lVar.e(e3Var, null);
    }

    public final boolean k(int i10, ng.e eVar, ng.h hVar, Bread bread, int i11, long j) {
        if (g() && !this.f29190b.equals(eVar) && (i11 & 4) != 4) {
            this.f29197i = new cc.j(this.f29190b, this.f29193e);
        }
        boolean z10 = this.j == 2 || i10 != this.f29191c || (i10 != 1 ? !eVar.equals(this.f29190b) : !(eVar.equals(this.f29190b) && hVar != null && hVar.equals(this.f29192d) && ((long) hVar.f29066c) == ((long) this.f29192d.f29066c)));
        int i12 = this.j;
        if (i12 == 1) {
            this.j = 0;
        } else if (i12 == 2) {
            this.j = 1;
        } else if (i12 == 3) {
            this.j = 2;
        }
        if (i10 == 1 && this.f29191c == 1 && eVar.equals(this.f29190b) && hVar != null && hVar.equals(this.f29192d) && hVar.f29066c == this.f29192d.f29066c) {
            cc.n nVar = g0.f588c;
            z10 = (System.currentTimeMillis() + g0.f586a) - this.f29196h < 1000;
        }
        if (bread == null && eVar.equals(this.f29190b)) {
            bread = this.f29193e;
        }
        this.f29191c = i10;
        this.f29190b = eVar;
        this.f29192d = hVar;
        this.f29198k = null;
        this.f29194f = j;
        this.f29193e = bread;
        this.f29195g = i11;
        cc.n nVar2 = g0.f588c;
        this.f29196h = System.currentTimeMillis() + g0.f586a;
        this.f29202o = false;
        this.f29204q = null;
        this.f29207t = dc.u.f21755a;
        this.u = 0;
        this.f29208v = 0;
        this.f29209w = 0;
        this.f29211y = null;
        if (z10) {
            this.f29199l = new h(hVar != null ? hVar.A() : null);
            this.f29210x = null;
            ((b) this.f29212z.getValue()).a().a();
        }
        return z10;
    }

    public final boolean l(Intent intent, ng.e eVar) {
        ng.e eVarH;
        this.j = 3;
        if (eVar == null) {
            e2.f761a.getClass();
            eVarH = ah.i0.h(e2.f765e, intent.getStringExtra(LocalChannelInfo.KEY_CHANNEL));
            if (eVarH == null) {
                return false;
            }
        } else {
            eVarH = eVar;
        }
        this.f29190b = eVarH;
        this.f29192d = (ng.h) intent.getSerializableExtra("show");
        this.f29198k = null;
        this.f29193e = (Bread) intent.getParcelableExtra("bread");
        Boolean bool = (Boolean) intent.getSerializableExtra("mode");
        this.f29191c = (bool != null ? !bool.booleanValue() : this.f29192d != null) ? 1 : 0;
        k(this.f29191c, this.f29190b, this.f29192d, this.f29193e, intent.getIntExtra("flags", 0), ((long) intent.getIntExtra("shift", 0)) * 1000);
        return true;
    }

    public final fg.c m(boolean z10) {
        ng.h hVarU = this.f29192d;
        ng.e eVar = this.f29190b;
        if (g() && hVarU == null) {
            e2.f761a.getClass();
            hVarU = ah.i0.u(e2.f765e, this.f29190b, false, 0L, 4);
        }
        if (hVarU == null || hVarU.x()) {
            if (!z10 || hVarU == null) {
                return null;
            }
            return hVarU.A();
        }
        fg.c cVar = hVarU.f29073k;
        if (cVar != null) {
            return cVar;
        }
        e2.f761a.getClass();
        v0 v0Var = e2.f766f;
        long jU = hVarU.u();
        v0Var.getClass();
        fg.c cVarF = v0.f(jU, eVar);
        hVarU.f29073k = cVarF;
        return cVarF;
    }
}
