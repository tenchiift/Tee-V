package tg;

import ag.g0;
import ag.h0;
import android.content.Context;
import android.os.Handler;
import android.view.SurfaceView;
import android.view.View;
import android.widget.VideoView;
import c5.c1;
import c5.d1;
import c5.f1;
import c5.g1;
import c5.n1;
import c5.q1;
import c5.t0;
import c5.u0;
import cc.n;
import cc.o;
import cc.r;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.metadata.icy.IcyInfo;
import com.google.android.exoplayer2.metadata.id3.Id3Frame;
import com.google.android.exoplayer2.metadata.id3.TextInformationFrame;
import com.google.android.exoplayer2.source.TrackGroup;
import com.google.android.exoplayer2.source.TrackGroupArray;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import com.unity3d.services.core.device.MimeTypes;
import e7.q;
import java.lang.ref.WeakReference;
import java.util.List;
import kotlin.jvm.internal.l;
import pg.p;
import sh.j2;

/* JADX INFO: loaded from: classes4.dex */
public final class b extends h {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f34446h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public n1 f34447i;
    public String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public WeakReference<ng.e> f34448k;

    public final class a implements g1.d {
        public a() {
        }

        @Override // e7.j
        public final /* synthetic */ void A(int i10, int i11) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void C(TrackGroupArray trackGroupArray, b7.g gVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void E(int i10) {
        }

        @Override // g5.b
        public final /* synthetic */ void F(g5.a aVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void H(d1 d1Var) {
        }

        @Override // e7.j
        public final /* synthetic */ void I(q qVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void J(boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void L(int i10, boolean z10) {
        }

        @Override // e5.f
        public final /* synthetic */ void M(float f10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void P(int i10, g1.e eVar, g1.e eVar2) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void R(t0 t0Var, int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void S(int i10, boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void V(d1 d1Var) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void Z(boolean z10) {
        }

        @Override // e5.f
        public final /* synthetic */ void a(boolean z10) {
        }

        @Override // e7.j
        public final /* synthetic */ void b(int i10, float f10, int i11, int i12) {
        }

        @Override // e7.j
        public final void c() {
            pc.a<r> aVar = b.this.f34462b;
            if (aVar != null) {
                aVar.invoke();
            }
        }

        @Override // r6.j
        public final /* synthetic */ void e(List list) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void f() {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void g(int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void h(boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void i(g1 g1Var, g1.c cVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void j(List list) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void k(u0 u0Var) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void m(f1 f1Var) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void n(int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void p(boolean z10) {
        }

        @Override // y5.c
        public final void r(Metadata metadata) {
            String strE;
            j2 j2Var = b.this.f34467g;
            if (j2Var == null) {
                return;
            }
            int length = metadata.f9548a.length;
            for (int i10 = 0; i10 < length; i10++) {
                Metadata.Entry entry = metadata.f9548a[i10];
                if (entry instanceof IcyInfo) {
                    String strE2 = h0.E(((IcyInfo) entry).f9585b);
                    if (strE2 != null) {
                        j2Var.invoke(strE2);
                    }
                } else if ((entry instanceof Id3Frame) && (entry instanceof TextInformationFrame)) {
                    TextInformationFrame textInformationFrame = (TextInformationFrame) entry;
                    if (l.a(textInformationFrame.f9610a, "TIT2") && (strE = h0.E(textInformationFrame.f9622c)) != null) {
                        j2Var.invoke(strE);
                    }
                }
            }
        }

        @Override // c5.g1.b
        public final /* synthetic */ void t(int i10) {
        }

        @Override // g5.b
        public final /* synthetic */ void u(int i10, boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void w(g1.a aVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void x(q1 q1Var, int i10) {
        }
    }

    /* JADX INFO: renamed from: tg.b$b, reason: collision with other inner class name */
    public static final class C0366b extends pg.e.b {

        /* JADX INFO: renamed from: tg.b$b$a */
        public static final class a implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ WeakReference f34451a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ b f34452b;

            public a(WeakReference weakReference, b bVar) {
                this.f34451a = weakReference;
                this.f34452b = bVar;
            }

            @Override // java.lang.Runnable
            public final void run() {
                View view;
                b bVar = this.f34452b;
                try {
                    WeakReference weakReference = this.f34451a;
                    if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                        n1 n1Var = bVar.f34447i;
                        if (n1Var != null) {
                            n nVar = p.f31064a;
                            Context context = bVar.f34461a;
                            String str = bVar.j;
                            WeakReference<ng.e> weakReference2 = bVar.f34448k;
                            n1Var.a0(p.a(context, str, "ts", weakReference2 != null ? weakReference2.get() : null, null, null, null, null, ct.f14579i));
                        }
                        n1 n1Var2 = bVar.f34447i;
                        if (n1Var2 != null) {
                            n1Var2.j();
                        }
                        n1 n1Var3 = bVar.f34447i;
                        if (n1Var3 != null) {
                            n1Var3.m(true);
                        }
                    }
                } catch (Exception e10) {
                    g0.b(e10, null);
                }
            }
        }

        public C0366b() {
        }

        @Override // pg.e.b
        public final void a(Exception exc, Throwable th2) {
            String message;
            n nVar = g0.f588c;
            b bVar = b.this;
            n1 n1Var = bVar.f34447i;
            if (n1Var != null) {
                n1Var.D(false);
            }
            if (!(exc instanceof c1) || (message = exc.getMessage()) == null || !xc.n.y(message, "EXTM3U", false)) {
                bVar.h(true);
                return;
            }
            Integer num = 500;
            long jLongValue = num.longValue();
            SurfaceView surfaceView = bVar.f34463c;
            a aVar = new a(surfaceView != null ? new WeakReference(surfaceView) : null, bVar);
            if (jLongValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(aVar);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(aVar, jLongValue);
            }
        }
    }

    public b(Context context, boolean z10) {
        super(context);
        this.f34446h = z10;
    }

    @Override // tg.h
    public final void a() {
        if (this.f34447i == null) {
            n1 n1Var = pg.e.a(this.f34461a, null, this.f34446h, null, false, 48).f31012a;
            this.f34447i = n1Var;
            n1Var.d(new a());
            n1 n1Var2 = this.f34447i;
            if (n1Var2 != null) {
                n1Var2.f5150d.T(new C0366b());
            }
        }
    }

    @Override // tg.h
    public final void b() {
        this.f34447i = null;
    }

    @Override // tg.h
    public final Integer c() {
        TrackGroupArray trackGroupArrayR;
        String str;
        n1 n1Var = this.f34447i;
        if (n1Var == null || (trackGroupArrayR = n1Var.r()) == null) {
            return null;
        }
        int i10 = trackGroupArrayR.f9692a;
        int i11 = 0;
        for (int i12 = 0; i12 < i10; i12++) {
            TrackGroup trackGroup = trackGroupArrayR.f9693b[i12];
            int i13 = trackGroup.f9688a;
            if (i13 > 0 && (str = trackGroup.f9689b[0].f9425l) != null && xc.l.w(str, MimeTypes.BASE_TYPE_AUDIO, false)) {
                i11 += i13;
            }
        }
        return Integer.valueOf(i11);
    }

    @Override // tg.h
    public final void d() {
        n1 n1Var = this.f34447i;
        if (n1Var != null) {
            n1Var.D(false);
        }
        n1 n1Var2 = this.f34447i;
        if (n1Var2 != null) {
            n1Var2.X();
        }
    }

    @Override // tg.h
    public final void e() {
        n1 n1Var = this.f34447i;
        if (n1Var != null) {
            n1Var.m(false);
        }
    }

    @Override // tg.h
    public final void f() {
        n1 n1Var = this.f34447i;
        if (n1Var != null) {
            n1Var.m(true);
        }
    }

    @Override // tg.h
    public final o<Integer, Integer, Double> g() {
        Format format;
        n1 n1Var = this.f34447i;
        if (n1Var == null || (format = n1Var.f5164s) == null) {
            return null;
        }
        Integer numValueOf = Integer.valueOf(format.f9430q);
        Integer numValueOf2 = Integer.valueOf(format.f9431r);
        float f10 = format.f9432s;
        return new o(numValueOf, numValueOf2, f10 > 20.0f ? Double.valueOf(f10) : null);
    }

    @Override // tg.h
    public final void i(String str, ng.e eVar) {
        n1 n1Var;
        n nVar = g0.f588c;
        VideoView videoView = this.f34464d;
        if (videoView != null) {
            videoView.setVisibility(8);
        }
        this.j = str;
        this.f34448k = eVar != null ? new WeakReference<>(eVar) : null;
        n1 n1Var2 = this.f34447i;
        if (n1Var2 != null) {
            n1Var2.D(false);
        }
        n1 n1Var3 = this.f34447i;
        if (n1Var3 != null) {
            n1Var3.U();
        }
        n1 n1Var4 = this.f34447i;
        if (n1Var4 != null) {
            n1Var4.f0(this.f34463c);
        }
        if (this.f34465e && (n1Var = this.f34447i) != null) {
            n1Var.g0(0.0f);
        }
        n1 n1Var5 = this.f34447i;
        if (n1Var5 != null) {
            n nVar2 = p.f31064a;
            n1Var5.a0(p.a(this.f34461a, str, aw.f3do, eVar, null, null, null, null, ct.f14579i));
        }
        n1 n1Var6 = this.f34447i;
        if (n1Var6 != null) {
            n1Var6.j();
        }
        n1 n1Var7 = this.f34447i;
        if (n1Var7 != null) {
            n1Var7.m(true);
        }
    }

    @Override // tg.h
    public final void j() {
        n1 n1Var = this.f34447i;
        if (n1Var != null) {
            n1Var.D(false);
        }
    }

    @Override // tg.h
    public final boolean k() {
        return true;
    }

    @Override // tg.h
    public final void l() {
        n1 n1Var = this.f34447i;
        if (n1Var == null) {
            return;
        }
        if (n1Var.D <= 0.0f) {
            n1Var.g0(1.0f);
        } else {
            n1Var.g0(0.0f);
        }
    }

    @Override // tg.h
    public final void m(float f10) {
        n1 n1Var = this.f34447i;
        if (n1Var != null) {
            n1Var.g0(f10);
        }
    }
}
