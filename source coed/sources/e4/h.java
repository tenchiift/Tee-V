package e4;

import android.os.Handler;
import android.os.SystemClock;
import c4.a0;
import c4.c0;
import c4.d0;
import com.google.android.exoplayer.MediaFormat;
import com.unity3d.services.core.di.ServiceProvider;
import j$.util.DesugarCollections;
import java.io.IOException;
import java.util.LinkedList;
import java.util.List;
import java.util.concurrent.LinkedBlockingDeque;

/* JADX INFO: loaded from: classes.dex */
public final class h implements d0, d0.a, a5.p.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final i4.c f22061a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f22062b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c4.f f22063c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final l f22064d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final e f22065e = new e();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final LinkedList<e4.b> f22066f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final List<e4.b> f22067g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f22068h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Handler f22069i;
    public final b j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f22070k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f22071l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f22072m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f22073n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f22074o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f22075p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public a5.p f22076q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f22077r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public IOException f22078s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f22079t;
    public int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public long f22080v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public long f22081w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public h4.a f22082x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public MediaFormat f22083y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public o f22084z;

    public class a implements Runnable {
        @Override // java.lang.Runnable
        public final void run() {
        }
    }

    public interface b extends e4.a {
    }

    public h(l lVar, c4.f fVar, int i10, Handler handler, b bVar, int i11) {
        this.f22064d = lVar;
        this.f22063c = fVar;
        this.f22068h = i10;
        this.f22069i = handler;
        this.j = bVar;
        this.f22062b = i11;
        LinkedList<e4.b> linkedList = new LinkedList<>();
        this.f22066f = linkedList;
        this.f22067g = DesugarCollections.unmodifiableList(linkedList);
        this.f22061a = new i4.c(fVar.f4768a);
        this.f22070k = 0;
        this.f22073n = Long.MIN_VALUE;
    }

    @Override // c4.d0.a
    public final void a() throws IOException {
        IOException iOException = this.f22078s;
        if (iOException != null && this.u > 3) {
            throw iOException;
        }
        if (this.f22065e.f22043b == null) {
            this.f22064d.a();
        }
    }

    @Override // c4.d0.a
    public final MediaFormat b(int i10) {
        int i11 = this.f22070k;
        a1.h.f(i11 == 2 || i11 == 3);
        return this.f22064d.b(i10);
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0050  */
    @Override // c4.d0.a
    public final void c(long j) {
        a1.h.f(this.f22070k == 3);
        long j10 = k() ? this.f22073n : this.f22071l;
        this.f22071l = j;
        this.f22072m = j;
        if (j10 == j) {
            return;
        }
        if (k()) {
            u(j);
        } else {
            i4.c cVar = this.f22061a;
            if (cVar.e(j)) {
                boolean zA = cVar.a();
                while (zA) {
                    LinkedList<e4.b> linkedList = this.f22066f;
                    if (linkedList.size() <= 1 || linkedList.get(1).f22030l > cVar.f24219a.f24268c.f24282h) {
                        break;
                    } else {
                        linkedList.removeFirst();
                    }
                }
            } else {
                u(j);
            }
        }
        this.f22075p = true;
    }

    public final void d() {
        this.f22065e.f22043b = null;
        this.f22078s = null;
        this.u = 0;
    }

    public final boolean e(int i10) {
        long j;
        if (this.f22066f.size() <= i10) {
            return false;
        }
        long j10 = this.f22066f.getLast().f22124h;
        e4.b bVarRemoveLast = null;
        while (this.f22066f.size() > i10) {
            bVarRemoveLast = this.f22066f.removeLast();
            long j11 = bVarRemoveLast.f22123g;
            this.f22077r = false;
        }
        i4.c cVar = this.f22061a;
        int i11 = bVarRemoveLast.f22030l;
        i4.k kVar = cVar.f24219a;
        i4.k.a aVar = kVar.f24268c;
        int i12 = aVar.f24282h;
        int i13 = aVar.f24281g;
        int i14 = (i12 + i13) - i11;
        a1.h.d(i14 >= 0 && i14 <= i13);
        if (i14 != 0) {
            aVar.f24281g -= i14;
            int i15 = aVar.j;
            int i16 = aVar.f24275a;
            int i17 = ((i15 + i16) - i14) % i16;
            aVar.j = i17;
            j = aVar.f24276b[i17];
        } else if (aVar.f24282h == 0) {
            j = 0;
        } else {
            int i18 = aVar.j;
            if (i18 == 0) {
                i18 = aVar.f24275a;
            }
            int i19 = i18 - 1;
            j = ((long) aVar.f24277c[i19]) + aVar.f24276b[i19];
        }
        kVar.f24273h = j;
        int i20 = (int) (j - kVar.f24272g);
        int i21 = kVar.f24267b;
        int i22 = i20 / i21;
        int i23 = i20 % i21;
        LinkedBlockingDeque<a5.a> linkedBlockingDeque = kVar.f24269d;
        int size = linkedBlockingDeque.size() - i22;
        int i24 = size - 1;
        if (i23 != 0) {
            size = i24;
        }
        for (int i25 = 0; i25 < size; i25++) {
            kVar.f24266a.d(linkedBlockingDeque.removeLast());
        }
        kVar.f24274i = linkedBlockingDeque.peekLast();
        if (i23 != 0) {
            i21 = i23;
        }
        kVar.j = i21;
        cVar.f24224f = cVar.f24219a.b(cVar.f24220b) ? cVar.f24220b.f4753e : Long.MIN_VALUE;
        Handler handler = this.f22069i;
        if (handler != null) {
            handler.post(new j());
        }
        return true;
    }

    public final void f() {
        e eVar = this.f22065e;
        eVar.f22044c = false;
        List<e4.b> list = this.f22067g;
        eVar.f22042a = list.size();
        long j = this.f22073n;
        if (j == Long.MIN_VALUE) {
            j = this.f22071l;
        }
        this.f22064d.d(list, j, eVar);
        this.f22077r = eVar.f22044c;
    }

    @Override // c4.d0.a
    public final long g() {
        a1.h.f(this.f22070k == 3);
        if (k()) {
            return this.f22073n;
        }
        if (this.f22077r) {
            return -3L;
        }
        long j = this.f22061a.f24224f;
        return j == Long.MIN_VALUE ? this.f22071l : j;
    }

    @Override // c4.d0.a
    public final int getTrackCount() {
        int i10 = this.f22070k;
        a1.h.f(i10 == 2 || i10 == 3);
        return this.f22064d.getTrackCount();
    }

    @Override // c4.d0.a
    public final long h(int i10) {
        if (!this.f22075p) {
            return Long.MIN_VALUE;
        }
        this.f22075p = false;
        return this.f22072m;
    }

    @Override // a5.p.a
    public final void i(a5.p.c cVar) {
        t(this.f22065e.f22043b.e());
        d();
        if (this.f22070k == 3) {
            u(this.f22073n);
            return;
        }
        this.f22061a.b();
        this.f22066f.clear();
        d();
        this.f22063c.b();
    }

    @Override // c4.d0.a
    public final boolean j(long j) {
        int i10 = this.f22070k;
        a1.h.f(i10 == 1 || i10 == 2);
        if (this.f22070k == 2) {
            return true;
        }
        l lVar = this.f22064d;
        if (!lVar.j()) {
            return false;
        }
        if (lVar.getTrackCount() > 0) {
            this.f22076q = new a5.p("Loader:" + lVar.b(0).f9386b);
        }
        this.f22070k = 2;
        return true;
    }

    public final boolean k() {
        return this.f22073n != Long.MIN_VALUE;
    }

    @Override // a5.p.a
    public final void l(a5.p.c cVar, IOException iOException) {
        this.f22078s = iOException;
        this.u++;
        this.f22080v = SystemClock.elapsedRealtime();
        Handler handler = this.f22069i;
        if (handler != null) {
            handler.post(new i(this, iOException));
        }
        v();
    }

    @Override // c4.d0.a
    public final void m(int i10) {
        i4.c cVar = this.f22061a;
        LinkedList<e4.b> linkedList = this.f22066f;
        c4.f fVar = this.f22063c;
        a1.h.f(this.f22070k == 3);
        int i11 = this.f22079t - 1;
        this.f22079t = i11;
        a1.h.f(i11 == 0);
        this.f22070k = 2;
        try {
            this.f22064d.disable();
        } finally {
            fVar.c(this);
            a5.p pVar = this.f22076q;
            if (pVar.f395c) {
                pVar.a();
            } else {
                cVar.b();
                linkedList.clear();
                d();
                fVar.b();
            }
        }
    }

    @Override // c4.d0.a
    public final void n(int i10, long j) {
        a1.h.f(this.f22070k == 2);
        int i11 = this.f22079t;
        this.f22079t = i11 + 1;
        a1.h.f(i11 == 0);
        this.f22070k = 3;
        this.f22064d.f(i10);
        this.f22063c.a(this.f22068h, this);
        this.f22084z = null;
        this.f22083y = null;
        this.f22082x = null;
        this.f22071l = j;
        this.f22072m = j;
        this.f22075p = false;
        u(j);
    }

    @Override // c4.d0
    public final d0.a o() {
        a1.h.f(this.f22070k == 0);
        this.f22070k = 1;
        return this;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0068  */
    @Override // c4.d0.a
    public final int p(int i10, long j, a0 a0Var, c0 c0Var) {
        h hVar;
        a1.h.f(this.f22070k == 3);
        this.f22071l = j;
        if (this.f22075p || k()) {
            return -2;
        }
        i4.c cVar = this.f22061a;
        boolean zA = cVar.a();
        LinkedList<e4.b> linkedList = this.f22066f;
        e4.b first = linkedList.getFirst();
        while (zA && linkedList.size() > 1 && linkedList.get(1).f22030l <= cVar.f24219a.f24268c.f24282h) {
            linkedList.removeFirst();
            first = linkedList.getFirst();
        }
        o oVar = first.f22033c;
        if (oVar.equals(this.f22084z)) {
            hVar = this;
        } else {
            int i11 = first.f22032b;
            long j10 = first.f22123g;
            Handler handler = this.f22069i;
            if (handler != null) {
                hVar = this;
                handler.post(new k(hVar, oVar, i11, j10));
            } else {
                hVar = this;
            }
        }
        hVar.f22084z = oVar;
        if (zA || first.j) {
            MediaFormat mediaFormatL = first.l();
            h4.a aVarK = first.k();
            if (!mediaFormatL.equals(hVar.f22083y) || !b5.r.a(hVar.f22082x, aVarK)) {
                a0Var.f4745a = mediaFormatL;
                a0Var.f4746b = aVarK;
                hVar.f22083y = mediaFormatL;
                hVar.f22082x = aVarK;
                return -4;
            }
            hVar.f22083y = mediaFormatL;
            hVar.f22082x = aVarK;
        }
        if (!zA) {
            return hVar.f22077r ? -1 : -2;
        }
        if (!cVar.c(c0Var)) {
            return -2;
        }
        c0Var.f4752d |= c0Var.f4753e < hVar.f22072m ? 134217728 : 0;
        return -3;
    }

    @Override // c4.d0.a
    public final boolean q(int i10, long j) {
        a1.h.f(this.f22070k == 3);
        this.f22071l = j;
        this.f22064d.e();
        v();
        return this.f22077r || this.f22061a.a();
    }

    @Override // a5.p.a
    public final void r(a5.p.c cVar) {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        long j = jElapsedRealtime - this.f22081w;
        c cVar2 = this.f22065e.f22043b;
        this.f22064d.c(cVar2);
        boolean z10 = cVar2 instanceof e4.b;
        Handler handler = this.f22069i;
        if (z10) {
            e4.b bVar = (e4.b) cVar2;
            long jE = cVar2.e();
            int i10 = bVar.f22031a;
            int i11 = bVar.f22032b;
            o oVar = bVar.f22033c;
            long j10 = bVar.f22123g;
            long j11 = bVar.f22124h;
            if (handler != null) {
                handler.post(new g(this, jE, i10, i11, oVar, j10, j11, jElapsedRealtime, j));
            }
        } else {
            long jE2 = cVar2.e();
            int i12 = cVar2.f22031a;
            int i13 = cVar2.f22032b;
            o oVar2 = cVar2.f22033c;
            if (handler != null) {
                handler.post(new g(this, jE2, i12, i13, oVar2, -1L, -1L, jElapsedRealtime, j));
            }
        }
        d();
        v();
    }

    @Override // c4.d0.a
    public final void release() {
        a1.h.f(this.f22070k != 3);
        a5.p pVar = this.f22076q;
        if (pVar != null) {
            pVar.b(null);
            this.f22076q = null;
        }
        this.f22070k = 0;
    }

    public final void s() {
        c cVar = this.f22065e.f22043b;
        if (cVar == null) {
            return;
        }
        this.f22081w = SystemClock.elapsedRealtime();
        boolean z10 = cVar instanceof e4.b;
        Handler handler = this.f22069i;
        if (z10) {
            e4.b bVar = (e4.b) cVar;
            i4.c cVar2 = this.f22061a;
            bVar.f22029k = cVar2;
            i4.k.a aVar = cVar2.f24219a.f24268c;
            bVar.f22030l = aVar.f24282h + aVar.f24281g;
            this.f22066f.add(bVar);
            if (k()) {
                this.f22073n = Long.MIN_VALUE;
            }
            long j = bVar.f22034d.f350d;
            int i10 = bVar.f22031a;
            int i11 = bVar.f22032b;
            o oVar = bVar.f22033c;
            long j10 = bVar.f22123g;
            long j11 = bVar.f22124h;
            if (handler != null) {
                handler.post(new f(this, j, i10, i11, oVar, j10, j11));
            }
        } else {
            long j12 = cVar.f22034d.f350d;
            int i12 = cVar.f22031a;
            int i13 = cVar.f22032b;
            o oVar2 = cVar.f22033c;
            if (handler != null) {
                handler.post(new f(this, j12, i12, i13, oVar2, -1L, -1L));
            }
        }
        this.f22076q.c(cVar, this);
    }

    public final void t(long j) {
        Handler handler = this.f22069i;
        if (handler != null) {
            handler.post(new a());
        }
    }

    public final void u(long j) {
        this.f22073n = j;
        this.f22077r = false;
        a5.p pVar = this.f22076q;
        if (pVar.f395c) {
            pVar.a();
            return;
        }
        this.f22061a.b();
        this.f22066f.clear();
        d();
        v();
    }

    public final void v() {
        long j;
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        boolean zK = k();
        LinkedList<e4.b> linkedList = this.f22066f;
        long j10 = -1;
        if (zK) {
            j = this.f22073n;
        } else {
            j = this.f22077r ? -1L : linkedList.getLast().f22124h;
        }
        boolean z10 = this.f22078s != null;
        boolean z11 = this.f22076q.f395c || z10;
        e eVar = this.f22065e;
        if (!z11 && ((eVar.f22043b == null && j != -1) || jElapsedRealtime - this.f22074o > 2000)) {
            this.f22074o = jElapsedRealtime;
            f();
            boolean zE = e(eVar.f22042a);
            if (eVar.f22043b == null) {
                j = j10;
            } else if (zE) {
                if (k()) {
                    j10 = this.f22073n;
                } else if (!this.f22077r) {
                    j10 = linkedList.getLast().f22124h;
                }
                j = j10;
            }
        }
        boolean zD = this.f22063c.d(this.f22071l, j, this, z11);
        if (!z10) {
            if (this.f22076q.f395c || !zD) {
                return;
            }
            s();
            return;
        }
        if (jElapsedRealtime - this.f22080v >= Math.min((((long) this.u) - 1) * 1000, ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT)) {
            this.f22078s = null;
            c cVar = eVar.f22043b;
            if (!(cVar instanceof e4.b)) {
                f();
                e(eVar.f22042a);
                if (eVar.f22043b == cVar) {
                    this.f22076q.c(cVar, this);
                    return;
                } else {
                    t(cVar.e());
                    s();
                    return;
                }
            }
            if (cVar == linkedList.getFirst()) {
                this.f22076q.c(cVar, this);
                return;
            }
            e4.b bVarRemoveLast = linkedList.removeLast();
            a1.h.f(cVar == bVarRemoveLast);
            f();
            linkedList.add(bVarRemoveLast);
            if (eVar.f22043b == cVar) {
                this.f22076q.c(cVar, this);
                return;
            }
            t(cVar.e());
            e(eVar.f22042a);
            this.f22078s = null;
            this.u = 0;
            s();
        }
    }
}
