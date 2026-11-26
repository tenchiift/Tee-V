package j$.time;

import j$.util.Objects;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class p implements j$.time.temporal.m, j$.time.temporal.o, Comparable, Serializable {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ int f24747c = 0;
    private static final long serialVersionUID = 2287754244819255394L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h f24748a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f24749b;

    static {
        h hVar = h.f24725c;
        x xVar = x.f24803h;
        hVar.getClass();
        new p(hVar, xVar);
        h hVar2 = h.f24726d;
        x xVar2 = x.f24802g;
        hVar2.getClass();
        new p(hVar2, xVar2);
    }

    public p(h hVar, x xVar) {
        this.f24748a = (h) Objects.requireNonNull(hVar, "dateTime");
        this.f24749b = (x) Objects.requireNonNull(xVar, "offset");
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new s((byte) 10, this);
    }

    @Override // j$.time.temporal.m
    /* JADX INFO: renamed from: C, reason: merged with bridge method [inline-methods] */
    public final p d(long j, j$.time.temporal.s sVar) {
        return sVar instanceof j$.time.temporal.b ? D(this.f24748a.d(j, sVar), this.f24749b) : (p) sVar.i(this, j);
    }

    public final p D(h hVar, x xVar) {
        return (this.f24748a == hVar && this.f24749b.equals(xVar)) ? this : new p(hVar, xVar);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m c(long j, j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return (p) qVar.o(this, j);
        }
        j$.time.temporal.a aVar = (j$.time.temporal.a) qVar;
        int i10 = o.f24746a[aVar.ordinal()];
        if (i10 != 1) {
            return i10 != 2 ? D(this.f24748a.c(j, qVar), this.f24749b) : D(this.f24748a, x.J(aVar.f24763b.a(j, aVar)));
        }
        Instant instantD = Instant.D(j, this.f24748a.f24728b.f24738d);
        x xVar = this.f24749b;
        Objects.requireNonNull(instantD, "instant");
        Objects.requireNonNull(xVar, "zone");
        x xVarD = xVar.C().d(instantD);
        return new p(h.G(instantD.f24600a, instantD.f24601b, xVarD), xVarD);
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        int iCompare;
        p pVar = (p) obj;
        if (this.f24749b.equals(pVar.f24749b)) {
            iCompare = this.f24748a.compareTo(pVar.f24748a);
        } else {
            h hVar = this.f24748a;
            x xVar = this.f24749b;
            hVar.getClass();
            long jS = j$.com.android.tools.r8.a.s(hVar, xVar);
            h hVar2 = pVar.f24748a;
            x xVar2 = pVar.f24749b;
            hVar2.getClass();
            iCompare = Long.compare(jS, j$.com.android.tools.r8.a.s(hVar2, xVar2));
            if (iCompare == 0) {
                iCompare = this.f24748a.f24728b.f24738d - pVar.f24748a.f24728b.f24738d;
            }
        }
        return iCompare == 0 ? this.f24748a.compareTo(pVar.f24748a) : iCompare;
    }

    @Override // j$.time.temporal.n
    public final boolean e(j$.time.temporal.q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return true;
        }
        return qVar != null && qVar.i(this);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof p) {
            p pVar = (p) obj;
            if (this.f24748a.equals(pVar.f24748a) && this.f24749b.equals(pVar.f24749b)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return this.f24748a.hashCode() ^ this.f24749b.f24804b;
    }

    @Override // j$.time.temporal.n
    public final int i(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return j$.time.temporal.r.a(this, qVar);
        }
        int i10 = o.f24746a[((j$.time.temporal.a) qVar).ordinal()];
        if (i10 != 1) {
            return i10 != 2 ? this.f24748a.i(qVar) : this.f24749b.f24804b;
        }
        throw new j$.time.temporal.t("Invalid field 'InstantSeconds' for get() method, use getLong() instead");
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m j(f fVar) {
        h hVar = this.f24748a;
        return D(hVar.L(fVar, hVar.f24728b), this.f24749b);
    }

    @Override // j$.time.temporal.n
    public final j$.time.temporal.u k(j$.time.temporal.q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return (qVar == j$.time.temporal.a.INSTANT_SECONDS || qVar == j$.time.temporal.a.OFFSET_SECONDS) ? ((j$.time.temporal.a) qVar).f24763b : this.f24748a.k(qVar);
        }
        return qVar.j(this);
    }

    @Override // j$.time.temporal.n
    public final Object l(j$.time.format.b bVar) {
        if (bVar == j$.time.temporal.r.f24784d || bVar == j$.time.temporal.r.f24785e) {
            return this.f24749b;
        }
        if (bVar == j$.time.temporal.r.f24781a) {
            return null;
        }
        if (bVar == j$.time.temporal.r.f24786f) {
            return this.f24748a.f24727a;
        }
        if (bVar == j$.time.temporal.r.f24787g) {
            return this.f24748a.f24728b;
        }
        if (bVar == j$.time.temporal.r.f24782b) {
            return j$.time.chrono.t.f24652c;
        }
        return bVar == j$.time.temporal.r.f24783c ? j$.time.temporal.b.NANOS : bVar.a(this);
    }

    @Override // j$.time.temporal.o
    public final j$.time.temporal.m o(j$.time.temporal.m mVar) {
        return mVar.c(this.f24748a.f24727a.x(), j$.time.temporal.a.EPOCH_DAY).c(this.f24748a.f24728b.N(), j$.time.temporal.a.NANO_OF_DAY).c(this.f24749b.f24804b, j$.time.temporal.a.OFFSET_SECONDS);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m s(long j, j$.time.temporal.b bVar) {
        return j == Long.MIN_VALUE ? d(Long.MAX_VALUE, bVar).d(1L, bVar) : d(-j, bVar);
    }

    public final String toString() {
        return this.f24748a.toString() + this.f24749b.f24805c;
    }

    @Override // j$.time.temporal.n
    public final long w(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.l(this);
        }
        int i10 = o.f24746a[((j$.time.temporal.a) qVar).ordinal()];
        if (i10 != 1) {
            return i10 != 2 ? this.f24748a.w(qVar) : this.f24749b.f24804b;
        }
        h hVar = this.f24748a;
        x xVar = this.f24749b;
        hVar.getClass();
        return j$.com.android.tools.r8.a.s(hVar, xVar);
    }
}
