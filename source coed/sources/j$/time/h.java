package j$.time;

import j$.util.Objects;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class h implements j$.time.temporal.m, j$.time.temporal.o, j$.time.chrono.e, Serializable {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final h f24725c = F(f.f24670d, j.f24731e);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final h f24726d = F(f.f24671e, j.f24732f);
    private static final long serialVersionUID = 6207766400415563566L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f f24727a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j f24728b;

    public h(f fVar, j jVar) {
        this.f24727a = fVar;
        this.f24728b = jVar;
    }

    public static h D(j$.time.temporal.n nVar) {
        if (nVar instanceof h) {
            return (h) nVar;
        }
        if (nVar instanceof a0) {
            return ((a0) nVar).f24603a;
        }
        if (nVar instanceof p) {
            return ((p) nVar).f24748a;
        }
        try {
            return new h(f.E(nVar), j.E(nVar));
        } catch (a e10) {
            throw new a("Unable to obtain LocalDateTime from TemporalAccessor: " + nVar + " of type " + nVar.getClass().getName(), e10);
        }
    }

    public static h F(f fVar, j jVar) {
        Objects.requireNonNull(fVar, "date");
        Objects.requireNonNull(jVar, "time");
        return new h(fVar, jVar);
    }

    public static h G(long j, int i10, x xVar) {
        Objects.requireNonNull(xVar, "offset");
        long j10 = i10;
        j$.time.temporal.a.NANO_OF_SECOND.s(j10);
        long j11 = j + ((long) xVar.f24804b);
        long j12 = 86400;
        return new h(f.L(j$.com.android.tools.r8.a.A(j11, j12)), j.G((((long) ((int) j$.com.android.tools.r8.a.z(j11, j12))) * 1000000000) + j10));
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new s((byte) 5, this);
    }

    public final int C(h hVar) {
        int iC = this.f24727a.C(hVar.f24727a);
        return iC == 0 ? this.f24728b.compareTo(hVar.f24728b) : iC;
    }

    public final boolean E(j$.time.chrono.e eVar) {
        if (eVar instanceof h) {
            return C((h) eVar) < 0;
        }
        long jX = this.f24727a.x();
        long jX2 = eVar.f().x();
        if (jX >= jX2) {
            return jX == jX2 && this.f24728b.N() < eVar.b().N();
        }
        return true;
    }

    @Override // j$.time.temporal.m
    /* JADX INFO: renamed from: H, reason: merged with bridge method [inline-methods] */
    public final h d(long j, j$.time.temporal.s sVar) {
        if (!(sVar instanceof j$.time.temporal.b)) {
            return (h) sVar.i(this, j);
        }
        switch (g.f24724a[((j$.time.temporal.b) sVar).ordinal()]) {
            case 1:
                return J(this.f24727a, 0L, 0L, 0L, j);
            case 2:
                h hVarL = L(this.f24727a.N(j / 86400000000L), this.f24728b);
                return hVarL.J(hVarL.f24727a, 0L, 0L, 0L, (j % 86400000000L) * 1000);
            case 3:
                h hVarL2 = L(this.f24727a.N(j / 86400000), this.f24728b);
                return hVarL2.J(hVarL2.f24727a, 0L, 0L, 0L, (j % 86400000) * 1000000);
            case 4:
                return I(j);
            case 5:
                return J(this.f24727a, 0L, j, 0L, 0L);
            case 6:
                return J(this.f24727a, j, 0L, 0L, 0L);
            case 7:
                h hVarL3 = L(this.f24727a.N(j / 256), this.f24728b);
                return hVarL3.J(hVarL3.f24727a, (j % 256) * 12, 0L, 0L, 0L);
            default:
                return L(this.f24727a.d(j, sVar), this.f24728b);
        }
    }

    public final h I(long j) {
        return J(this.f24727a, 0L, 0L, j, 0L);
    }

    public final h J(f fVar, long j, long j10, long j11, long j12) {
        if ((j | j10 | j11 | j12) == 0) {
            return L(fVar, this.f24728b);
        }
        long j13 = 1;
        long jN = this.f24728b.N();
        long j14 = ((((j % 24) * 3600000000000L) + ((j10 % 1440) * 60000000000L) + ((j11 % 86400) * 1000000000) + (j12 % 86400000000000L)) * j13) + jN;
        long jA = j$.com.android.tools.r8.a.A(j14, 86400000000000L) + (((j / 24) + (j10 / 1440) + (j11 / 86400) + (j12 / 86400000000000L)) * j13);
        long jZ = j$.com.android.tools.r8.a.z(j14, 86400000000000L);
        return L(fVar.N(jA), jZ == jN ? this.f24728b : j.G(jZ));
    }

    @Override // j$.time.temporal.m
    /* JADX INFO: renamed from: K, reason: merged with bridge method [inline-methods] */
    public final h c(long j, j$.time.temporal.q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return ((j$.time.temporal.a) qVar).w() ? L(this.f24727a, this.f24728b.c(j, qVar)) : L(this.f24727a.c(j, qVar), this.f24728b);
        }
        return (h) qVar.o(this, j);
    }

    public final h L(f fVar, j jVar) {
        return (this.f24727a == fVar && this.f24728b == jVar) ? this : new h(fVar, jVar);
    }

    @Override // j$.time.chrono.e
    public final j$.time.chrono.m a() {
        return ((f) f()).a();
    }

    @Override // j$.time.chrono.e
    public final j b() {
        return this.f24728b;
    }

    @Override // j$.time.temporal.n
    public final boolean e(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar != null && qVar.i(this);
        }
        j$.time.temporal.a aVar = (j$.time.temporal.a) qVar;
        return aVar.isDateBased() || aVar.w();
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof h) {
            h hVar = (h) obj;
            if (this.f24727a.equals(hVar.f24727a) && this.f24728b.equals(hVar.f24728b)) {
                return true;
            }
        }
        return false;
    }

    @Override // j$.time.chrono.e
    public final j$.time.chrono.b f() {
        return this.f24727a;
    }

    public final int hashCode() {
        return this.f24727a.hashCode() ^ this.f24728b.hashCode();
    }

    @Override // j$.time.temporal.n
    public final int i(j$.time.temporal.q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return ((j$.time.temporal.a) qVar).w() ? this.f24728b.i(qVar) : this.f24727a.i(qVar);
        }
        return j$.time.temporal.r.a(this, qVar);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m j(f fVar) {
        return L(fVar, this.f24728b);
    }

    @Override // j$.time.temporal.n
    public final j$.time.temporal.u k(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.j(this);
        }
        if (!((j$.time.temporal.a) qVar).w()) {
            return this.f24727a.k(qVar);
        }
        j jVar = this.f24728b;
        jVar.getClass();
        return j$.time.temporal.r.d(jVar, qVar);
    }

    @Override // j$.time.temporal.n
    public final Object l(j$.time.format.b bVar) {
        return bVar == j$.time.temporal.r.f24786f ? this.f24727a : j$.com.android.tools.r8.a.p(this, bVar);
    }

    @Override // j$.time.chrono.e
    public final j$.time.chrono.j m(x xVar) {
        return a0.C(this, xVar, null);
    }

    @Override // j$.time.temporal.o
    public final j$.time.temporal.m o(j$.time.temporal.m mVar) {
        return mVar.c(((f) f()).x(), j$.time.temporal.a.EPOCH_DAY).c(b().N(), j$.time.temporal.a.NANO_OF_DAY);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m s(long j, j$.time.temporal.b bVar) {
        return j == Long.MIN_VALUE ? d(Long.MAX_VALUE, bVar).d(1L, bVar) : d(-j, bVar);
    }

    public final String toString() {
        return this.f24727a.toString() + "T" + this.f24728b.toString();
    }

    @Override // j$.time.temporal.n
    public final long w(j$.time.temporal.q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return ((j$.time.temporal.a) qVar).w() ? this.f24728b.w(qVar) : this.f24727a.w(qVar);
        }
        return qVar.l(this);
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: z, reason: merged with bridge method [inline-methods] */
    public final int compareTo(j$.time.chrono.e eVar) {
        return eVar instanceof h ? C((h) eVar) : j$.com.android.tools.r8.a.g(this, eVar);
    }
}
