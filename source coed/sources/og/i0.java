package og;

import ah.e2;
import ah.p1;
import ah.p2;
import android.os.Handler;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.widget.FrameLayout;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kg.f3;
import kg.g3;
import og.i0.d;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.Bread;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;
import studio.scillarium.ottnavigator.ui.views.SafeVideoView;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public abstract class i0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final nh.u f29996a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final FrameLayout f29997b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final SurfaceView f29998c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final SurfaceHolder f29999d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public double f30000e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public double f30001f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f30002g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f30003h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f30004i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f30005k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f30006l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public String f30007m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f30008n = 3;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public volatile boolean f30009o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f30010p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Long f30011q;

    public static final class a {

        /* JADX INFO: renamed from: og.i0$a$a, reason: collision with other inner class name */
        public static final class RunnableC0296a implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ kotlin.jvm.internal.a0 f30012a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ nh.u f30013b;

            public RunnableC0296a(kotlin.jvm.internal.a0 a0Var, nh.u uVar) {
                this.f30012a = a0Var;
                this.f30013b = uVar;
            }

            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    T t10 = this.f30012a.f27018a;
                    i0 i0Var = (i0) t10;
                    i0 i0Var2 = (i0) t10;
                    nh.u uVar = this.f30013b;
                    cc.n nVar = pg.p.f31064a;
                    pg.p.f31068e = null;
                    cc.n nVar2 = ag.g0.f588c;
                    if (i0Var2 != null) {
                        i0Var2.H();
                        i0Var2.x();
                    }
                    i0Var.o();
                    i0Var.K(uVar);
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
            }
        }

        public static final class b implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ ng.e f30014a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ nh.u f30015b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ int f30016c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final /* synthetic */ pc.l f30017d;

            public b(ng.e eVar, nh.u uVar, int i10, pc.l lVar) {
                this.f30014a = eVar;
                this.f30015b = uVar;
                this.f30016c = i10;
                this.f30017d = lVar;
            }

            /* JADX WARN: Type inference failed for: r1v4, types: [T, zg.c] */
            @Override // java.lang.Runnable
            public final void run() {
                nh.u uVar = this.f30015b;
                try {
                    if (this.f30014a.equals(uVar.f29190b)) {
                        e eVar = new e(uVar, this.f30017d);
                        int i10 = this.f30016c;
                        if (i10 == 1) {
                            b0.a("switch_codec", fv.f15036e, "exo");
                            eVar.invoke(new pg.m(uVar));
                            return;
                        }
                        if (i10 == 5) {
                            b0.a("switch_codec", fv.f15036e, "system");
                            eVar.invoke(new pg.w(uVar));
                            return;
                        }
                        if (i10 != 6) {
                            b0.a("switch_codec", fv.f15036e, "vlc");
                            kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                            cc.n nVar = hg.b.f24012a;
                            if (hg.b.f24017f != null) {
                                eVar.invoke(new zg.c(uVar, d.f30020a));
                                return;
                            } else {
                                a0Var.f27018a = new zg.c(uVar, new c(eVar, a0Var));
                                return;
                            }
                        }
                        b0.a("switch_codec", fv.f15036e, "exo1");
                        FrameLayout frameLayout = ((nh.u.b) uVar.f29212z.getValue()).f29214b;
                        cc.n nVar2 = uVar.f29212z;
                        rg.g gVar = new rg.g(uVar, frameLayout, ((nh.u.b) nVar2.getValue()).b());
                        nh.u.b bVar = (nh.u.b) nVar2.getValue();
                        bVar.c();
                        SafeVideoView safeVideoView = bVar.f29219g;
                        if (safeVideoView != null) {
                            safeVideoView.setVisibility(8);
                        }
                        bVar.f29217e.setVisibility(8);
                        gVar.f32189t = ((nh.u.b) nVar2.getValue()).f29220h;
                        eVar.invoke(gVar);
                    }
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
            }
        }

        public static final class c implements pc.a<cc.r> {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ e f30018a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ kotlin.jvm.internal.a0<i0> f30019b;

            public c(e eVar, kotlin.jvm.internal.a0 a0Var) {
                this.f30018a = eVar;
                this.f30019b = a0Var;
            }

            @Override // pc.a
            public final Object invoke() {
                cc.n nVar = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                j0 j0Var = new j0(this.f30018a, this.f30019b);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(j0Var);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(j0Var, jLongValue);
                }
                return cc.r.f5602a;
            }
        }

        public static final class d implements pc.a<cc.r> {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final d f30020a = new d();

            @Override // pc.a
            public final /* bridge */ /* synthetic */ Object invoke() {
                return cc.r.f5602a;
            }
        }

        public static final class e implements pc.l<i0, cc.r> {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ nh.u f30021a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ pc.l<i0, cc.r> f30022b;

            /* JADX WARN: Multi-variable type inference failed */
            public e(nh.u uVar, pc.l<? super i0, cc.r> lVar) {
                this.f30021a = uVar;
                this.f30022b = lVar;
            }

            @Override // pc.l
            public final Object invoke(Object obj) {
                i0 i0Var = (i0) obj;
                i0Var.o();
                this.f30021a.f29189a.f33405s = i0Var;
                this.f30022b.invoke(i0Var);
                return cc.r.f5602a;
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r1v2, types: [T, zg.c] */
        /* JADX WARN: Type inference failed for: r9v1, types: [T, og.i0] */
        public static i0 a(nh.u uVar, i0 i0Var) {
            int iE;
            String str;
            ag.z<String, String> zVar;
            int i10 = 0;
            if (g3.f26693j1.l(true)) {
                iE = 0;
            } else {
                e2.f761a.getClass();
                p2 p2Var = e2.f764d;
                ng.e eVar = uVar.f29190b;
                p2Var.getClass();
                iE = p2.e(eVar);
            }
            if (iE == 4) {
                iE = 0;
            }
            if (iE == 0) {
                g3.f26686i.getClass();
                Map mapG = g3.a.g();
                a0 a0Var = a0.f29882a;
                a0.a aVarL = a0.l(uVar.f29190b);
                cc.j jVar = (cc.j) mapG.get((aVarL == null || (zVar = aVarL.f29897m) == null) ? null : zVar.d("cdc"));
                if (jVar != null && (iE = ((Number) jVar.f5588a).intValue()) == 4) {
                    iE = 0;
                }
            }
            if (iE == 0) {
                iE = g3.f26698k0.p();
            }
            if (iE == 0 && (str = uVar.f29190b.f29049g) != null && xc.l.w(str, "rtsp", false)) {
                iE = 3;
            }
            if (iE == 3 && !hg.b.b()) {
                iE = 1;
            }
            cc.n nVar = ag.g0.f588c;
            if (iE == 1) {
                b0.a("use_codec", fv.f15036e, "exo");
                i0 i0VarD = d(uVar, i0Var instanceof pg.m ? (pg.m) i0Var : null);
                if (i0VarD != null) {
                    return i0VarD;
                }
                pg.m mVar = new pg.m(uVar);
                b(mVar, i0Var, uVar);
                return mVar;
            }
            if (iE == 3) {
                b0.a("use_codec", fv.f15036e, "vlc");
                cc.n nVar2 = hg.b.f24012a;
                if (hg.b.f24017f != null) {
                    i0 i0VarD2 = d(uVar, i0Var instanceof zg.c ? (zg.c) i0Var : null);
                    if (i0VarD2 != null) {
                        return i0VarD2;
                    }
                    zg.c cVar = new zg.c(uVar, new ag.d0(12));
                    b(cVar, i0Var, uVar);
                    return cVar;
                }
                kotlin.jvm.internal.a0 a0Var2 = new kotlin.jvm.internal.a0();
                ?? D = d(uVar, i0Var instanceof zg.c ? (zg.c) i0Var : null);
                a0Var2.f27018a = D;
                if (D == 0) {
                    a0Var2.f27018a = new zg.c(uVar, new h0(i10, a0Var2, uVar));
                }
                return (i0) a0Var2.f27018a;
            }
            if (iE == 5) {
                b0.a("use_codec", fv.f15036e, "system");
                i0 i0VarD3 = d(uVar, i0Var instanceof pg.w ? (pg.w) i0Var : null);
                if (i0VarD3 != null) {
                    return i0VarD3;
                }
                pg.w wVar = new pg.w(uVar);
                b(wVar, i0Var, uVar);
                return wVar;
            }
            if (iE != 6) {
                b0.a("use_codec", fv.f15036e, "default");
                i0 i0VarD4 = d(uVar, i0Var instanceof pg.m ? (pg.m) i0Var : null);
                if (i0VarD4 != null) {
                    return i0VarD4;
                }
                pg.m mVar2 = new pg.m(uVar);
                b(mVar2, i0Var, uVar);
                return mVar2;
            }
            b0.a("use_codec", fv.f15036e, "exo1");
            i0 i0VarD5 = d(uVar, i0Var instanceof rg.g ? (rg.g) i0Var : null);
            i0 i0Var2 = i0VarD5;
            if (i0VarD5 == null) {
                FrameLayout frameLayout = ((nh.u.b) uVar.f29212z.getValue()).f29214b;
                cc.n nVar3 = uVar.f29212z;
                rg.g gVar = new rg.g(uVar, frameLayout, ((nh.u.b) nVar3.getValue()).b());
                nh.u.b bVar = (nh.u.b) nVar3.getValue();
                bVar.c();
                SafeVideoView safeVideoView = bVar.f29219g;
                if (safeVideoView != null) {
                    safeVideoView.setVisibility(8);
                }
                bVar.f29217e.setVisibility(8);
                gVar.f32189t = ((nh.u.b) nVar3.getValue()).f29220h;
                b(gVar, i0Var, uVar);
                i0Var2 = gVar;
            }
            return i0Var2;
        }

        public static void b(i0 i0Var, i0 i0Var2, nh.u uVar) {
            cc.n nVar = pg.p.f31064a;
            pg.p.f31068e = null;
            cc.n nVar2 = ag.g0.f588c;
            if (i0Var2 != null) {
                i0Var2.H();
                i0Var2.x();
            }
            i0Var.o();
            i0Var.K(uVar);
        }

        public static void c(int i10, nh.u uVar, pc.l lVar) {
            ng.e eVar = uVar.f29190b;
            i0 i0Var = uVar.f29189a.f33405s;
            if (i0Var == null) {
                i0Var = null;
            }
            i0Var.H();
            i0 i0Var2 = uVar.f29189a.f33405s;
            (i0Var2 != null ? i0Var2 : null).x();
            cc.n nVar = ag.g0.f588c;
            Integer num = 250;
            long jLongValue = num.longValue();
            b bVar = new b(eVar, uVar, i10, lVar);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(bVar);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar, jLongValue);
            }
        }

        public static i0 d(nh.u uVar, i0 i0Var) {
            cc.n nVar = pg.p.f31064a;
            pg.p.f31068e = null;
            if (i0Var == null || !i0Var.K(uVar)) {
                return null;
            }
            return i0Var;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f30023a;

        public b(long j) {
            this.f30023a = j;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof b) && this.f30023a == ((b) obj).f30023a;
        }

        public final int hashCode() {
            long j = this.f30023a;
            return (int) (j ^ (j >>> 32));
        }

        public final String toString() {
            return androidx.appcompat.app.s.e("DvrWindow(durationMs=", this.f30023a, ")");
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final c f30024a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final c f30025b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final c f30026c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final c f30027d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final /* synthetic */ c[] f30028e;

        static {
            c cVar = new c("Idle", 0);
            f30024a = cVar;
            c cVar2 = new c("Buffering", 1);
            f30025b = cVar2;
            c cVar3 = new c("Ready", 2);
            f30026c = cVar3;
            c cVar4 = new c("Ended", 3);
            f30027d = cVar4;
            f30028e = new c[]{cVar, cVar2, cVar3, cVar4};
        }

        public c() {
            throw null;
        }

        public static c valueOf(String str) {
            return (c) Enum.valueOf(c.class, str);
        }

        public static c[] values() {
            return (c[]) f30028e.clone();
        }
    }

    public static final class d implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ long f30030b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f30031c;

        public d(long j, String str) {
            this.f30030b = j;
            this.f30031c = str;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                cc.n nVar = ag.g0.f588c;
                i0 i0Var = i0.this;
                nh.u uVar = i0Var.f29996a;
                uVar.f29194f = this.f30030b;
                uVar.f29202o = false;
                i0Var.B(this.f30031c);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public i0(nh.u uVar, FrameLayout frameLayout, SurfaceView surfaceView) {
        this.f29996a = uVar;
        this.f29997b = frameLayout;
        this.f29998c = surfaceView;
        surfaceView.setVisibility(0);
        SurfaceHolder holder = surfaceView.getHolder();
        this.f29999d = holder;
        holder.setKeepScreenOn(true);
        boolean z10 = m1.f35931a;
        cc.j jVarV = m1.v(uVar.f29189a);
        this.f30000e = ((Number) jVarV.f5588a).intValue();
        this.f30001f = ((Number) jVarV.f5589b).intValue();
    }

    public static qg.d D(i0 i0Var, List list, int i10) {
        boolean z10 = (i10 & 2) == 0;
        boolean z11 = (i10 & 4) == 0;
        i0Var.getClass();
        if (list.size() > 1) {
            Collection collectionS = z10 ? g3.s(g3.f26768w1, ',') : z11 ? g3.s(g3.f26774x1, ',') : dc.u.f21755a;
            String strB = vh.z.b(null);
            String iSO3Language = vh.z.f36031a;
            if (iSO3Language == null) {
                try {
                    iSO3Language = Locale.getDefault().getISO3Language();
                } catch (Exception unused) {
                    iSO3Language = Locale.ENGLISH.getISO3Language();
                }
                vh.z.f36031a = iSO3Language;
            }
            ArrayList arrayListL0 = dc.s.l0(dc.k.v(new String[]{strB, iSO3Language}), collectionS);
            ArrayList arrayList = new ArrayList(list.size());
            p1 p1Var = new p1(arrayList, 5);
            int size = arrayListL0.size();
            int i11 = 0;
            while (i11 < size) {
                Object obj = arrayListL0.get(i11);
                i11++;
                String str = (String) obj;
                ArrayList arrayList2 = new ArrayList();
                for (Object obj2 : list) {
                    qg.d dVar = (qg.d) obj2;
                    if (kotlin.jvm.internal.l.a(dVar.f31818c, str) || kotlin.jvm.internal.l.a(dVar.f31819d, str)) {
                        arrayList2.add(obj2);
                    }
                }
                arrayList.addAll(arrayList2);
            }
            qg.d dVar2 = (qg.d) p1Var.invoke();
            if (dVar2 != null) {
                return dVar2;
            }
            int size2 = arrayListL0.size();
            int i12 = 0;
            while (i12 < size2) {
                Object obj3 = arrayListL0.get(i12);
                i12++;
                String str2 = (String) obj3;
                ArrayList arrayList3 = new ArrayList();
                for (Object obj4 : list) {
                    if (xc.l.w(((qg.d) obj4).f31817b, str2, false)) {
                        arrayList3.add(obj4);
                    }
                }
                arrayList.addAll(arrayList3);
            }
            qg.d dVar3 = (qg.d) p1Var.invoke();
            if (dVar3 != null) {
                return dVar3;
            }
        }
        return null;
    }

    public abstract void A(long j);

    public abstract void B(String str);

    public final void C(final long j) {
        if (!j()) {
            A(j);
        } else {
            this.f29996a.f29202o = true;
            e2.f(e2.f761a, new pc.a() { // from class: og.f0
                @Override // pc.a
                public final Object invoke() {
                    i0 i0Var = this.f29933a;
                    nh.u uVar = i0Var.f29996a;
                    long j10 = j;
                    String strD = uVar.d(j10);
                    if (strD == null) {
                        i0Var.f29996a.f29202o = false;
                    } else {
                        cc.n nVar = ag.g0.f588c;
                        Integer num = -1;
                        long jLongValue = num.longValue();
                        i0.d dVar = i0Var.new d(j10, strD);
                        if (jLongValue <= 0) {
                            ((Handler) ag.g0.f588c.getValue()).post(dVar);
                        } else {
                            ((Handler) ag.g0.f588c.getValue()).postDelayed(dVar, jLongValue);
                        }
                    }
                    return cc.r.f5602a;
                }
            });
        }
    }

    public void E(int i10, int i11) {
    }

    public void F(long j) {
    }

    public void G(double d10) {
    }

    public abstract void H();

    public qg.a I() {
        return new qg.a(null, null, null, null, null, null, null, 1023);
    }

    public void J() {
    }

    public abstract boolean K(nh.u uVar);

    public final void a() {
        int i10 = this.f30002g;
        int i11 = this.f30003h;
        int i12 = this.f30004i;
        int i13 = this.j;
        rh.m.a(i10, i11, i12, i13, ((double) (this.f30005k * i12)) / ((double) (this.f30006l * i13)), this.f30000e, this.f30001f, this.f30008n, new com.unity3d.services.core.configuration.b(this, 2), this.f29998c, this.f29997b);
    }

    public abstract void b();

    public abstract void c();

    public long d() {
        return 0L;
    }

    public abstract int e();

    public abstract long f();

    public abstract double g();

    public long h() {
        return 0L;
    }

    public b i() {
        return null;
    }

    public final boolean j() {
        a0 a0Var = a0.f29882a;
        m mVarA = a0.a(this.f29996a.f29190b);
        if (mVarA == null || mVarA.b()) {
            return g3.f26705l1.l(true);
        }
        return false;
    }

    public double k() {
        return 1.0d;
    }

    public List<qg.d> l(int i10) {
        return dc.u.f21755a;
    }

    public abstract c m();

    public boolean n() {
        return this instanceof zg.c;
    }

    public final void o() {
        cc.n nVar = ag.g0.f588c;
        if (this.f30009o) {
            return;
        }
        this.f30009o = true;
        b();
    }

    public boolean p() {
        return this instanceof zg.c;
    }

    public abstract boolean q();

    public abstract boolean r();

    public abstract void s();

    public abstract void t();

    /* JADX WARN: Code duplicated, block: B:104:0x01e1  */
    /* JADX WARN: Code duplicated, block: B:105:0x01e6  */
    /* JADX WARN: Code duplicated, block: B:111:0x01f7  */
    /* JADX WARN: Code duplicated, block: B:113:0x01fd  */
    /* JADX WARN: Code duplicated, block: B:120:0x021c  */
    /* JADX WARN: Code duplicated, block: B:122:0x021f  */
    /* JADX WARN: Code duplicated, block: B:123:0x0228  */
    /* JADX WARN: Code duplicated, block: B:125:0x0230  */
    /* JADX WARN: Code duplicated, block: B:128:0x0241  */
    /* JADX WARN: Code duplicated, block: B:130:0x024e  */
    /* JADX WARN: Code duplicated, block: B:131:0x0257  */
    /* JADX WARN: Code duplicated, block: B:134:0x0264  */
    /* JADX WARN: Code duplicated, block: B:136:0x0268  */
    /* JADX WARN: Code duplicated, block: B:138:0x026c  */
    /* JADX WARN: Code duplicated, block: B:141:0x0272  */
    /* JADX WARN: Code duplicated, block: B:145:0x0280  */
    /* JADX WARN: Code duplicated, block: B:148:0x0289  */
    /* JADX WARN: Code duplicated, block: B:149:0x028e  */
    /* JADX WARN: Code duplicated, block: B:152:0x0297  */
    /* JADX WARN: Code duplicated, block: B:153:0x029c  */
    /* JADX WARN: Code duplicated, block: B:155:0x02a4  */
    /* JADX WARN: Code duplicated, block: B:156:0x02a6  */
    /* JADX WARN: Code duplicated, block: B:167:0x02cc  */
    /* JADX WARN: Code duplicated, block: B:169:0x02dd  */
    /* JADX WARN: Code duplicated, block: B:171:0x02f6  */
    /* JADX WARN: Code duplicated, block: B:172:0x0302  */
    /* JADX WARN: Code duplicated, block: B:197:0x012d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:203:0x01dd A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:204:0x01f3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:205:0x01f1 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:207:0x01bc A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:208:0x01bc A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:209:0x02bf A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:212:0x023b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:26:0x006e  */
    /* JADX WARN: Code duplicated, block: B:28:0x0076  */
    /* JADX WARN: Code duplicated, block: B:40:0x00a5  */
    /* JADX WARN: Code duplicated, block: B:42:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:60:0x0104  */
    /* JADX WARN: Code duplicated, block: B:62:0x010a  */
    /* JADX WARN: Code duplicated, block: B:67:0x0120  */
    /* JADX WARN: Code duplicated, block: B:73:0x0133  */
    /* JADX WARN: Code duplicated, block: B:89:0x018c  */
    /* JADX WARN: Code duplicated, block: B:91:0x0198  */
    /* JADX WARN: Code duplicated, block: B:93:0x01a0  */
    /* JADX WARN: Code duplicated, block: B:96:0x01c2  */
    /* JADX WARN: Code duplicated, block: B:98:0x01cd  */
    /* JADX WARN: Code duplicated, block: B:99:0x01d2  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r12v3, types: [java.lang.Object, java.util.Map] */
    public final void u(boolean z10) {
        String strE;
        String strC;
        ArrayList arrayList;
        long jDoubleValue;
        l0 l0Var;
        cc.o<Integer, Integer, Float> oVar;
        int iIntValue;
        String strD;
        int iHashCode;
        boolean zEquals;
        Integer numN;
        qg.d dVar;
        int iIntValue2;
        String str;
        String str2;
        Iterator it;
        Object obj;
        Object next;
        qg.d dVar2;
        cc.o<Integer, Integer, Float> oVar2;
        Integer num;
        cc.o<Integer, Integer, Float> oVar3;
        Integer num2;
        qg.d dVarD;
        Iterator<T> it2;
        Object next2;
        String strA;
        qg.d dVarD2;
        Integer numN2;
        Integer num3;
        cc.n nVar = ag.g0.f588c;
        if (!this.f30010p) {
            this.f30010p = true;
            v();
        }
        if (z10) {
            nh.u uVar = this.f29996a;
            ah.m1 m1VarQ = uVar.f29190b.q();
            if (p() && (num3 = m1VarQ.f895c) != null) {
                F(num3.intValue());
            }
            List<qg.d> listL = l(1);
            if (listL.size() > 1) {
                ng.e eVar = uVar.f29190b;
                List listO = ag.h0.o(listL, eVar, false);
                Integer num4 = m1VarQ.f896d;
                if (num4 != null) {
                    int iIntValue3 = num4.intValue();
                    List list = listO;
                    if ((list instanceof Collection) && list.isEmpty()) {
                        strA = eVar.a("at");
                        if (strA != null) {
                            dVarD2 = D(this, listO, 4);
                            if (dVarD2 != null) {
                                cc.n nVar2 = ag.g0.f588c;
                                E(1, dVarD2.f31816a);
                            }
                        } else {
                            dVarD2 = D(this, listO, 4);
                            if (dVarD2 != null) {
                                cc.n nVar3 = ag.g0.f588c;
                                E(1, dVarD2.f31816a);
                            }
                        }
                    } else {
                        Iterator it3 = list.iterator();
                        while (true) {
                            if (!it3.hasNext()) {
                                strA = eVar.a("at");
                                if (strA != null || (numN2 = xc.k.n(10, strA)) == null) {
                                    dVarD2 = D(this, listO, 4);
                                    if (dVarD2 != null) {
                                        cc.n nVar4 = ag.g0.f588c;
                                        E(1, dVarD2.f31816a);
                                    }
                                } else {
                                    int iIntValue4 = numN2.intValue();
                                    if (1 > iIntValue4 || iIntValue4 > listL.size()) {
                                        numN2 = null;
                                    }
                                    if (numN2 != null) {
                                        qg.d dVar3 = listL.get(numN2.intValue() - 1);
                                        if (listO.contains(dVar3)) {
                                            cc.n nVar5 = ag.g0.f588c;
                                            E(1, dVar3.f31816a);
                                        } else {
                                            dVarD2 = D(this, listO, 4);
                                            if (dVarD2 != null) {
                                                cc.n nVar6 = ag.g0.f588c;
                                                E(1, dVarD2.f31816a);
                                            }
                                        }
                                    } else {
                                        dVarD2 = D(this, listO, 4);
                                        if (dVarD2 != null) {
                                            cc.n nVar7 = ag.g0.f588c;
                                            E(1, dVarD2.f31816a);
                                        }
                                    }
                                }
                            } else if (((qg.d) it3.next()).f31816a == iIntValue3) {
                                E(1, iIntValue3);
                            }
                        }
                    }
                } else {
                    strA = eVar.a("at");
                    if (strA != null) {
                        dVarD2 = D(this, listO, 4);
                        if (dVarD2 != null) {
                            cc.n nVar8 = ag.g0.f588c;
                            E(1, dVarD2.f31816a);
                        }
                    } else {
                        dVarD2 = D(this, listO, 4);
                        if (dVarD2 != null) {
                            cc.n nVar9 = ag.g0.f588c;
                            E(1, dVarD2.f31816a);
                        }
                    }
                }
            }
            uVar.f29208v = listL.size();
            List<qg.d> listL2 = l(3);
            if (!listL2.isEmpty() && ((int) g3.P3.t(true)) >= 0) {
                Integer num5 = m1VarQ.f898f;
                if (num5 != null) {
                    int iIntValue5 = num5.intValue();
                    cc.n nVar10 = ag.g0.f588c;
                    List<qg.d> list2 = listL2;
                    if ((list2 instanceof Collection) && list2.isEmpty()) {
                        dVarD = D(this, listL2, 2);
                        if (dVarD == null) {
                            it2 = listL2.iterator();
                            do {
                                if (!it2.hasNext()) {
                                    next2 = null;
                                    break;
                                }
                                next2 = it2.next();
                            } while (((qg.d) next2).f31816a == -1);
                            dVarD = (qg.d) next2;
                        }
                        if (dVarD != null) {
                            cc.n nVar11 = ag.g0.f588c;
                            E(3, dVarD.f31816a);
                        }
                    } else {
                        Iterator<T> it4 = list2.iterator();
                        while (true) {
                            if (!it4.hasNext()) {
                                dVarD = D(this, listL2, 2);
                                if (dVarD == null && ((int) g3.P3.t(true)) >= 1) {
                                    it2 = listL2.iterator();
                                    do {
                                        if (!it2.hasNext()) {
                                            next2 = null;
                                            break;
                                        }
                                        next2 = it2.next();
                                    } while (((qg.d) next2).f31816a == -1);
                                    dVarD = (qg.d) next2;
                                }
                                if (dVarD != null) {
                                    cc.n nVar12 = ag.g0.f588c;
                                    E(3, dVarD.f31816a);
                                }
                            } else if (((qg.d) it4.next()).f31816a == iIntValue5) {
                                E(3, iIntValue5);
                            }
                        }
                    }
                } else {
                    dVarD = D(this, listL2, 2);
                    if (dVarD == null) {
                        it2 = listL2.iterator();
                        do {
                            if (!it2.hasNext()) {
                                next2 = null;
                                break;
                            }
                            next2 = it2.next();
                        } while (((qg.d) next2).f31816a == -1);
                        dVarD = (qg.d) next2;
                    }
                    if (dVarD != null) {
                        cc.n nVar13 = ag.g0.f588c;
                        E(3, dVarD.f31816a);
                    }
                }
            }
            uVar.u = listL2.size();
            List<qg.d> listL3 = l(2);
            if (listL3.size() > 1) {
                ng.e eVar2 = uVar.f29190b;
                List listO2 = ag.h0.o(listL3, eVar2, true);
                Integer num6 = (Integer) m1VarQ.u.get("vtrk");
                if (num6 != null) {
                    int iIntValue6 = num6.intValue();
                    cc.n nVar14 = ag.g0.f588c;
                    List list3 = listO2;
                    if ((list3 instanceof Collection) && list3.isEmpty()) {
                        strE = ag.h0.E(eVar2.a("vt"));
                        if (strE == null) {
                            strC = f3.f26611f0.c();
                            if (strC != null) {
                                arrayList = new ArrayList();
                                for (Object obj2 : listO2) {
                                    int[] iArr = qg.b.f31812a;
                                    oVar = ((qg.d) obj2).f31820e;
                                    if (oVar != null) {
                                        iIntValue = ((Number) oVar.f5599b).intValue();
                                    } else {
                                        iIntValue = 0;
                                    }
                                    strD = qg.b.d(iIntValue);
                                    iHashCode = strC.hashCode();
                                    if (iHashCode != 1719) {
                                        if (iHashCode != 3324) {
                                            if (iHashCode != 3665) {
                                                if (iHashCode != 101346) {
                                                    zEquals = false;
                                                } else {
                                                    zEquals = strD.equals("fhd");
                                                }
                                            } else if (strC.equals("sd")) {
                                                zEquals = strD.equals("sd");
                                            } else {
                                                zEquals = false;
                                            }
                                        } else if (strC.equals("hd")) {
                                            zEquals = strD.equals("hd");
                                        } else {
                                            zEquals = false;
                                        }
                                    } else if (strC.equals("4k")) {
                                        zEquals = true;
                                    } else {
                                        zEquals = false;
                                    }
                                    if (zEquals) {
                                        arrayList.add(obj2);
                                    }
                                }
                                cc.n nVar15 = ag.g0.f588c;
                                if (!arrayList.isEmpty()) {
                                    E(2, ((qg.d) dc.s.b0(arrayList)).f31816a);
                                    if (arrayList.size() > 1) {
                                        Integer num7 = 1;
                                        jDoubleValue = (long) (num7.doubleValue() * 1000);
                                        l0Var = new l0(this, arrayList, m1VarQ);
                                        if (jDoubleValue <= 0) {
                                            ((Handler) ag.g0.f588c.getValue()).post(l0Var);
                                        } else {
                                            ((Handler) ag.g0.f588c.getValue()).postDelayed(l0Var, jDoubleValue);
                                        }
                                    }
                                }
                            }
                        } else {
                            if (xc.n.z(strE, 'x')) {
                                List listW = xc.n.W(strE, new char[]{'x'}, 6);
                                str = (String) listW.get(0);
                                str2 = (String) listW.get(1);
                                it = listO2.iterator();
                                while (true) {
                                    if (!it.hasNext()) {
                                        obj = null;
                                        break;
                                    }
                                    next = it.next();
                                    dVar2 = (qg.d) next;
                                    oVar2 = dVar2.f31820e;
                                    if (oVar2 != null) {
                                        num = (Integer) oVar2.f5598a;
                                    } else {
                                        num = null;
                                    }
                                    if (kotlin.jvm.internal.l.a(num, xc.k.n(10, str))) {
                                        oVar3 = dVar2.f31820e;
                                        if (oVar3 != null) {
                                            num2 = (Integer) oVar3.f5599b;
                                        } else {
                                            num2 = null;
                                        }
                                        if (kotlin.jvm.internal.l.a(num2, xc.k.n(10, str2))) {
                                            obj = next;
                                            break;
                                        }
                                    }
                                }
                                dVar = (qg.d) obj;
                            } else {
                                numN = xc.k.n(10, strE);
                                if (numN != null) {
                                    dVar = null;
                                } else {
                                    dVar = null;
                                }
                            }
                            if (dVar != null) {
                                cc.n nVar16 = ag.g0.f588c;
                                E(2, dVar.f31816a);
                            } else {
                                strC = f3.f26611f0.c();
                                if (strC != null) {
                                    arrayList = new ArrayList();
                                    while (r7.hasNext()) {
                                        int[] iArr2 = qg.b.f31812a;
                                        oVar = ((qg.d) obj2).f31820e;
                                        if (oVar != null) {
                                            iIntValue = ((Number) oVar.f5599b).intValue();
                                        } else {
                                            iIntValue = 0;
                                        }
                                        strD = qg.b.d(iIntValue);
                                        iHashCode = strC.hashCode();
                                        if (iHashCode != 1719) {
                                            if (iHashCode != 3324) {
                                                if (iHashCode != 3665) {
                                                    if (iHashCode != 101346) {
                                                        zEquals = false;
                                                    } else {
                                                        zEquals = strD.equals("fhd");
                                                    }
                                                } else if (strC.equals("sd")) {
                                                    zEquals = false;
                                                } else {
                                                    zEquals = strD.equals("sd");
                                                }
                                            } else if (strC.equals("hd")) {
                                                zEquals = false;
                                            } else {
                                                zEquals = strD.equals("hd");
                                            }
                                        } else if (strC.equals("4k")) {
                                            zEquals = false;
                                        } else {
                                            zEquals = true;
                                        }
                                        if (zEquals) {
                                            arrayList.add(obj2);
                                        }
                                    }
                                    cc.n nVar17 = ag.g0.f588c;
                                    if (!arrayList.isEmpty()) {
                                        E(2, ((qg.d) dc.s.b0(arrayList)).f31816a);
                                        if (arrayList.size() > 1) {
                                            Integer num8 = 1;
                                            jDoubleValue = (long) (num8.doubleValue() * 1000);
                                            l0Var = new l0(this, arrayList, m1VarQ);
                                            if (jDoubleValue <= 0) {
                                                ((Handler) ag.g0.f588c.getValue()).post(l0Var);
                                            } else {
                                                ((Handler) ag.g0.f588c.getValue()).postDelayed(l0Var, jDoubleValue);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        Iterator it5 = list3.iterator();
                        while (true) {
                            if (!it5.hasNext()) {
                                strE = ag.h0.E(eVar2.a("vt"));
                                if (strE == null) {
                                    strC = f3.f26611f0.c();
                                    if (strC != null) {
                                        arrayList = new ArrayList();
                                        while (r7.hasNext()) {
                                            int[] iArr3 = qg.b.f31812a;
                                            oVar = ((qg.d) obj2).f31820e;
                                            if (oVar != null) {
                                                iIntValue = ((Number) oVar.f5599b).intValue();
                                            } else {
                                                iIntValue = 0;
                                            }
                                            strD = qg.b.d(iIntValue);
                                            iHashCode = strC.hashCode();
                                            if (iHashCode != 1719) {
                                                if (iHashCode != 3324) {
                                                    if (iHashCode != 3665) {
                                                        if (iHashCode != 101346 && strC.equals("fhd")) {
                                                            zEquals = strD.equals("fhd");
                                                        } else {
                                                            zEquals = false;
                                                        }
                                                    } else if (strC.equals("sd")) {
                                                        zEquals = false;
                                                    } else {
                                                        zEquals = strD.equals("sd");
                                                    }
                                                } else if (strC.equals("hd")) {
                                                    zEquals = false;
                                                } else {
                                                    zEquals = strD.equals("hd");
                                                }
                                            } else if (strC.equals("4k") && (strD.equals("2k") || strD.equals("4k") || strD.equals("8k"))) {
                                                zEquals = true;
                                            } else {
                                                zEquals = false;
                                            }
                                            if (zEquals) {
                                                arrayList.add(obj2);
                                            }
                                        }
                                        cc.n nVar18 = ag.g0.f588c;
                                        if (!arrayList.isEmpty()) {
                                            E(2, ((qg.d) dc.s.b0(arrayList)).f31816a);
                                            if (arrayList.size() > 1) {
                                                Integer num9 = 1;
                                                jDoubleValue = (long) (num9.doubleValue() * 1000);
                                                l0Var = new l0(this, arrayList, m1VarQ);
                                                if (jDoubleValue <= 0) {
                                                    ((Handler) ag.g0.f588c.getValue()).post(l0Var);
                                                } else {
                                                    ((Handler) ag.g0.f588c.getValue()).postDelayed(l0Var, jDoubleValue);
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    if (xc.n.z(strE, 'x')) {
                                        List listW2 = xc.n.W(strE, new char[]{'x'}, 6);
                                        str = (String) listW2.get(0);
                                        str2 = (String) listW2.get(1);
                                        it = listO2.iterator();
                                        while (true) {
                                            if (!it.hasNext()) {
                                                obj = null;
                                                break;
                                            }
                                            next = it.next();
                                            dVar2 = (qg.d) next;
                                            oVar2 = dVar2.f31820e;
                                            if (oVar2 != null) {
                                                num = (Integer) oVar2.f5598a;
                                            } else {
                                                num = null;
                                            }
                                            if (kotlin.jvm.internal.l.a(num, xc.k.n(10, str))) {
                                                oVar3 = dVar2.f31820e;
                                                if (oVar3 != null) {
                                                    num2 = (Integer) oVar3.f5599b;
                                                } else {
                                                    num2 = null;
                                                }
                                                if (kotlin.jvm.internal.l.a(num2, xc.k.n(10, str2))) {
                                                    obj = next;
                                                    break;
                                                }
                                            }
                                        }
                                        dVar = (qg.d) obj;
                                    } else {
                                        numN = xc.k.n(10, strE);
                                        if (numN != null || 1 > (iIntValue2 = numN.intValue()) || iIntValue2 > listL3.size()) {
                                            dVar = null;
                                        } else {
                                            qg.d dVar4 = listL3.get(Integer.parseInt(strE) - 1);
                                            if (listO2.contains(dVar4)) {
                                                dVar = dVar4;
                                            } else {
                                                dVar = null;
                                            }
                                        }
                                    }
                                    if (dVar != null) {
                                        cc.n nVar19 = ag.g0.f588c;
                                        E(2, dVar.f31816a);
                                    } else {
                                        strC = f3.f26611f0.c();
                                        if (strC != null) {
                                            arrayList = new ArrayList();
                                            while (r7.hasNext()) {
                                                int[] iArr4 = qg.b.f31812a;
                                                oVar = ((qg.d) obj2).f31820e;
                                                if (oVar != null) {
                                                    iIntValue = ((Number) oVar.f5599b).intValue();
                                                } else {
                                                    iIntValue = 0;
                                                }
                                                strD = qg.b.d(iIntValue);
                                                iHashCode = strC.hashCode();
                                                if (iHashCode != 1719) {
                                                    if (iHashCode != 3324) {
                                                        if (iHashCode != 3665) {
                                                            if (iHashCode != 101346) {
                                                                zEquals = false;
                                                            } else {
                                                                zEquals = strD.equals("fhd");
                                                            }
                                                        } else if (strC.equals("sd")) {
                                                            zEquals = false;
                                                        } else {
                                                            zEquals = strD.equals("sd");
                                                        }
                                                    } else if (strC.equals("hd")) {
                                                        zEquals = false;
                                                    } else {
                                                        zEquals = strD.equals("hd");
                                                    }
                                                } else if (strC.equals("4k")) {
                                                    zEquals = false;
                                                } else {
                                                    zEquals = true;
                                                }
                                                if (zEquals) {
                                                    arrayList.add(obj2);
                                                }
                                            }
                                            cc.n nVar110 = ag.g0.f588c;
                                            if (!arrayList.isEmpty()) {
                                                E(2, ((qg.d) dc.s.b0(arrayList)).f31816a);
                                                if (arrayList.size() > 1) {
                                                    Integer num10 = 1;
                                                    jDoubleValue = (long) (num10.doubleValue() * 1000);
                                                    l0Var = new l0(this, arrayList, m1VarQ);
                                                    if (jDoubleValue <= 0) {
                                                        ((Handler) ag.g0.f588c.getValue()).post(l0Var);
                                                    } else {
                                                        ((Handler) ag.g0.f588c.getValue()).postDelayed(l0Var, jDoubleValue);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            } else if (((qg.d) it5.next()).f31816a == iIntValue6) {
                                E(2, iIntValue6);
                            }
                        }
                    }
                } else {
                    strE = ag.h0.E(eVar2.a("vt"));
                    if (strE == null) {
                        strC = f3.f26611f0.c();
                        if (strC != null) {
                            arrayList = new ArrayList();
                            while (r7.hasNext()) {
                                int[] iArr5 = qg.b.f31812a;
                                oVar = ((qg.d) obj2).f31820e;
                                if (oVar != null) {
                                    iIntValue = ((Number) oVar.f5599b).intValue();
                                } else {
                                    iIntValue = 0;
                                }
                                strD = qg.b.d(iIntValue);
                                iHashCode = strC.hashCode();
                                if (iHashCode != 1719) {
                                    if (iHashCode != 3324) {
                                        if (iHashCode != 3665) {
                                            if (iHashCode != 101346) {
                                                zEquals = false;
                                            } else {
                                                zEquals = strD.equals("fhd");
                                            }
                                        } else if (strC.equals("sd")) {
                                            zEquals = false;
                                        } else {
                                            zEquals = strD.equals("sd");
                                        }
                                    } else if (strC.equals("hd")) {
                                        zEquals = false;
                                    } else {
                                        zEquals = strD.equals("hd");
                                    }
                                } else if (strC.equals("4k")) {
                                    zEquals = false;
                                } else {
                                    zEquals = true;
                                }
                                if (zEquals) {
                                    arrayList.add(obj2);
                                }
                            }
                            cc.n nVar111 = ag.g0.f588c;
                            if (!arrayList.isEmpty()) {
                                E(2, ((qg.d) dc.s.b0(arrayList)).f31816a);
                                if (arrayList.size() > 1) {
                                    Integer num11 = 1;
                                    jDoubleValue = (long) (num11.doubleValue() * 1000);
                                    l0Var = new l0(this, arrayList, m1VarQ);
                                    if (jDoubleValue <= 0) {
                                        ((Handler) ag.g0.f588c.getValue()).post(l0Var);
                                    } else {
                                        ((Handler) ag.g0.f588c.getValue()).postDelayed(l0Var, jDoubleValue);
                                    }
                                }
                            }
                        }
                    } else {
                        if (xc.n.z(strE, 'x')) {
                            List listW3 = xc.n.W(strE, new char[]{'x'}, 6);
                            str = (String) listW3.get(0);
                            str2 = (String) listW3.get(1);
                            it = listO2.iterator();
                            while (true) {
                                if (!it.hasNext()) {
                                    obj = null;
                                    break;
                                }
                                next = it.next();
                                dVar2 = (qg.d) next;
                                oVar2 = dVar2.f31820e;
                                if (oVar2 != null) {
                                    num = (Integer) oVar2.f5598a;
                                } else {
                                    num = null;
                                }
                                if (kotlin.jvm.internal.l.a(num, xc.k.n(10, str))) {
                                    oVar3 = dVar2.f31820e;
                                    if (oVar3 != null) {
                                        num2 = (Integer) oVar3.f5599b;
                                    } else {
                                        num2 = null;
                                    }
                                    if (kotlin.jvm.internal.l.a(num2, xc.k.n(10, str2))) {
                                        obj = next;
                                        break;
                                    }
                                }
                            }
                            dVar = (qg.d) obj;
                        } else {
                            numN = xc.k.n(10, strE);
                            if (numN != null) {
                                dVar = null;
                            } else {
                                dVar = null;
                            }
                        }
                        if (dVar != null) {
                            cc.n nVar112 = ag.g0.f588c;
                            E(2, dVar.f31816a);
                        } else {
                            strC = f3.f26611f0.c();
                            if (strC != null) {
                                arrayList = new ArrayList();
                                while (r7.hasNext()) {
                                    int[] iArr6 = qg.b.f31812a;
                                    oVar = ((qg.d) obj2).f31820e;
                                    if (oVar != null) {
                                        iIntValue = ((Number) oVar.f5599b).intValue();
                                    } else {
                                        iIntValue = 0;
                                    }
                                    strD = qg.b.d(iIntValue);
                                    iHashCode = strC.hashCode();
                                    if (iHashCode != 1719) {
                                        if (iHashCode != 3324) {
                                            if (iHashCode != 3665) {
                                                if (iHashCode != 101346) {
                                                    zEquals = false;
                                                } else {
                                                    zEquals = strD.equals("fhd");
                                                }
                                            } else if (strC.equals("sd")) {
                                                zEquals = false;
                                            } else {
                                                zEquals = strD.equals("sd");
                                            }
                                        } else if (strC.equals("hd")) {
                                            zEquals = false;
                                        } else {
                                            zEquals = strD.equals("hd");
                                        }
                                    } else if (strC.equals("4k")) {
                                        zEquals = false;
                                    } else {
                                        zEquals = true;
                                    }
                                    if (zEquals) {
                                        arrayList.add(obj2);
                                    }
                                }
                                cc.n nVar113 = ag.g0.f588c;
                                if (!arrayList.isEmpty()) {
                                    E(2, ((qg.d) dc.s.b0(arrayList)).f31816a);
                                    if (arrayList.size() > 1) {
                                        Integer num12 = 1;
                                        jDoubleValue = (long) (num12.doubleValue() * 1000);
                                        l0Var = new l0(this, arrayList, m1VarQ);
                                        if (jDoubleValue <= 0) {
                                            ((Handler) ag.g0.f588c.getValue()).post(l0Var);
                                        } else {
                                            ((Handler) ag.g0.f588c.getValue()).postDelayed(l0Var, jDoubleValue);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            if (listL3.size() == 1) {
                qg.d dVar5 = (qg.d) dc.s.b0(listL3);
                List<Integer> list4 = nh.e.f29112a;
                PlayerActivity playerActivity = uVar.f29189a;
                nh.e.a aVar = uVar.f29200m;
                cc.o<Integer, Integer, Float> oVar4 = dVar5.f31820e;
                int iIntValue7 = oVar4 != null ? ((Number) oVar4.f5598a).intValue() : 0;
                cc.o<Integer, Integer, Float> oVar5 = dVar5.f31820e;
                int iIntValue8 = oVar5 != null ? ((Number) oVar5.f5599b).intValue() : 0;
                cc.o<Integer, Integer, Float> oVar6 = dVar5.f31820e;
                nh.e.c(playerActivity, aVar, iIntValue7, iIntValue8, oVar6 != null ? ((Number) oVar6.f5600c).floatValue() : 0.0d, uVar.f29190b.f29043a);
            }
            uVar.f29209w = listL3.size();
        }
    }

    public void v() {
    }

    public void w(boolean z10) {
        o();
        nh.u uVar = this.f29996a;
        boolean zE = uVar.e();
        PlayerActivity playerActivity = uVar.f29189a;
        if (!zE) {
            PlayerActivity.B(playerActivity, 0, null, uVar.f29190b, uVar.f29193e, 0, 0L, z10, 48);
            return;
        }
        ng.h hVar = uVar.f29192d;
        ng.e eVar = uVar.f29190b;
        Bread bread = uVar.f29193e;
        PlayerHud playerHud = playerActivity.f33407v;
        if (playerHud == null) {
            playerHud = null;
        }
        playerActivity.A(1, hVar, eVar, bread, uVar.f29195g, playerHud.getSeekBarMs(), z10);
    }

    public final void x() {
        cc.n nVar = ag.g0.f588c;
        if (this.f30009o) {
            this.f30009o = false;
            c();
        }
    }

    public abstract boolean y(String str);

    public void z(boolean z10) {
        if (z10) {
            cc.n nVar = ag.g0.f588c;
            this.f30011q = Long.valueOf(System.currentTimeMillis() + ag.g0.f586a);
        }
    }
}
