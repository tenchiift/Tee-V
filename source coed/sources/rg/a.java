package rg;

import android.media.MediaCodec;
import android.os.Handler;
import android.util.Log;
import android.util.Pair;
import android.view.Surface;
import c4.g0;
import c4.h0;
import c4.j;
import c4.l;
import c4.m;
import c4.r;
import c4.w;
import c4.y;
import com.google.android.exoplayer.MediaFormat;
import dc.u;
import e4.o;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import q4.p;

/* JADX INFO: loaded from: classes4.dex */
public final class a implements j, e4.h.b, p.a, a5.c, y.c, r.a, f4.b.a, u4.h, r4.a.InterfaceC0326a<List<? extends k7.c>> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f32140a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final pc.a<cc.r> f32141b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final l f32142c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f32143d = 1.0f;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Handler f32144e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final CopyOnWriteArrayList<InterfaceC0332a> f32145f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f32146g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f32147h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f32148i;
    public Surface j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public h0 f32149k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public h0 f32150l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public o f32151m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public o f32152n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public g.c f32153o;

    /* JADX INFO: renamed from: rg.a$a, reason: collision with other inner class name */
    public interface InterfaceC0332a {
        void a(int i10);

        void b(int i10, float f10, int i11);

        void c(Exception exc);
    }

    public interface b {
        void a(a aVar);

        void cancel();
    }

    public a(b bVar, pc.a<cc.r> aVar) {
        this.f32140a = bVar;
        this.f32141b = aVar;
        int[] iArr = qg.b.f31812a;
        l lVar = new l(qg.b.c(), qg.b.f31813b[qg.b.a(uc.j.q(qg.b.b(false), 0, 4), null, null)]);
        this.f32142c = lVar;
        lVar.f4812c.add(this);
        this.f32144e = new Handler();
        this.f32145f = new CopyOnWriteArrayList<>();
        this.f32147h = 1;
        this.f32146g = 1;
        int[] iArr2 = lVar.f4814e;
        if (iArr2[2] != -1) {
            iArr2[2] = -1;
            lVar.f4811b.f4818a.obtainMessage(8, 2, -1).sendToTarget();
        }
    }

    public final void A(float f10) {
        if (this.f32143d == f10) {
            return;
        }
        this.f32143d = f10;
        h0 h0Var = this.f32150l;
        if (h0Var != null) {
            this.f32142c.a(h0Var, Float.valueOf(f10));
        }
    }

    public final void B(boolean z10) {
        l lVar = this.f32142c;
        if (lVar.f4815f != z10) {
            lVar.f4815f = z10;
            lVar.f4817h++;
            lVar.f4811b.f4818a.obtainMessage(3, z10 ? 1 : 0, 0).sendToTarget();
            Iterator<j> it = lVar.f4812c.iterator();
            while (it.hasNext()) {
                it.next().a();
            }
        }
    }

    public final void C(int i10, int i11) {
        g.c cVar;
        l lVar = this.f32142c;
        int[] iArr = lVar.f4814e;
        if (iArr[i10] != i11) {
            iArr[i10] = i11;
            lVar.f4811b.f4818a.obtainMessage(8, i10, i11).sendToTarget();
        }
        if (i10 != 2 || i11 >= 0 || (cVar = this.f32153o) == null) {
            return;
        }
        cVar.a(u.f21755a);
    }

    @Override // c4.j
    public final void a() {
        u();
    }

    @Override // c4.y.c
    public final void b(int i10, float f10, int i11, int i12) {
        Iterator<InterfaceC0332a> it = this.f32145f.iterator();
        while (it.hasNext()) {
            it.next().b(i10, f10, i11);
        }
    }

    @Override // c4.w.b
    public final void c(long j, long j10, String str) {
    }

    @Override // c4.w.b
    public final void d(w.a aVar) {
    }

    @Override // u4.h
    public final void e(List<? extends u4.b> list) {
        g.c cVar = this.f32153o;
        if (cVar == null || this.f32142c.f4814e[2] == -1 || cVar == null) {
            return;
        }
        cVar.a(list);
    }

    @Override // f4.b.a
    public final void f(int i10, g0 g0Var) {
    }

    @Override // a5.c
    public final void g(int i10, long j, long j10) {
    }

    @Override // e4.a
    public final void h(int i10, o oVar, int i11, long j) {
    }

    @Override // c4.y.c
    public final void i() {
        this.f32141b.invoke();
    }

    @Override // e4.a
    public final void j(int i10, long j, int i11, int i12, o oVar, long j10, long j11) {
    }

    @Override // c4.j
    public final void k(c4.h hVar) {
        this.f32146g = 1;
        Iterator<InterfaceC0332a> it = this.f32145f.iterator();
        while (it.hasNext()) {
            it.next().c(hVar);
        }
    }

    @Override // e4.a
    public final void l(int i10, long j, int i11, int i12, o oVar, long j10, long j11, long j12, long j13) {
    }

    @Override // c4.r.a
    public final void m(d4.b.f fVar) {
    }

    @Override // r4.a.InterfaceC0326a
    public final void n(List<? extends k7.c> list) {
    }

    @Override // c4.r.a
    public final void o(int i10, long j, long j10) {
    }

    @Override // e4.a
    public final void p(int i10, IOException iOException) {
    }

    @Override // c4.y.c
    public final void q(int i10, long j) {
    }

    @Override // c4.r.a
    public final void r(d4.b.e eVar) {
    }

    @Override // c4.w.b
    public final void s(MediaCodec.CryptoException cryptoException) {
    }

    public final List<MediaFormat> t(int i10) {
        l lVar = this.f32142c;
        MediaFormat[] mediaFormatArr = lVar.f4813d[i10];
        int length = mediaFormatArr != null ? mediaFormatArr.length : 0;
        Integer numValueOf = Integer.valueOf(length);
        if (length <= 0) {
            numValueOf = null;
        }
        if (numValueOf == null) {
            return u.f21755a;
        }
        int iIntValue = numValueOf.intValue();
        ArrayList arrayList = new ArrayList();
        for (int i11 = 0; i11 < iIntValue; i11++) {
            arrayList.add(lVar.f4813d[i10][i11]);
        }
        return arrayList;
    }

    public final void u() {
        l lVar = this.f32142c;
        boolean z10 = lVar.f4815f;
        int i10 = this.f32146g;
        int i11 = 2;
        if (i10 != 2) {
            int i12 = lVar.f4816g;
            if (i10 != 3 || i12 != 1) {
                i11 = i12;
            }
        }
        if (this.f32148i == z10 && this.f32147h == i11) {
            return;
        }
        Iterator<InterfaceC0332a> it = this.f32145f.iterator();
        while (it.hasNext()) {
            it.next().a(i11);
        }
        this.f32148i = z10;
        this.f32147h = i11;
    }

    public final void v(h0[] h0VarArr, a5.j jVar) {
        for (int i10 = 0; i10 < 4; i10++) {
            if (h0VarArr[i10] == null) {
                h0VarArr[i10] = new c4.g();
            }
        }
        this.f32149k = h0VarArr[0];
        h0 h0Var = h0VarArr[1];
        this.f32150l = h0Var;
        h0 h0Var2 = h0VarArr[2];
        Float fValueOf = Float.valueOf(this.f32143d);
        l lVar = this.f32142c;
        lVar.a(h0Var, fValueOf);
        y(false);
        h0[] h0VarArr2 = (h0[]) Arrays.copyOf(h0VarArr, h0VarArr.length);
        Arrays.fill(lVar.f4813d, (Object) null);
        lVar.f4811b.f4818a.obtainMessage(1, h0VarArr2).sendToTarget();
        this.f32146g = 3;
    }

    public final void w(IOException iOException) {
        Iterator<InterfaceC0332a> it = this.f32145f.iterator();
        while (it.hasNext()) {
            it.next().c(iOException);
        }
        this.f32146g = 1;
        u();
    }

    public final void x() {
        if (this.f32146g == 3) {
            this.f32142c.f4811b.f4818a.sendEmptyMessage(4);
        }
        b bVar = this.f32140a;
        bVar.cancel();
        this.f32151m = null;
        this.f32152n = null;
        this.f32149k = null;
        this.f32150l = null;
        this.f32146g = 2;
        u();
        bVar.a(this);
    }

    public final void y(boolean z10) {
        h0 h0Var = this.f32149k;
        if (h0Var == null) {
            return;
        }
        if (!z10) {
            this.f32142c.a(h0Var, this.j);
            return;
        }
        l lVar = this.f32142c;
        Surface surface = this.j;
        m mVar = lVar.f4811b;
        synchronized (mVar) {
            try {
                if (mVar.f4830n) {
                    Log.w("ExoPlayerImplInternal", "Sent message(1) after release. Message ignored.");
                    return;
                }
                int i10 = mVar.f4834r;
                mVar.f4834r = i10 + 1;
                mVar.f4818a.obtainMessage(9, 1, 0, Pair.create(h0Var, surface)).sendToTarget();
                while (mVar.f4835s <= i10) {
                    try {
                        mVar.wait();
                    } catch (InterruptedException unused) {
                        Thread.currentThread().interrupt();
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void z() {
        this.f32140a.cancel();
        this.f32146g = 1;
        this.j = null;
        l lVar = this.f32142c;
        m mVar = lVar.f4811b;
        synchronized (mVar) {
            if (!mVar.f4830n) {
                mVar.f4818a.sendEmptyMessage(5);
                while (!mVar.f4830n) {
                    try {
                        mVar.wait();
                    } catch (InterruptedException unused) {
                        Thread.currentThread().interrupt();
                    }
                }
                mVar.f4819b.quit();
            }
        }
        lVar.f4810a.removeCallbacksAndMessages(null);
    }
}
