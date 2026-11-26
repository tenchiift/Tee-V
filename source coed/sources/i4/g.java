package i4;

import a5.p;
import android.net.Uri;
import android.os.Handler;
import android.os.SystemClock;
import android.util.SparseArray;
import b5.r;
import c4.a0;
import c4.b0;
import c4.c0;
import c4.d0;
import com.google.android.exoplayer.MediaFormat;
import com.unity3d.services.core.di.ServiceProvider;
import java.io.EOFException;
import java.io.IOException;
import java.util.ArrayList;
import n4.n;

/* JADX INFO: loaded from: classes.dex */
public final class g implements d0, d0.a, f, p.a {
    public static final ArrayList F;
    public int A;
    public long B;
    public boolean C;
    public int D;
    public int E;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f24226a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a5.h f24227b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final SparseArray<d> f24228c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Uri f24229d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a5.l f24230e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Handler f24231f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public volatile boolean f24232g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public volatile l f24233h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public volatile h4.a f24234i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f24235k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public MediaFormat[] f24236l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f24237m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean[] f24238n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean[] f24239o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean[] f24240p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f24241q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f24242r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public long f24243s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f24244t;
    public boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public long f24245v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public long f24246w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public p f24247x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public b f24248y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public IOException f24249z;

    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            c cVar = g.this.f24226a;
            if (cVar.f24260c != null) {
                cVar.f24260c = null;
            }
        }
    }

    public static class b implements p.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Uri f24251a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final a5.l f24252b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final c f24253c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final a5.h f24254d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final j f24255e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public volatile boolean f24256f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f24257g;

        public b(Uri uri, a5.l lVar, c cVar, a5.h hVar, long j) {
            this.f24251a = uri;
            this.f24252b = lVar;
            cVar.getClass();
            this.f24253c = cVar;
            this.f24254d = hVar;
            j jVar = new j();
            this.f24255e = jVar;
            jVar.f24265a = j;
            this.f24257g = true;
        }

        @Override // a5.p.c
        public final void a() throws Throwable {
            int iG = 0;
            while (iG == 0 && !this.f24256f) {
                i4.b bVar = null;
                try {
                    long j = this.f24255e.f24265a;
                    long jA = this.f24252b.a(new a5.g(this.f24251a, j, j, -1L, null, 0));
                    if (jA != -1) {
                        jA += j;
                    }
                    i4.b bVar2 = new i4.b(this.f24252b, j, jA);
                    try {
                        i4.e eVarA = this.f24253c.a(bVar2);
                        if (this.f24257g) {
                            eVarA.b();
                            this.f24257g = false;
                        }
                        while (iG == 0 && !this.f24256f) {
                            a5.h hVar = this.f24254d;
                            synchronized (hVar) {
                                while (hVar.a() > 16777216) {
                                    try {
                                        hVar.wait();
                                    } catch (Throwable th2) {
                                        throw th2;
                                    }
                                }
                            }
                            iG = eVarA.g(bVar2, this.f24255e);
                        }
                        if (iG == 1) {
                            iG = 0;
                        } else {
                            this.f24255e.f24265a = bVar2.f24215c;
                        }
                        r.d(this.f24252b);
                    } catch (Throwable th3) {
                        th = th3;
                        bVar = bVar2;
                        if (iG != 1 && bVar != null) {
                            this.f24255e.f24265a = bVar.f24215c;
                        }
                        r.d(this.f24252b);
                        throw th;
                    }
                } catch (Throwable th4) {
                    th = th4;
                }
            }
        }

        @Override // a5.p.c
        public final void b() {
            this.f24256f = true;
        }

        @Override // a5.p.c
        public final boolean c() {
            return this.f24256f;
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final i4.e[] f24258a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final g f24259b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public i4.e f24260c;

        public c(i4.e[] eVarArr, g gVar) {
            this.f24258a = eVarArr;
            this.f24259b = gVar;
        }

        public final i4.e a(i4.b bVar) throws InterruptedException, IOException {
            i4.e eVar = this.f24260c;
            if (eVar != null) {
                return eVar;
            }
            i4.e[] eVarArr = this.f24258a;
            for (i4.e eVar2 : eVarArr) {
                try {
                    if (eVar2.e(bVar)) {
                        this.f24260c = eVar2;
                        bVar.f24217e = 0;
                        break;
                    }
                } catch (EOFException unused) {
                } catch (Throwable th2) {
                    bVar.f24217e = 0;
                    throw th2;
                }
                bVar.f24217e = 0;
            }
            i4.e eVar3 = this.f24260c;
            if (eVar3 != null) {
                eVar3.f(this.f24259b);
                return this.f24260c;
            }
            StringBuilder sb2 = new StringBuilder("None of the available extractors (");
            int i10 = r.f4539a;
            StringBuilder sb3 = new StringBuilder();
            for (int i11 = 0; i11 < eVarArr.length; i11++) {
                sb3.append(eVarArr[i11].getClass().getSimpleName());
                if (i11 < eVarArr.length - 1) {
                    sb3.append(", ");
                }
            }
            sb2.append(sb3.toString());
            sb2.append(") could read the stream.");
            throw new e(sb2.toString());
        }
    }

    public class d extends i4.c {
        public d(a5.h hVar) {
            super(hVar);
        }

        @Override // i4.c, i4.m
        public final void g(long j, int i10, int i11, int i12, byte[] bArr) {
            super.g(j, i10, i11, i12, bArr);
            g.this.D++;
        }
    }

    public static final class e extends b0 {
    }

    static {
        ArrayList arrayList = new ArrayList();
        F = arrayList;
        try {
            byte[] bArr = p4.d.f30798b0;
            arrayList.add(p4.d.class.asSubclass(i4.e.class));
        } catch (ClassNotFoundException unused) {
        }
        try {
            ArrayList arrayList2 = F;
            int i10 = l4.d.f27211w;
            arrayList2.add(l4.d.class.asSubclass(i4.e.class));
        } catch (ClassNotFoundException unused2) {
        }
        try {
            ArrayList arrayList3 = F;
            int i11 = l4.e.f27237q;
            arrayList3.add(l4.e.class.asSubclass(i4.e.class));
        } catch (ClassNotFoundException unused3) {
        }
        try {
            ArrayList arrayList4 = F;
            int i12 = k4.c.f26210m;
            arrayList4.add(k4.c.class.asSubclass(i4.e.class));
        } catch (ClassNotFoundException unused4) {
        }
        try {
            ArrayList arrayList5 = F;
            int i13 = n4.b.f28618f;
            arrayList5.add(n4.b.class.asSubclass(i4.e.class));
        } catch (ClassNotFoundException unused5) {
        }
        try {
            ArrayList arrayList6 = F;
            int i14 = n.f28762p;
            arrayList6.add(n.class.asSubclass(i4.e.class));
        } catch (ClassNotFoundException unused6) {
        }
        try {
            ArrayList arrayList7 = F;
            int i15 = j4.b.f25518o;
            arrayList7.add(j4.b.class.asSubclass(i4.e.class));
        } catch (ClassNotFoundException unused7) {
        }
        try {
            F.add(m4.b.class.asSubclass(i4.e.class));
        } catch (ClassNotFoundException unused8) {
        }
        try {
            F.add(n4.l.class.asSubclass(i4.e.class));
        } catch (ClassNotFoundException unused9) {
        }
        try {
            F.add(o4.a.class.asSubclass(i4.e.class));
        } catch (ClassNotFoundException unused10) {
        }
        try {
            F.add(Class.forName("com.google.android.exoplayer.ext.flac.FlacExtractor").asSubclass(i4.e.class));
        } catch (ClassNotFoundException unused11) {
        }
    }

    public g(Uri uri, a5.l lVar, a5.h hVar, Handler handler, rg.a aVar, i4.e... eVarArr) {
        this.f24229d = uri;
        this.f24230e = lVar;
        this.f24231f = handler;
        this.f24227b = hVar;
        if (eVarArr.length == 0) {
            ArrayList arrayList = F;
            int size = arrayList.size();
            eVarArr = new i4.e[size];
            for (int i10 = 0; i10 < size; i10++) {
                try {
                    eVarArr[i10] = (i4.e) ((Class) arrayList.get(i10)).newInstance();
                } catch (IllegalAccessException e10) {
                    throw new IllegalStateException("Unexpected error creating default extractor", e10);
                } catch (InstantiationException e11) {
                    throw new IllegalStateException("Unexpected error creating default extractor", e11);
                }
            }
        }
        this.f24226a = new c(eVarArr, this);
        this.f24228c = new SparseArray<>();
        this.f24244t = Long.MIN_VALUE;
    }

    @Override // c4.d0.a
    public final void a() throws IOException {
        IOException iOException = this.f24249z;
        if (iOException == null) {
            return;
        }
        if (iOException instanceof e) {
            throw iOException;
        }
        if (this.A > ((this.f24233h == null || this.f24233h.c()) ? 3 : 6)) {
            throw this.f24249z;
        }
    }

    @Override // c4.d0.a
    public final MediaFormat b(int i10) {
        a1.h.f(this.j);
        return this.f24236l[i10];
    }

    @Override // c4.d0.a
    public final void c(long j) {
        a1.h.f(this.j);
        int i10 = 0;
        a1.h.f(this.f24235k > 0);
        if (!this.f24233h.c()) {
            j = 0;
        }
        long j10 = u() ? this.f24244t : this.f24242r;
        this.f24242r = j;
        this.f24243s = j;
        if (j10 == j) {
            return;
        }
        boolean zE = !u();
        for (int i11 = 0; zE && i11 < this.f24228c.size(); i11++) {
            zE &= this.f24228c.valueAt(i11).e(j);
        }
        if (!zE) {
            w(j);
        }
        while (true) {
            boolean[] zArr = this.f24239o;
            if (i10 >= zArr.length) {
                return;
            }
            zArr[i10] = true;
            i10++;
        }
    }

    @Override // i4.f
    public final void d(l lVar) {
        this.f24233h = lVar;
    }

    @Override // i4.f
    public final void e() {
        this.f24232g = true;
    }

    @Override // i4.f
    public final void f(h4.a aVar) {
        this.f24234i = aVar;
    }

    @Override // c4.d0.a
    public final long g() {
        if (this.C) {
            return -3L;
        }
        if (u()) {
            return this.f24244t;
        }
        long jMax = Long.MIN_VALUE;
        for (int i10 = 0; i10 < this.f24228c.size(); i10++) {
            jMax = Math.max(jMax, this.f24228c.valueAt(i10).f24224f);
        }
        return jMax == Long.MIN_VALUE ? this.f24242r : jMax;
    }

    @Override // c4.d0.a
    public final int getTrackCount() {
        return this.f24228c.size();
    }

    @Override // c4.d0.a
    public final long h(int i10) {
        boolean[] zArr = this.f24239o;
        if (!zArr[i10]) {
            return Long.MIN_VALUE;
        }
        zArr[i10] = false;
        return this.f24243s;
    }

    @Override // a5.p.a
    public final void i(p.c cVar) {
        if (this.f24235k > 0) {
            w(this.f24244t);
        } else {
            s();
            this.f24227b.f(0);
        }
    }

    @Override // c4.d0.a
    public final boolean j(long j) {
        if (this.j) {
            return true;
        }
        if (this.f24247x == null) {
            this.f24247x = new p("Loader:ExtractorSampleSource");
        }
        v();
        if (this.f24233h == null || !this.f24232g) {
            return false;
        }
        SparseArray<d> sparseArray = this.f24228c;
        for (int i10 = 0; i10 < sparseArray.size(); i10++) {
            if (sparseArray.valueAt(i10).f24225g == null) {
                return false;
            }
        }
        int size = this.f24228c.size();
        this.f24240p = new boolean[size];
        this.f24239o = new boolean[size];
        this.f24238n = new boolean[size];
        this.f24236l = new MediaFormat[size];
        this.f24237m = -1L;
        for (int i11 = 0; i11 < size; i11++) {
            MediaFormat mediaFormat = this.f24228c.valueAt(i11).f24225g;
            this.f24236l[i11] = mediaFormat;
            long j10 = mediaFormat.f9389e;
            if (j10 != -1 && j10 > this.f24237m) {
                this.f24237m = j10;
            }
        }
        this.j = true;
        return true;
    }

    @Override // i4.f
    public final m k(int i10) {
        SparseArray<d> sparseArray = this.f24228c;
        d dVar = sparseArray.get(i10);
        if (dVar != null) {
            return dVar;
        }
        d dVar2 = new d(this.f24227b);
        sparseArray.put(i10, dVar2);
        return dVar2;
    }

    @Override // a5.p.a
    public final void l(p.c cVar, IOException iOException) {
        this.f24249z = iOException;
        this.A = this.D <= this.E ? 1 + this.A : 1;
        this.B = SystemClock.elapsedRealtime();
        Handler handler = this.f24231f;
        if (handler != null) {
            handler.post(new h());
        }
        v();
    }

    @Override // c4.d0.a
    public final void m(int i10) {
        a1.h.f(this.j);
        a1.h.f(this.f24240p[i10]);
        int i11 = this.f24235k - 1;
        this.f24235k = i11;
        this.f24240p[i10] = false;
        if (i11 == 0) {
            this.f24242r = Long.MIN_VALUE;
            p pVar = this.f24247x;
            if (pVar.f395c) {
                pVar.a();
            } else {
                s();
                this.f24227b.f(0);
            }
        }
    }

    @Override // c4.d0.a
    public final void n(int i10, long j) {
        a1.h.f(this.j);
        a1.h.f(!this.f24240p[i10]);
        int i11 = this.f24235k + 1;
        this.f24235k = i11;
        this.f24240p[i10] = true;
        this.f24238n[i10] = true;
        this.f24239o[i10] = false;
        if (i11 == 1) {
            if (!this.f24233h.c()) {
                j = 0;
            }
            this.f24242r = j;
            this.f24243s = j;
            w(j);
        }
    }

    @Override // c4.d0
    public final d0.a o() {
        this.f24241q++;
        return this;
    }

    @Override // c4.d0.a
    public final int p(int i10, long j, a0 a0Var, c0 c0Var) {
        this.f24242r = j;
        if (this.f24239o[i10] || u()) {
            return -2;
        }
        d dVarValueAt = this.f24228c.valueAt(i10);
        if (this.f24238n[i10]) {
            a0Var.f4745a = dVarValueAt.f24225g;
            a0Var.f4746b = this.f24234i;
            this.f24238n[i10] = false;
            return -4;
        }
        if (!dVarValueAt.c(c0Var)) {
            return this.C ? -1 : -2;
        }
        long j10 = c0Var.f4753e;
        boolean z10 = j10 < this.f24243s;
        c0Var.f4752d = (z10 ? 134217728 : 0) | c0Var.f4752d;
        if (this.u) {
            this.f24246w = this.f24245v - j10;
            this.u = false;
        }
        c0Var.f4753e = j10 + this.f24246w;
        return -3;
    }

    @Override // c4.d0.a
    public final boolean q(int i10, long j) {
        SparseArray<d> sparseArray;
        a1.h.f(this.j);
        a1.h.f(this.f24240p[i10]);
        this.f24242r = j;
        int i11 = 0;
        while (true) {
            boolean[] zArr = this.f24240p;
            int length = zArr.length;
            sparseArray = this.f24228c;
            if (i11 >= length) {
                break;
            }
            if (!zArr[i11]) {
                d dVarValueAt = sparseArray.valueAt(i11);
                c0 c0Var = dVarValueAt.f24220b;
                k kVar = dVarValueAt.f24219a;
                while (kVar.b(c0Var) && c0Var.f4753e < j) {
                    kVar.a(kVar.f24268c.a());
                    dVarValueAt.f24221c = true;
                }
                dVarValueAt.f24222d = Long.MIN_VALUE;
            }
            i11++;
        }
        if (this.C) {
            return true;
        }
        v();
        if (u()) {
            return false;
        }
        return sparseArray.valueAt(i10).a();
    }

    @Override // a5.p.a
    public final void r(p.c cVar) {
        this.C = true;
    }

    @Override // c4.d0.a
    public final void release() {
        p pVar;
        a1.h.f(this.f24241q > 0);
        int i10 = this.f24241q - 1;
        this.f24241q = i10;
        if (i10 != 0 || (pVar = this.f24247x) == null) {
            return;
        }
        pVar.b(new a());
        this.f24247x = null;
    }

    public final void s() {
        int i10 = 0;
        while (true) {
            SparseArray<d> sparseArray = this.f24228c;
            if (i10 >= sparseArray.size()) {
                this.f24248y = null;
                this.f24249z = null;
                this.A = 0;
                return;
            }
            sparseArray.valueAt(i10).b();
            i10++;
        }
    }

    public final b t() {
        return new b(this.f24229d, this.f24230e, this.f24226a, this.f24227b, 0L);
    }

    public final boolean u() {
        return this.f24244t != Long.MIN_VALUE;
    }

    public final void v() {
        if (this.C || this.f24247x.f395c) {
            return;
        }
        IOException iOException = this.f24249z;
        int i10 = 0;
        if (iOException == null) {
            this.f24246w = 0L;
            this.u = false;
            if (this.j) {
                a1.h.f(u());
                long j = this.f24237m;
                if (j != -1 && this.f24244t >= j) {
                    this.C = true;
                    this.f24244t = Long.MIN_VALUE;
                    return;
                } else {
                    this.f24248y = new b(this.f24229d, this.f24230e, this.f24226a, this.f24227b, this.f24233h.h(this.f24244t));
                    this.f24244t = Long.MIN_VALUE;
                }
            } else {
                this.f24248y = t();
            }
            this.E = this.D;
            this.f24247x.c(this.f24248y, this);
            return;
        }
        if (iOException instanceof e) {
            return;
        }
        a1.h.f(this.f24248y != null);
        if (SystemClock.elapsedRealtime() - this.B >= Math.min((((long) this.A) - 1) * 1000, ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT)) {
            this.f24249z = null;
            if (!this.j) {
                while (i10 < this.f24228c.size()) {
                    this.f24228c.valueAt(i10).b();
                    i10++;
                }
                this.f24248y = t();
            } else if (!this.f24233h.c() && this.f24237m == -1) {
                while (i10 < this.f24228c.size()) {
                    this.f24228c.valueAt(i10).b();
                    i10++;
                }
                this.f24248y = t();
                this.f24245v = this.f24242r;
                this.u = true;
            }
            this.E = this.D;
            this.f24247x.c(this.f24248y, this);
        }
    }

    public final void w(long j) {
        this.f24244t = j;
        this.C = false;
        p pVar = this.f24247x;
        if (pVar.f395c) {
            pVar.a();
        } else {
            s();
            v();
        }
    }
}
