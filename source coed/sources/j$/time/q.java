package j$.time;

import j$.util.Objects;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class q implements j$.time.temporal.m, j$.time.temporal.o, Comparable, Serializable {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ int f24750c = 0;
    private static final long serialVersionUID = 7264499704384272492L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j f24751a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f24752b;

    static {
        j jVar = j.f24731e;
        x xVar = x.f24803h;
        jVar.getClass();
        new q(jVar, xVar);
        j jVar2 = j.f24732f;
        x xVar2 = x.f24802g;
        jVar2.getClass();
        new q(jVar2, xVar2);
    }

    public q(j jVar, x xVar) {
        this.f24751a = (j) Objects.requireNonNull(jVar, "time");
        this.f24752b = (x) Objects.requireNonNull(xVar, "offset");
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new s((byte) 9, this);
    }

    @Override // j$.time.temporal.m
    /* JADX INFO: renamed from: C, reason: merged with bridge method [inline-methods] */
    public final q d(long j, j$.time.temporal.s sVar) {
        return sVar instanceof j$.time.temporal.b ? D(this.f24751a.d(j, sVar), this.f24752b) : (q) sVar.i(this, j);
    }

    public final q D(j jVar, x xVar) {
        return (this.f24751a == jVar && this.f24752b.equals(xVar)) ? this : new q(jVar, xVar);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m c(long j, j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return (q) qVar.o(this, j);
        }
        if (qVar != j$.time.temporal.a.OFFSET_SECONDS) {
            return D(this.f24751a.c(j, qVar), this.f24752b);
        }
        j$.time.temporal.a aVar = (j$.time.temporal.a) qVar;
        return D(this.f24751a, x.J(aVar.f24763b.a(j, aVar)));
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        int iCompare;
        q qVar = (q) obj;
        return (this.f24752b.equals(qVar.f24752b) || (iCompare = Long.compare(this.f24751a.N() - (((long) this.f24752b.f24804b) * 1000000000), qVar.f24751a.N() - (((long) qVar.f24752b.f24804b) * 1000000000))) == 0) ? this.f24751a.compareTo(qVar.f24751a) : iCompare;
    }

    @Override // j$.time.temporal.n
    public final boolean e(j$.time.temporal.q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return ((j$.time.temporal.a) qVar).w() || qVar == j$.time.temporal.a.OFFSET_SECONDS;
        }
        return qVar != null && qVar.i(this);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof q) {
            q qVar = (q) obj;
            if (this.f24751a.equals(qVar.f24751a) && this.f24752b.equals(qVar.f24752b)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return this.f24751a.hashCode() ^ this.f24752b.f24804b;
    }

    @Override // j$.time.temporal.n
    public final int i(j$.time.temporal.q qVar) {
        return j$.time.temporal.r.a(this, qVar);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m j(f fVar) {
        return (q) j$.com.android.tools.r8.a.a(fVar, this);
    }

    @Override // j$.time.temporal.n
    public final j$.time.temporal.u k(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.j(this);
        }
        if (qVar == j$.time.temporal.a.OFFSET_SECONDS) {
            return ((j$.time.temporal.a) qVar).f24763b;
        }
        j jVar = this.f24751a;
        jVar.getClass();
        return j$.time.temporal.r.d(jVar, qVar);
    }

    @Override // j$.time.temporal.n
    public final Object l(j$.time.format.b bVar) {
        if (bVar == j$.time.temporal.r.f24784d || bVar == j$.time.temporal.r.f24785e) {
            return this.f24752b;
        }
        if (((bVar == j$.time.temporal.r.f24781a) || (bVar == j$.time.temporal.r.f24782b)) || bVar == j$.time.temporal.r.f24786f) {
            return null;
        }
        if (bVar == j$.time.temporal.r.f24787g) {
            return this.f24751a;
        }
        return bVar == j$.time.temporal.r.f24783c ? j$.time.temporal.b.NANOS : bVar.a(this);
    }

    @Override // j$.time.temporal.o
    public final j$.time.temporal.m o(j$.time.temporal.m mVar) {
        return mVar.c(this.f24751a.N(), j$.time.temporal.a.NANO_OF_DAY).c(this.f24752b.f24804b, j$.time.temporal.a.OFFSET_SECONDS);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m s(long j, j$.time.temporal.b bVar) {
        return j == Long.MIN_VALUE ? d(Long.MAX_VALUE, bVar).d(1L, bVar) : d(-j, bVar);
    }

    public final String toString() {
        return this.f24751a.toString() + this.f24752b.f24805c;
    }

    @Override // j$.time.temporal.n
    public final long w(j$.time.temporal.q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return qVar == j$.time.temporal.a.OFFSET_SECONDS ? this.f24752b.f24804b : this.f24751a.w(qVar);
        }
        return qVar.l(this);
    }
}
