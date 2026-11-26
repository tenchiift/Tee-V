package i6;

import android.net.Uri;
import android.os.Looper;
import c5.p0;
import c7.s;
import c7.w;
import c7.x;
import com.google.android.exoplayer2.Format;
import d7.j0;
import d7.p;
import g6.a0;
import g6.b0;
import g6.u;
import g6.z;
import i6.i;
import j$.util.DesugarCollections;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class h<T extends i> implements a0, b0, x.a<e>, x.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f24375a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int[] f24376b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Format[] f24377c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean[] f24378d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final T f24379e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Object f24380f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final u.a f24381g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final w f24382h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final x f24383i;
    public final g j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList<i6.a> f24384k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final List<i6.a> f24385l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final z f24386m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final z[] f24387n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final c f24388o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public e f24389p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Format f24390q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public b<T> f24391r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public long f24392s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f24393t;
    public int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public i6.a f24394v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public boolean f24395w;

    public final class a implements a0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final h<T> f24396a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final z f24397b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f24398c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f24399d;

        public a(h<T> hVar, z zVar, int i10) {
            this.f24396a = hVar;
            this.f24397b = zVar;
            this.f24398c = i10;
        }

        @Override // g6.a0
        public final void a() {
        }

        @Override // g6.a0
        public final int b(p0 p0Var, f5.g gVar, int i10) {
            h hVar = h.this;
            if (hVar.w()) {
                return -3;
            }
            i6.a aVar = hVar.f24394v;
            z zVar = this.f24397b;
            if (aVar != null && aVar.e(this.f24398c + 1) <= zVar.q()) {
                return -3;
            }
            c();
            return zVar.z(p0Var, gVar, i10, hVar.f24395w);
        }

        public final void c() {
            if (this.f24399d) {
                return;
            }
            h hVar = h.this;
            u.a aVar = hVar.f24381g;
            int[] iArr = hVar.f24376b;
            int i10 = this.f24398c;
            aVar.b(iArr[i10], hVar.f24377c[i10], 0, null, hVar.f24393t);
            this.f24399d = true;
        }

        @Override // g6.a0
        public final int e(long j) throws Throwable {
            h hVar = h.this;
            if (hVar.w()) {
                return 0;
            }
            boolean z10 = hVar.f24395w;
            z zVar = this.f24397b;
            int iS = zVar.s(j, z10);
            i6.a aVar = hVar.f24394v;
            if (aVar != null) {
                iS = Math.min(iS, aVar.e(this.f24398c + 1) - zVar.q());
            }
            zVar.F(iS);
            if (iS > 0) {
                c();
            }
            return iS;
        }

        @Override // g6.a0
        public final boolean isReady() {
            h hVar = h.this;
            return !hVar.w() && this.f24397b.u(hVar.f24395w);
        }
    }

    public interface b<T extends i> {
    }

    public h(int i10, int[] iArr, Format[] formatArr, T t10, b0.a<h<T>> aVar, c7.m mVar, long j, com.google.android.exoplayer2.drm.e eVar, com.google.android.exoplayer2.drm.d.a aVar2, w wVar, u.a aVar3) {
        this.f24375a = i10;
        int i11 = 0;
        iArr = iArr == null ? new int[0] : iArr;
        this.f24376b = iArr;
        this.f24377c = formatArr == null ? new Format[0] : formatArr;
        this.f24379e = t10;
        this.f24380f = aVar;
        this.f24381g = aVar3;
        this.f24382h = wVar;
        this.f24383i = new x("ChunkSampleStream");
        this.j = new g();
        ArrayList<i6.a> arrayList = new ArrayList<>();
        this.f24384k = arrayList;
        this.f24385l = DesugarCollections.unmodifiableList(arrayList);
        int length = iArr.length;
        this.f24387n = new z[length];
        this.f24378d = new boolean[length];
        int i12 = length + 1;
        int[] iArr2 = new int[i12];
        z[] zVarArr = new z[i12];
        Looper looperMyLooper = Looper.myLooper();
        looperMyLooper.getClass();
        eVar.getClass();
        z zVar = new z(mVar, looperMyLooper, eVar, aVar2);
        this.f24386m = zVar;
        iArr2[0] = i10;
        zVarArr[0] = zVar;
        while (i11 < length) {
            z zVar2 = new z(mVar, null, null, null);
            this.f24387n[i11] = zVar2;
            int i13 = i11 + 1;
            zVarArr[i13] = zVar2;
            iArr2[i13] = this.f24376b[i11];
            i11 = i13;
        }
        this.f24388o = new c(iArr2, zVarArr);
        this.f24392s = j;
        this.f24393t = j;
    }

    public final void A(long j) {
        i6.a aVar;
        boolean zE;
        this.f24393t = j;
        if (w()) {
            this.f24392s = j;
            return;
        }
        int i10 = 0;
        int i11 = 0;
        while (true) {
            if (i11 < this.f24384k.size()) {
                aVar = this.f24384k.get(i11);
                long j10 = aVar.f24370g;
                if (j10 == j && aVar.f24340k == -9223372036854775807L) {
                    break;
                } else if (j10 <= j) {
                    i11++;
                }
            }
            aVar = null;
            break;
        }
        if (aVar != null) {
            z zVar = this.f24386m;
            int iE = aVar.e(0);
            synchronized (zVar) {
                zVar.C();
                int i12 = zVar.f23362r;
                if (iE < i12 || iE > zVar.f23361q + i12) {
                    zE = false;
                } else {
                    zVar.u = Long.MIN_VALUE;
                    zVar.f23364t = iE - i12;
                    zE = true;
                }
            }
        } else {
            zE = this.f24386m.E(j, j < i());
        }
        if (zE) {
            this.u = y(this.f24386m.q(), 0);
            z[] zVarArr = this.f24387n;
            int length = zVarArr.length;
            while (i10 < length) {
                zVarArr[i10].E(j, true);
                i10++;
            }
            return;
        }
        this.f24392s = j;
        this.f24395w = false;
        this.f24384k.clear();
        this.u = 0;
        if (this.f24383i.d()) {
            this.f24386m.i();
            z[] zVarArr2 = this.f24387n;
            int length2 = zVarArr2.length;
            while (i10 < length2) {
                zVarArr2[i10].i();
                i10++;
            }
            this.f24383i.b();
            return;
        }
        this.f24383i.f5515c = null;
        this.f24386m.B(false);
        for (z zVar2 : this.f24387n) {
            zVar2.B(false);
        }
    }

    @Override // g6.a0
    public final void a() throws IOException {
        x xVar = this.f24383i;
        xVar.a();
        this.f24386m.w();
        if (xVar.d()) {
            return;
        }
        this.f24379e.a();
    }

    @Override // g6.a0
    public final int b(p0 p0Var, f5.g gVar, int i10) {
        if (w()) {
            return -3;
        }
        i6.a aVar = this.f24394v;
        z zVar = this.f24386m;
        if (aVar != null && aVar.e(0) <= zVar.q()) {
            return -3;
        }
        x();
        return zVar.z(p0Var, gVar, i10, this.f24395w);
    }

    /* JADX WARN: Type inference failed for: r1v3, types: [g6.b0$a, java.lang.Object] */
    @Override // c7.x.a
    public final x.b d(x.d dVar, long j, long j10, IOException iOException, int i10) {
        x.b bVar;
        e eVar = (e) dVar;
        long j11 = eVar.f24372i.f5375b;
        boolean z10 = eVar instanceof i6.a;
        ArrayList<i6.a> arrayList = this.f24384k;
        int size = arrayList.size() - 1;
        boolean z11 = (j11 != 0 && z10 && v(size)) ? false : true;
        c7.b0 b0Var = eVar.f24372i;
        Uri uri = b0Var.f5376c;
        g6.k kVar = new g6.k(b0Var.f5377d);
        c5.f.c(eVar.f24370g);
        c5.f.c(eVar.f24371h);
        w.c cVar = new w.c(i10, iOException);
        T t10 = this.f24379e;
        w wVar = this.f24382h;
        if (!t10.g(eVar, z11, cVar, wVar)) {
            bVar = null;
        } else if (z11) {
            if (z10) {
                d7.a.d(r(size) == eVar);
                if (arrayList.isEmpty()) {
                    this.f24392s = this.f24393t;
                }
            }
            bVar = x.f5511e;
        } else {
            p.f("ChunkSampleStream", "Ignoring attempt to cancel non-cancelable load.");
            bVar = null;
        }
        if (bVar == null) {
            long jC = ((s) wVar).c(cVar);
            bVar = jC != -9223372036854775807L ? new x.b(0, jC) : x.f5512f;
        }
        boolean zA = bVar.a();
        this.f24381g.i(kVar, eVar.f24366c, this.f24375a, eVar.f24367d, eVar.f24368e, eVar.f24369f, eVar.f24370g, eVar.f24371h, iOException, !zA);
        if (!zA) {
            this.f24389p = null;
            wVar.getClass();
            this.f24380f.a(this);
        }
        return bVar;
    }

    @Override // g6.a0
    public final int e(long j) throws Throwable {
        if (w()) {
            return 0;
        }
        boolean z10 = this.f24395w;
        z zVar = this.f24386m;
        int iS = zVar.s(j, z10);
        i6.a aVar = this.f24394v;
        if (aVar != null) {
            iS = Math.min(iS, aVar.e(0) - zVar.q());
        }
        zVar.F(iS);
        x();
        return iS;
    }

    @Override // g6.b0
    public final long g() {
        if (this.f24395w) {
            return Long.MIN_VALUE;
        }
        if (w()) {
            return this.f24392s;
        }
        long jMax = this.f24393t;
        i6.a aVarU = u();
        if (!aVarU.d()) {
            ArrayList<i6.a> arrayList = this.f24384k;
            aVarU = arrayList.size() > 1 ? (i6.a) a9.b.b(2, arrayList) : null;
        }
        if (aVarU != null) {
            jMax = Math.max(jMax, aVarU.f24371h);
        }
        return Math.max(jMax, this.f24386m.n());
    }

    @Override // g6.b0
    public final long i() {
        if (w()) {
            return this.f24392s;
        }
        if (this.f24395w) {
            return Long.MIN_VALUE;
        }
        return u().f24371h;
    }

    @Override // g6.b0
    public final boolean isLoading() {
        return this.f24383i.d();
    }

    @Override // g6.a0
    public final boolean isReady() {
        return !w() && this.f24386m.u(this.f24395w);
    }

    @Override // c7.x.e
    public final void j() {
        this.f24386m.A();
        for (z zVar : this.f24387n) {
            zVar.A();
        }
        this.f24379e.release();
        b<T> bVar = this.f24391r;
        if (bVar != null) {
            com.google.android.exoplayer2.source.dash.b bVar2 = (com.google.android.exoplayer2.source.dash.b) bVar;
            synchronized (bVar2) {
                com.google.android.exoplayer2.source.dash.d.c cVarRemove = bVar2.f9751n.remove(this);
                if (cVarRemove != null) {
                    cVarRemove.f9798a.A();
                }
            }
        }
    }

    /* JADX WARN: Type inference failed for: r13v5, types: [g6.b0$a, java.lang.Object] */
    @Override // c7.x.a
    public final void m(x.d dVar, long j, long j10, boolean z10) {
        e eVar = (e) dVar;
        this.f24389p = null;
        this.f24394v = null;
        long j11 = eVar.f24364a;
        c7.b0 b0Var = eVar.f24372i;
        Uri uri = b0Var.f5376c;
        g6.k kVar = new g6.k(b0Var.f5377d);
        this.f24382h.getClass();
        this.f24381g.d(kVar, eVar.f24366c, this.f24375a, eVar.f24367d, eVar.f24368e, eVar.f24369f, eVar.f24370g, eVar.f24371h);
        if (z10) {
            return;
        }
        if (w()) {
            this.f24386m.B(false);
            for (z zVar : this.f24387n) {
                zVar.B(false);
            }
        } else if (eVar instanceof i6.a) {
            ArrayList<i6.a> arrayList = this.f24384k;
            r(arrayList.size() - 1);
            if (arrayList.isEmpty()) {
                this.f24392s = this.f24393t;
            }
        }
        this.f24380f.a(this);
    }

    @Override // g6.b0
    public final boolean o(long j) {
        long j10;
        List<i6.a> list;
        if (!this.f24395w) {
            x xVar = this.f24383i;
            if (!xVar.d() && !xVar.c()) {
                boolean zW = w();
                if (zW) {
                    list = Collections.EMPTY_LIST;
                    j10 = this.f24392s;
                } else {
                    j10 = u().f24371h;
                    list = this.f24385l;
                }
                this.f24379e.i(j, j10, list, this.j);
                g gVar = this.j;
                boolean z10 = gVar.f24374b;
                e eVar = gVar.f24373a;
                gVar.f24373a = null;
                gVar.f24374b = false;
                if (z10) {
                    this.f24392s = -9223372036854775807L;
                    this.f24395w = true;
                    return true;
                }
                if (eVar != null) {
                    this.f24389p = eVar;
                    boolean z11 = eVar instanceof i6.a;
                    c cVar = this.f24388o;
                    if (z11) {
                        i6.a aVar = (i6.a) eVar;
                        if (zW) {
                            long j11 = aVar.f24370g;
                            long j12 = this.f24392s;
                            if (j11 != j12) {
                                this.f24386m.u = j12;
                                for (z zVar : this.f24387n) {
                                    zVar.u = this.f24392s;
                                }
                            }
                            this.f24392s = -9223372036854775807L;
                        }
                        aVar.f24342m = cVar;
                        z[] zVarArr = cVar.f24348b;
                        int[] iArr = new int[zVarArr.length];
                        for (int i10 = 0; i10 < zVarArr.length; i10++) {
                            z zVar2 = zVarArr[i10];
                            iArr[i10] = zVar2.f23362r + zVar2.f23361q;
                        }
                        aVar.f24343n = iArr;
                        this.f24384k.add(aVar);
                    } else if (eVar instanceof l) {
                        ((l) eVar).f24408k = cVar;
                    }
                    xVar.f(eVar, this, ((s) this.f24382h).b(eVar.f24366c));
                    this.f24381g.l(new g6.k(eVar.f24365b), eVar.f24366c, this.f24375a, eVar.f24367d, eVar.f24368e, eVar.f24369f, eVar.f24370g, eVar.f24371h);
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX WARN: Type inference failed for: r13v2, types: [g6.b0$a, java.lang.Object] */
    @Override // c7.x.a
    public final void p(x.d dVar, long j, long j10) {
        e eVar = (e) dVar;
        this.f24389p = null;
        this.f24379e.h(eVar);
        long j11 = eVar.f24364a;
        c7.b0 b0Var = eVar.f24372i;
        Uri uri = b0Var.f5376c;
        g6.k kVar = new g6.k(b0Var.f5377d);
        this.f24382h.getClass();
        this.f24381g.g(kVar, eVar.f24366c, this.f24375a, eVar.f24367d, eVar.f24368e, eVar.f24369f, eVar.f24370g, eVar.f24371h);
        this.f24380f.a(this);
    }

    public final i6.a r(int i10) {
        ArrayList<i6.a> arrayList = this.f24384k;
        i6.a aVar = arrayList.get(i10);
        j0.J(arrayList, i10, arrayList.size());
        this.u = Math.max(this.u, arrayList.size());
        int i11 = 0;
        this.f24386m.k(aVar.e(0));
        while (true) {
            z[] zVarArr = this.f24387n;
            if (i11 >= zVarArr.length) {
                return aVar;
            }
            z zVar = zVarArr[i11];
            i11++;
            zVar.k(aVar.e(i11));
        }
    }

    public final void s(long j, boolean z10) {
        long j10;
        if (w()) {
            return;
        }
        z zVar = this.f24386m;
        int i10 = zVar.f23362r;
        zVar.h(j, z10, true);
        z zVar2 = this.f24386m;
        int i11 = zVar2.f23362r;
        if (i11 > i10) {
            synchronized (zVar2) {
                j10 = zVar2.f23361q == 0 ? Long.MIN_VALUE : zVar2.f23359o[zVar2.f23363s];
            }
            int i12 = 0;
            while (true) {
                z[] zVarArr = this.f24387n;
                if (i12 >= zVarArr.length) {
                    break;
                }
                zVarArr[i12].h(j10, z10, this.f24378d[i12]);
                i12++;
            }
        }
        int iMin = Math.min(y(i11, 0), this.u);
        if (iMin > 0) {
            j0.J(this.f24384k, 0, iMin);
            this.u -= iMin;
        }
    }

    @Override // g6.b0
    public final void t(long j) {
        x xVar = this.f24383i;
        if (xVar.c() || w()) {
            return;
        }
        boolean zD = xVar.d();
        List<i6.a> list = this.f24385l;
        T t10 = this.f24379e;
        ArrayList<i6.a> arrayList = this.f24384k;
        if (zD) {
            e eVar = this.f24389p;
            eVar.getClass();
            boolean z10 = eVar instanceof i6.a;
            if (!(z10 && v(arrayList.size() - 1)) && t10.c(j, eVar, list)) {
                xVar.b();
                if (z10) {
                    this.f24394v = (i6.a) eVar;
                    return;
                }
                return;
            }
            return;
        }
        int iJ = t10.j(j, list);
        if (iJ < arrayList.size()) {
            d7.a.d(!xVar.d());
            int size = arrayList.size();
            while (true) {
                if (iJ >= size) {
                    iJ = -1;
                    break;
                } else if (!v(iJ)) {
                    break;
                } else {
                    iJ++;
                }
            }
            if (iJ == -1) {
                return;
            }
            long j10 = u().f24371h;
            i6.a aVarR = r(iJ);
            if (arrayList.isEmpty()) {
                this.f24392s = this.f24393t;
            }
            this.f24395w = false;
            long j11 = aVarR.f24370g;
            u.a aVar = this.f24381g;
            aVar.n(new g6.n(1, this.f24375a, null, 3, null, aVar.a(j11), aVar.a(j10)));
        }
    }

    public final i6.a u() {
        return (i6.a) a9.b.b(1, this.f24384k);
    }

    public final boolean v(int i10) {
        int iQ;
        i6.a aVar = this.f24384k.get(i10);
        if (this.f24386m.q() > aVar.e(0)) {
            return true;
        }
        int i11 = 0;
        do {
            z[] zVarArr = this.f24387n;
            if (i11 >= zVarArr.length) {
                return false;
            }
            iQ = zVarArr[i11].q();
            i11++;
        } while (iQ <= aVar.e(i11));
        return true;
    }

    public final boolean w() {
        return this.f24392s != -9223372036854775807L;
    }

    public final void x() {
        int iY = y(this.f24386m.q(), this.u - 1);
        while (true) {
            int i10 = this.u;
            if (i10 > iY) {
                return;
            }
            this.u = i10 + 1;
            i6.a aVar = this.f24384k.get(i10);
            Format format = aVar.f24367d;
            if (!format.equals(this.f24390q)) {
                this.f24381g.b(this.f24375a, format, aVar.f24368e, aVar.f24369f, aVar.f24370g);
            }
            this.f24390q = format;
        }
    }

    public final int y(int i10, int i11) {
        ArrayList<i6.a> arrayList;
        do {
            i11++;
            arrayList = this.f24384k;
            if (i11 >= arrayList.size()) {
                return arrayList.size() - 1;
            }
        } while (arrayList.get(i11).e(0) <= i10);
        return i11 - 1;
    }

    public final void z(com.google.android.exoplayer2.source.dash.b bVar) {
        this.f24391r = bVar;
        z zVar = this.f24386m;
        zVar.i();
        com.google.android.exoplayer2.drm.c cVar = zVar.f23354i;
        if (cVar != null) {
            cVar.b(zVar.f23350e);
            zVar.f23354i = null;
            zVar.f23353h = null;
        }
        for (z zVar2 : this.f24387n) {
            zVar2.i();
            com.google.android.exoplayer2.drm.c cVar2 = zVar2.f23354i;
            if (cVar2 != null) {
                cVar2.b(zVar2.f23350e);
                zVar2.f23354i = null;
                zVar2.f23353h = null;
            }
        }
        this.f24383i.e(this);
    }
}
