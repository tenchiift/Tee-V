package c5;

import android.os.Handler;
import android.util.Pair;

/* JADX INFO: loaded from: classes.dex */
public final class y0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final q1.b f5341a = new q1.b();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final q1.c f5342b = new q1.c();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d5.a f5343c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Handler f5344d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f5345e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f5346f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f5347g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public v0 f5348h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public v0 f5349i;
    public v0 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f5350k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Object f5351l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f5352m;

    public y0(d5.a aVar, Handler handler) {
        this.f5343c = aVar;
        this.f5344d = handler;
    }

    public static g6.q.a m(q1 q1Var, Object obj, long j, long j10, q1.b bVar) {
        q1Var.g(obj, bVar);
        h6.a aVar = bVar.f5220g;
        int i10 = aVar.f23845a - 1;
        while (i10 >= 0 && j != Long.MIN_VALUE) {
            aVar.a(i10).getClass();
            if (j >= 0) {
                break;
            }
            i10--;
        }
        if (i10 < 0) {
            i10 = -1;
            break;
        }
        h6.a.C0240a c0240aA = aVar.a(i10);
        int i11 = c0240aA.f23847a;
        if (i11 != -1) {
            int i12 = 0;
            while (true) {
                if (i12 >= i11) {
                    i10 = -1;
                    break;
                }
                int i13 = c0240aA.f23849c[i12];
                if (i13 == 0 || i13 == 1) {
                    break;
                }
                i12++;
            }
        }
        if (i10 == -1) {
            return new g6.q.a(obj, j10, bVar.b(j));
        }
        return new g6.q.a(obj, i10, bVar.c(i10), j10, -1);
    }

    public final v0 a() {
        v0 v0Var = this.f5348h;
        if (v0Var == null) {
            return null;
        }
        if (v0Var == this.f5349i) {
            this.f5349i = v0Var.f5319l;
        }
        v0Var.f();
        int i10 = this.f5350k - 1;
        this.f5350k = i10;
        if (i10 == 0) {
            this.j = null;
            v0 v0Var2 = this.f5348h;
            this.f5351l = v0Var2.f5310b;
            this.f5352m = v0Var2.f5314f.f5324a.f23256d;
        }
        this.f5348h = this.f5348h.f5319l;
        j();
        return this.f5348h;
    }

    public final void b() {
        if (this.f5350k == 0) {
            return;
        }
        v0 v0Var = this.f5348h;
        d7.a.e(v0Var);
        this.f5351l = v0Var.f5310b;
        this.f5352m = v0Var.f5314f.f5324a.f23256d;
        while (v0Var != null) {
            v0Var.f();
            v0Var = v0Var.f5319l;
        }
        this.f5348h = null;
        this.j = null;
        this.f5349i = null;
        this.f5350k = 0;
        j();
    }

    public final w0 c(q1 q1Var, v0 v0Var, long j) {
        q1 q1Var2;
        q1.b bVar;
        Object obj;
        long j10;
        long j11;
        w0 w0Var = v0Var.f5314f;
        long j12 = v0Var.f5322o;
        long j13 = w0Var.f5328e;
        g6.q.a aVar = w0Var.f5324a;
        long j14 = (j12 + j13) - j;
        boolean z10 = w0Var.f5330g;
        q1.b bVar2 = this.f5341a;
        if (z10) {
            long j15 = 0;
            int iD = q1Var.d(q1Var.b(aVar.f23253a), this.f5341a, this.f5342b, this.f5346f, this.f5347g);
            if (iD == -1) {
                return null;
            }
            int i10 = q1Var.f(iD, bVar2, true).f5216c;
            Object obj2 = bVar2.f5215b;
            long j16 = aVar.f23256d;
            if (q1Var.m(i10, this.f5342b, 0L).f5236o == iD) {
                Pair<Object, Long> pairJ = q1Var.j(this.f5342b, this.f5341a, i10, -9223372036854775807L, Math.max(0L, j14));
                if (pairJ == null) {
                    return null;
                }
                Object obj3 = pairJ.first;
                long jLongValue = ((Long) pairJ.second).longValue();
                v0 v0Var2 = v0Var.f5319l;
                if (v0Var2 == null || !v0Var2.f5310b.equals(obj3)) {
                    j11 = this.f5345e;
                    this.f5345e = 1 + j11;
                } else {
                    j11 = v0Var2.f5314f.f5324a.f23256d;
                }
                j16 = j11;
                obj = obj3;
                j10 = jLongValue;
                j15 = -9223372036854775807L;
            } else {
                obj = obj2;
                j10 = 0;
            }
            return d(q1Var, m(q1Var, obj, j10, j16, this.f5341a), j15, j10);
        }
        Object obj4 = aVar.f23253a;
        int i11 = aVar.f23257e;
        q1Var.g(obj4, bVar2);
        if (!aVar.a()) {
            int iC = bVar2.c(i11);
            if (iC != bVar2.f5220g.a(i11).f23847a) {
                return e(q1Var, aVar.f23253a, aVar.f23257e, iC, w0Var.f5328e, aVar.f23256d);
            }
            q1Var.g(obj4, bVar2);
            bVar2.f5220g.a(i11).getClass();
            bVar2.f5220g.a(i11).getClass();
            return f(q1Var, aVar.f23253a, 0L, w0Var.f5328e, aVar.f23256d);
        }
        int i12 = aVar.f23254b;
        int i13 = bVar2.f5220g.a(i12).f23847a;
        if (i13 == -1) {
            return null;
        }
        int iA = bVar2.f5220g.a(i12).a(aVar.f23255c);
        if (iA < i13) {
            return e(q1Var, aVar.f23253a, i12, iA, w0Var.f5326c, aVar.f23256d);
        }
        long jLongValue2 = w0Var.f5326c;
        if (jLongValue2 == -9223372036854775807L) {
            q1Var2 = q1Var;
            Pair<Object, Long> pairJ2 = q1Var2.j(this.f5342b, bVar2, bVar2.f5216c, -9223372036854775807L, Math.max(0L, j14));
            bVar = bVar2;
            if (pairJ2 == null) {
                return null;
            }
            jLongValue2 = ((Long) pairJ2.second).longValue();
        } else {
            q1Var2 = q1Var;
            bVar = bVar2;
        }
        int i14 = aVar.f23254b;
        q1Var2.g(obj4, bVar);
        bVar.f5220g.a(i14).getClass();
        bVar.f5220g.a(i14).getClass();
        return f(q1Var2, aVar.f23253a, Math.max(0L, jLongValue2), w0Var.f5326c, aVar.f23256d);
    }

    public final w0 d(q1 q1Var, g6.q.a aVar, long j, long j10) {
        q1Var.g(aVar.f23253a, this.f5341a);
        return aVar.a() ? e(q1Var, aVar.f23253a, aVar.f23254b, aVar.f23255c, j, aVar.f23256d) : f(q1Var, aVar.f23253a, j10, j, aVar.f23256d);
    }

    public final w0 e(q1 q1Var, Object obj, int i10, int i11, long j, long j10) {
        g6.q.a aVar = new g6.q.a(obj, i10, i11, j10, -1);
        q1.b bVar = this.f5341a;
        long jA = q1Var.g(obj, bVar).a(i10, i11);
        if (i11 == bVar.c(i10)) {
            bVar.f5220g.getClass();
        }
        bVar.d(i10);
        long jMax = 0;
        if (jA != -9223372036854775807L && 0 >= jA) {
            jMax = Math.max(0L, jA - 1);
        }
        return new w0(aVar, jMax, j, -9223372036854775807L, jA, false, false, false, false);
    }

    public final w0 f(q1 q1Var, Object obj, long j, long j10, long j11) {
        long j12;
        long jMax = j;
        q1.b bVar = this.f5341a;
        q1Var.g(obj, bVar);
        int iB = bVar.b(jMax);
        g6.q.a aVar = new g6.q.a(obj, j11, iB);
        boolean z10 = !aVar.a() && iB == -1;
        boolean zI = i(q1Var, aVar);
        boolean zH = h(q1Var, aVar, z10);
        if (iB != -1) {
            bVar.d(iB);
        }
        if (iB != -1) {
            bVar.f5220g.a(iB).getClass();
            j12 = 0;
        } else {
            j12 = -9223372036854775807L;
        }
        long j13 = (j12 == -9223372036854775807L || j12 == Long.MIN_VALUE) ? bVar.f5217d : j12;
        if (j13 != -9223372036854775807L && jMax >= j13) {
            jMax = Math.max(0L, j13 - 1);
        }
        return new w0(aVar, jMax, j10, j12, j13, false, z10, zI, zH);
    }

    public final w0 g(q1 q1Var, w0 w0Var) {
        long j;
        long jA;
        g6.q.a aVar = w0Var.f5324a;
        boolean zA = aVar.a();
        int i10 = aVar.f23257e;
        boolean z10 = !zA && i10 == -1;
        int i11 = aVar.f23254b;
        boolean zI = i(q1Var, aVar);
        boolean zH = h(q1Var, aVar, z10);
        Object obj = aVar.f23253a;
        q1.b bVar = this.f5341a;
        q1Var.g(obj, bVar);
        if (aVar.a() || i10 == -1) {
            j = -9223372036854775807L;
        } else {
            bVar.f5220g.a(i10).getClass();
            j = 0;
        }
        if (aVar.a()) {
            jA = bVar.a(i11, aVar.f23255c);
        } else {
            jA = (j == -9223372036854775807L || j == Long.MIN_VALUE) ? bVar.f5217d : j;
        }
        if (aVar.a()) {
            bVar.d(i11);
        } else if (i10 != -1) {
            bVar.d(i10);
        }
        return new w0(aVar, w0Var.f5325b, w0Var.f5326c, j, jA, false, z10, zI, zH);
    }

    public final boolean h(q1 q1Var, g6.q.a aVar, boolean z10) {
        int iB = q1Var.b(aVar.f23253a);
        if (!q1Var.m(q1Var.f(iB, this.f5341a, false).f5216c, this.f5342b, 0L).f5231i) {
            if (q1Var.d(iB, this.f5341a, this.f5342b, this.f5346f, this.f5347g) == -1 && z10) {
                return true;
            }
        }
        return false;
    }

    public final boolean i(q1 q1Var, g6.q.a aVar) {
        boolean z10 = !aVar.a() && aVar.f23257e == -1;
        Object obj = aVar.f23253a;
        if (z10) {
            if (q1Var.m(q1Var.g(obj, this.f5341a).f5216c, this.f5342b, 0L).f5237p == q1Var.b(obj)) {
                return true;
            }
        }
        return false;
    }

    public final void j() {
        if (this.f5343c != null) {
            q9.r.b bVar = q9.r.f31581b;
            q9.r.a aVar = new q9.r.a();
            for (v0 v0Var = this.f5348h; v0Var != null; v0Var = v0Var.f5319l) {
                aVar.b(v0Var.f5314f.f5324a);
            }
            v0 v0Var2 = this.f5349i;
            this.f5344d.post(new x0(this, aVar, v0Var2 == null ? null : v0Var2.f5314f.f5324a, 0));
        }
    }

    public final boolean k(v0 v0Var) {
        boolean z10 = false;
        d7.a.d(v0Var != null);
        if (v0Var.equals(this.j)) {
            return false;
        }
        this.j = v0Var;
        while (true) {
            v0Var = v0Var.f5319l;
            if (v0Var == null) {
                break;
            }
            if (v0Var == this.f5349i) {
                this.f5349i = this.f5348h;
                z10 = true;
            }
            v0Var.f();
            this.f5350k--;
        }
        v0 v0Var2 = this.j;
        if (v0Var2.f5319l != null) {
            v0Var2.b();
            v0Var2.f5319l = null;
            v0Var2.c();
        }
        j();
        return z10;
    }

    public final g6.q.a l(q1 q1Var, Object obj, long j) {
        long j10;
        int iB;
        q1.b bVar = this.f5341a;
        int i10 = q1Var.g(obj, bVar).f5216c;
        Object obj2 = this.f5351l;
        if (obj2 == null || (iB = q1Var.b(obj2)) == -1 || q1Var.f(iB, bVar, false).f5216c != i10) {
            v0 v0Var = this.f5348h;
            while (true) {
                if (v0Var == null) {
                    v0 v0Var2 = this.f5348h;
                    while (true) {
                        if (v0Var2 != null) {
                            int iB2 = q1Var.b(v0Var2.f5310b);
                            if (iB2 != -1 && q1Var.f(iB2, bVar, false).f5216c == i10) {
                                j10 = v0Var2.f5314f.f5324a.f23256d;
                                break;
                            }
                            v0Var2 = v0Var2.f5319l;
                        } else {
                            j10 = this.f5345e;
                            this.f5345e = 1 + j10;
                            if (this.f5348h != null) {
                                break;
                            }
                            this.f5351l = obj;
                            this.f5352m = j10;
                            break;
                        }
                    }
                } else {
                    if (v0Var.f5310b.equals(obj)) {
                        j10 = v0Var.f5314f.f5324a.f23256d;
                        break;
                    }
                    v0Var = v0Var.f5319l;
                }
            }
        } else {
            j10 = this.f5352m;
        }
        return m(q1Var, obj, j, j10, this.f5341a);
    }

    public final boolean n(q1 q1Var) {
        q1 q1Var2;
        v0 v0Var;
        v0 v0Var2 = this.f5348h;
        if (v0Var2 == null) {
            return true;
        }
        int iB = q1Var.b(v0Var2.f5310b);
        while (true) {
            q1Var2 = q1Var;
            iB = q1Var2.d(iB, this.f5341a, this.f5342b, this.f5346f, this.f5347g);
            while (true) {
                v0Var = v0Var2.f5319l;
                if (v0Var == null || v0Var2.f5314f.f5330g) {
                    break;
                }
                v0Var2 = v0Var;
            }
            if (iB == -1 || v0Var == null || q1Var2.b(v0Var.f5310b) != iB) {
                break;
            }
            v0Var2 = v0Var;
            q1Var = q1Var2;
        }
        boolean zK = k(v0Var2);
        v0Var2.f5314f = g(q1Var2, v0Var2.f5314f);
        return !zK;
    }

    public final boolean o(q1 q1Var, long j, long j10) {
        boolean zK;
        w0 w0VarG;
        v0 v0Var = this.f5348h;
        v0 v0Var2 = null;
        while (v0Var != null) {
            w0 w0Var = v0Var.f5314f;
            if (v0Var2 != null) {
                w0 w0VarC = c(q1Var, v0Var2, j);
                if (w0VarC == null) {
                    zK = k(v0Var2);
                } else if (w0Var.f5325b == w0VarC.f5325b && w0Var.f5324a.equals(w0VarC.f5324a)) {
                    w0VarG = w0VarC;
                } else {
                    zK = k(v0Var2);
                }
                return !zK;
            }
            w0VarG = g(q1Var, w0Var);
            long j11 = w0VarG.f5328e;
            v0Var.f5314f = w0VarG.a(w0Var.f5326c);
            long j12 = w0Var.f5328e;
            if (j12 == -9223372036854775807L || j12 == j11) {
                v0Var2 = v0Var;
                v0Var = v0Var.f5319l;
            } else {
                v0Var.h();
                boolean z10 = v0Var == this.f5349i && !v0Var.f5314f.f5329f && (j10 == Long.MIN_VALUE || j10 >= ((j11 > (-9223372036854775807L) ? 1 : (j11 == (-9223372036854775807L) ? 0 : -1)) == 0 ? Long.MAX_VALUE : v0Var.f5322o + j11));
                if (k(v0Var) || z10) {
                    return false;
                }
            }
        }
        return true;
    }
}
