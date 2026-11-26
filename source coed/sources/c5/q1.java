package c5;

import android.net.Uri;
import android.util.Pair;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public abstract class q1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f5213a = new a();

    public class a extends q1 {
        @Override // c5.q1
        public final int b(Object obj) {
            return -1;
        }

        @Override // c5.q1
        public final b f(int i10, b bVar, boolean z10) {
            throw new IndexOutOfBoundsException();
        }

        @Override // c5.q1
        public final int h() {
            return 0;
        }

        @Override // c5.q1
        public final Object l(int i10) {
            throw new IndexOutOfBoundsException();
        }

        @Override // c5.q1
        public final c m(int i10, c cVar, long j) {
            throw new IndexOutOfBoundsException();
        }

        @Override // c5.q1
        public final int o() {
            return 0;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Object f5214a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Object f5215b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f5216c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f5217d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f5218e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f5219f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public h6.a f5220g = h6.a.f23843c;

        public final long a(int i10, int i11) {
            h6.a.C0240a c0240aA = this.f5220g.a(i10);
            if (c0240aA.f23847a != -1) {
                return c0240aA.f23850d[i11];
            }
            return -9223372036854775807L;
        }

        public final int b(long j) {
            h6.a.C0240a c0240aA;
            int i10;
            h6.a aVar = this.f5220g;
            long j10 = this.f5217d;
            int i11 = aVar.f23845a;
            if (j != Long.MIN_VALUE && (j10 == -9223372036854775807L || j < j10)) {
                int i12 = 0;
                while (i12 < i11) {
                    aVar.a(i12).getClass();
                    aVar.a(i12).getClass();
                    if (0 > j && ((i10 = (c0240aA = aVar.a(i12)).f23847a) == -1 || c0240aA.a(-1) < i10)) {
                        break;
                    }
                    i12++;
                }
                if (i12 < i11) {
                    return i12;
                }
            }
            return -1;
        }

        public final int c(int i10) {
            return this.f5220g.a(i10).a(-1);
        }

        public final boolean d(int i10) {
            this.f5220g.a(i10).getClass();
            return false;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || !b.class.equals(obj.getClass())) {
                return false;
            }
            b bVar = (b) obj;
            return d7.j0.a(this.f5214a, bVar.f5214a) && d7.j0.a(this.f5215b, bVar.f5215b) && this.f5216c == bVar.f5216c && this.f5217d == bVar.f5217d && this.f5218e == bVar.f5218e && this.f5219f == bVar.f5219f && d7.j0.a(this.f5220g, bVar.f5220g);
        }

        public final int hashCode() {
            Object obj = this.f5214a;
            int iHashCode = (217 + (obj == null ? 0 : obj.hashCode())) * 31;
            Object obj2 = this.f5215b;
            int iHashCode2 = (((iHashCode + (obj2 != null ? obj2.hashCode() : 0)) * 31) + this.f5216c) * 31;
            long j = this.f5217d;
            int i10 = (iHashCode2 + ((int) (j ^ (j >>> 32)))) * 31;
            long j10 = this.f5218e;
            return this.f5220g.hashCode() + ((((i10 + ((int) (j10 ^ (j10 >>> 32)))) * 31) + (this.f5219f ? 1 : 0)) * 31);
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public static final Object f5221r = new Object();

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public static final t0 f5222s;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        @Deprecated
        public Object f5224b;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Object f5226d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f5227e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public long f5228f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public long f5229g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f5230h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f5231i;

        @Deprecated
        public boolean j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public t0.e f5232k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public boolean f5233l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public long f5234m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public long f5235n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public int f5236o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public int f5237p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public long f5238q;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Object f5223a = f5221r;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public t0 f5225c = f5222s;

        static {
            List list = Collections.EMPTY_LIST;
            Map map = Collections.EMPTY_MAP;
            Uri uri = Uri.EMPTY;
            f5222s = new t0("com.google.android.exoplayer2.Timeline", new t0.c(Long.MIN_VALUE), uri != null ? new t0.f(uri, null, null, null, list, list, null) : null, new t0.e(-9223372036854775807L, -9223372036854775807L, -9223372036854775807L, -3.4028235E38f, -3.4028235E38f), u0.f5273s);
        }

        public final boolean a() {
            d7.a.d(this.j == (this.f5232k != null));
            return this.f5232k != null;
        }

        public final void b(Object obj, t0 t0Var, Object obj2, long j, long j10, long j11, boolean z10, boolean z11, t0.e eVar, long j12, long j13, int i10, int i11, long j14) {
            t0.f fVar;
            this.f5223a = obj;
            this.f5225c = t0Var != null ? t0Var : f5222s;
            this.f5224b = (t0Var == null || (fVar = t0Var.f5244b) == null) ? null : fVar.f5271e;
            this.f5226d = obj2;
            this.f5227e = j;
            this.f5228f = j10;
            this.f5229g = j11;
            this.f5230h = z10;
            this.f5231i = z11;
            this.j = eVar != null;
            this.f5232k = eVar;
            this.f5234m = j12;
            this.f5235n = j13;
            this.f5236o = i10;
            this.f5237p = i11;
            this.f5238q = j14;
            this.f5233l = false;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || !c.class.equals(obj.getClass())) {
                return false;
            }
            c cVar = (c) obj;
            return d7.j0.a(this.f5223a, cVar.f5223a) && d7.j0.a(this.f5225c, cVar.f5225c) && d7.j0.a(this.f5226d, cVar.f5226d) && d7.j0.a(this.f5232k, cVar.f5232k) && this.f5227e == cVar.f5227e && this.f5228f == cVar.f5228f && this.f5229g == cVar.f5229g && this.f5230h == cVar.f5230h && this.f5231i == cVar.f5231i && this.f5233l == cVar.f5233l && this.f5234m == cVar.f5234m && this.f5235n == cVar.f5235n && this.f5236o == cVar.f5236o && this.f5237p == cVar.f5237p && this.f5238q == cVar.f5238q;
        }

        public final int hashCode() {
            int iHashCode = (this.f5225c.hashCode() + ((this.f5223a.hashCode() + 217) * 31)) * 31;
            Object obj = this.f5226d;
            int iHashCode2 = (iHashCode + (obj == null ? 0 : obj.hashCode())) * 31;
            t0.e eVar = this.f5232k;
            int iHashCode3 = (iHashCode2 + (eVar != null ? eVar.hashCode() : 0)) * 31;
            long j = this.f5227e;
            int i10 = (iHashCode3 + ((int) (j ^ (j >>> 32)))) * 31;
            long j10 = this.f5228f;
            int i11 = (i10 + ((int) (j10 ^ (j10 >>> 32)))) * 31;
            long j11 = this.f5229g;
            int i12 = (((((((i11 + ((int) (j11 ^ (j11 >>> 32)))) * 31) + (this.f5230h ? 1 : 0)) * 31) + (this.f5231i ? 1 : 0)) * 31) + (this.f5233l ? 1 : 0)) * 31;
            long j12 = this.f5234m;
            int i13 = (i12 + ((int) (j12 ^ (j12 >>> 32)))) * 31;
            long j13 = this.f5235n;
            int i14 = (((((i13 + ((int) (j13 ^ (j13 >>> 32)))) * 31) + this.f5236o) * 31) + this.f5237p) * 31;
            long j14 = this.f5238q;
            return i14 + ((int) (j14 ^ (j14 >>> 32)));
        }
    }

    public int a(boolean z10) {
        return p() ? -1 : 0;
    }

    public abstract int b(Object obj);

    public int c(boolean z10) {
        if (p()) {
            return -1;
        }
        return o() - 1;
    }

    public final int d(int i10, b bVar, c cVar, int i11, boolean z10) {
        int i12 = f(i10, bVar, false).f5216c;
        if (m(i12, cVar, 0L).f5237p != i10) {
            return i10 + 1;
        }
        int iE = e(i12, i11, z10);
        if (iE == -1) {
            return -1;
        }
        return m(iE, cVar, 0L).f5236o;
    }

    public int e(int i10, int i11, boolean z10) {
        if (i11 == 0) {
            if (i10 == c(z10)) {
                return -1;
            }
            return i10 + 1;
        }
        if (i11 == 1) {
            return i10;
        }
        if (i11 == 2) {
            return i10 == c(z10) ? a(z10) : i10 + 1;
        }
        throw new IllegalStateException();
    }

    public boolean equals(Object obj) {
        if (this != obj) {
            if (obj instanceof q1) {
                q1 q1Var = (q1) obj;
                if (q1Var.o() == o() && q1Var.h() == h()) {
                    c cVar = new c();
                    b bVar = new b();
                    c cVar2 = new c();
                    b bVar2 = new b();
                    int i10 = 0;
                    while (true) {
                        if (i10 >= o()) {
                            for (int i11 = 0; i11 < h(); i11++) {
                                if (!f(i11, bVar, true).equals(q1Var.f(i11, bVar2, true))) {
                                    break;
                                }
                            }
                        } else {
                            if (!m(i10, cVar, 0L).equals(q1Var.m(i10, cVar2, 0L))) {
                                break;
                            }
                            i10++;
                        }
                    }
                }
            }
            return false;
        }
        return true;
    }

    public abstract b f(int i10, b bVar, boolean z10);

    public b g(Object obj, b bVar) {
        return f(b(obj), bVar, true);
    }

    public abstract int h();

    public int hashCode() {
        c cVar = new c();
        b bVar = new b();
        int iO = o() + 217;
        for (int i10 = 0; i10 < o(); i10++) {
            iO = (iO * 31) + m(i10, cVar, 0L).hashCode();
        }
        int iH = h() + (iO * 31);
        for (int i11 = 0; i11 < h(); i11++) {
            iH = (iH * 31) + f(i11, bVar, true).hashCode();
        }
        return iH;
    }

    public final Pair<Object, Long> i(c cVar, b bVar, int i10, long j) {
        Pair<Object, Long> pairJ = j(cVar, bVar, i10, j, 0L);
        pairJ.getClass();
        return pairJ;
    }

    public final Pair<Object, Long> j(c cVar, b bVar, int i10, long j, long j10) {
        d7.a.c(i10, o());
        m(i10, cVar, j10);
        if (j == -9223372036854775807L) {
            j = cVar.f5234m;
            if (j == -9223372036854775807L) {
                return null;
            }
        }
        int i11 = cVar.f5236o;
        f(i11, bVar, false);
        while (i11 < cVar.f5237p && bVar.f5218e != j) {
            int i12 = i11 + 1;
            if (f(i12, bVar, false).f5218e > j) {
                break;
            }
            i11 = i12;
        }
        f(i11, bVar, true);
        long jMin = j - bVar.f5218e;
        long j11 = bVar.f5217d;
        if (j11 != -9223372036854775807L) {
            jMin = Math.min(jMin, j11 - 1);
        }
        long jMax = Math.max(0L, jMin);
        if (jMax == 9) {
            d7.p.b("XXX", "YYY");
        }
        Object obj = bVar.f5215b;
        obj.getClass();
        return Pair.create(obj, Long.valueOf(jMax));
    }

    public int k(int i10, int i11, boolean z10) {
        if (i11 == 0) {
            if (i10 == a(z10)) {
                return -1;
            }
            return i10 - 1;
        }
        if (i11 == 1) {
            return i10;
        }
        if (i11 == 2) {
            return i10 == a(z10) ? c(z10) : i10 - 1;
        }
        throw new IllegalStateException();
    }

    public abstract Object l(int i10);

    public abstract c m(int i10, c cVar, long j);

    public final void n(int i10, c cVar) {
        m(i10, cVar, 0L);
    }

    public abstract int o();

    public final boolean p() {
        return o() == 0;
    }
}
