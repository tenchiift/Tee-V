package j$.time.chrono;

import j$.util.Objects;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class g implements e, j$.time.temporal.m, j$.time.temporal.o, Serializable {
    private static final long serialVersionUID = 4556003607393004514L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final transient b f24619a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final transient j$.time.j f24620b;

    public g(b bVar, j$.time.j jVar) {
        Objects.requireNonNull(bVar, "date");
        Objects.requireNonNull(jVar, "time");
        this.f24619a = bVar;
        this.f24620b = jVar;
    }

    public static g C(m mVar, j$.time.temporal.m mVar2) {
        g gVar = (g) mVar2;
        if (mVar.equals(gVar.f24619a.a())) {
            return gVar;
        }
        throw new ClassCastException("Chronology mismatch, required: " + mVar.h() + ", actual: " + gVar.f24619a.a().h());
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new f0((byte) 2, this);
    }

    @Override // j$.time.temporal.m
    /* JADX INFO: renamed from: D, reason: merged with bridge method [inline-methods] */
    public final g d(long j, j$.time.temporal.s sVar) {
        if (!(sVar instanceof j$.time.temporal.b)) {
            return C(this.f24619a.a(), sVar.i(this, j));
        }
        switch (f.f24616a[((j$.time.temporal.b) sVar).ordinal()]) {
            case 1:
                return E(this.f24619a, 0L, 0L, 0L, j);
            case 2:
                g gVarG = G(this.f24619a.d(j / 86400000000L, (j$.time.temporal.s) j$.time.temporal.b.DAYS), this.f24620b);
                return gVarG.E(gVarG.f24619a, 0L, 0L, 0L, (j % 86400000000L) * 1000);
            case 3:
                g gVarG2 = G(this.f24619a.d(j / 86400000, (j$.time.temporal.s) j$.time.temporal.b.DAYS), this.f24620b);
                return gVarG2.E(gVarG2.f24619a, 0L, 0L, 0L, (j % 86400000) * 1000000);
            case 4:
                return E(this.f24619a, 0L, 0L, j, 0L);
            case 5:
                return E(this.f24619a, 0L, j, 0L, 0L);
            case 6:
                return E(this.f24619a, j, 0L, 0L, 0L);
            case 7:
                g gVarG3 = G(this.f24619a.d(j / 256, (j$.time.temporal.s) j$.time.temporal.b.DAYS), this.f24620b);
                return gVarG3.E(gVarG3.f24619a, (j % 256) * 12, 0L, 0L, 0L);
            default:
                return G(this.f24619a.d(j, sVar), this.f24620b);
        }
    }

    public final g E(b bVar, long j, long j10, long j11, long j12) {
        if ((j | j10 | j11 | j12) == 0) {
            return G(bVar, this.f24620b);
        }
        long j13 = j / 24;
        long j14 = ((j % 24) * 3600000000000L) + ((j10 % 1440) * 60000000000L) + ((j11 % 86400) * 1000000000) + (j12 % 86400000000000L);
        long jN = this.f24620b.N();
        long j15 = j14 + jN;
        long jA = j$.com.android.tools.r8.a.A(j15, 86400000000000L) + j13 + (j10 / 1440) + (j11 / 86400) + (j12 / 86400000000000L);
        long jZ = j$.com.android.tools.r8.a.z(j15, 86400000000000L);
        return G(bVar.d(jA, (j$.time.temporal.s) j$.time.temporal.b.DAYS), jZ == jN ? this.f24620b : j$.time.j.G(jZ));
    }

    @Override // j$.time.temporal.m
    /* JADX INFO: renamed from: F, reason: merged with bridge method [inline-methods] */
    public final g c(long j, j$.time.temporal.q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return ((j$.time.temporal.a) qVar).w() ? G(this.f24619a, this.f24620b.c(j, qVar)) : G(this.f24619a.c(j, qVar), this.f24620b);
        }
        return C(this.f24619a.a(), qVar.o(this, j));
    }

    public final g G(j$.time.temporal.m mVar, j$.time.j jVar) {
        b bVar = this.f24619a;
        return (bVar == mVar && this.f24620b == jVar) ? this : new g(d.C(bVar.a(), mVar), jVar);
    }

    @Override // j$.time.chrono.e
    public final m a() {
        return this.f24619a.a();
    }

    @Override // j$.time.chrono.e
    public final j$.time.j b() {
        return this.f24620b;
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
        return (obj instanceof e) && j$.com.android.tools.r8.a.g(this, (e) obj) == 0;
    }

    @Override // j$.time.chrono.e
    public final b f() {
        return this.f24619a;
    }

    public final int hashCode() {
        return this.f24619a.hashCode() ^ this.f24620b.hashCode();
    }

    @Override // j$.time.temporal.n
    public final int i(j$.time.temporal.q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return ((j$.time.temporal.a) qVar).w() ? this.f24620b.i(qVar) : this.f24619a.i(qVar);
        }
        return k(qVar).a(w(qVar), qVar);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m j(j$.time.f fVar) {
        return G(fVar, this.f24620b);
    }

    @Override // j$.time.temporal.n
    public final j$.time.temporal.u k(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.j(this);
        }
        if (!((j$.time.temporal.a) qVar).w()) {
            return this.f24619a.k(qVar);
        }
        j$.time.j jVar = this.f24620b;
        jVar.getClass();
        return j$.time.temporal.r.d(jVar, qVar);
    }

    @Override // j$.time.temporal.n
    public final /* synthetic */ Object l(j$.time.format.b bVar) {
        return j$.com.android.tools.r8.a.p(this, bVar);
    }

    @Override // j$.time.chrono.e
    public final j m(j$.time.x xVar) {
        return l.C(xVar, null, this);
    }

    @Override // j$.time.temporal.o
    public final j$.time.temporal.m o(j$.time.temporal.m mVar) {
        return mVar.c(f().x(), j$.time.temporal.a.EPOCH_DAY).c(b().N(), j$.time.temporal.a.NANO_OF_DAY);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m s(long j, j$.time.temporal.b bVar) {
        return C(this.f24619a.a(), j$.time.temporal.r.b(this, j, bVar));
    }

    public final String toString() {
        return this.f24619a.toString() + "T" + this.f24620b.toString();
    }

    @Override // j$.time.temporal.n
    public final long w(j$.time.temporal.q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return ((j$.time.temporal.a) qVar).w() ? this.f24620b.w(qVar) : this.f24619a.w(qVar);
        }
        return qVar.l(this);
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: z */
    public final /* synthetic */ int compareTo(e eVar) {
        return j$.com.android.tools.r8.a.g(this, eVar);
    }
}
