package j$.time;

import j$.util.Objects;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 implements j$.time.temporal.m, j$.time.chrono.j, Serializable {
    private static final long serialVersionUID = -6260982410461394882L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h f24603a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f24604b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ZoneId f24605c;

    public a0(h hVar, ZoneId zoneId, x xVar) {
        this.f24603a = hVar;
        this.f24604b = xVar;
        this.f24605c = zoneId;
    }

    public static a0 C(h hVar, ZoneId zoneId, x xVar) {
        Objects.requireNonNull(hVar, "localDateTime");
        Objects.requireNonNull(zoneId, "zone");
        if (zoneId instanceof x) {
            return new a0(hVar, zoneId, (x) zoneId);
        }
        j$.time.zone.f fVarC = zoneId.C();
        List listF = fVarC.f(hVar);
        if (listF.size() == 1) {
            xVar = (x) listF.get(0);
        } else if (listF.size() == 0) {
            Object objE = fVarC.e(hVar);
            j$.time.zone.b bVar = objE instanceof j$.time.zone.b ? (j$.time.zone.b) objE : null;
            hVar = hVar.I(Duration.i(bVar.f24816d.f24804b - bVar.f24815c.f24804b, 0).f24597a);
            xVar = bVar.f24816d;
        } else if (xVar == null || !listF.contains(xVar)) {
            xVar = (x) Objects.requireNonNull((x) listF.get(0), "offset");
        }
        return new a0(hVar, zoneId, xVar);
    }

    public static a0 o(long j, int i10, ZoneId zoneId) {
        x xVarD = zoneId.C().d(Instant.D(j, i10));
        return new a0(h.G(j, i10, xVarD), zoneId, xVarD);
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new s((byte) 6, this);
    }

    @Override // j$.time.chrono.j
    public final /* synthetic */ long B() {
        return j$.com.android.tools.r8.a.t(this);
    }

    @Override // j$.time.temporal.m
    /* JADX INFO: renamed from: D, reason: merged with bridge method [inline-methods] */
    public final a0 d(long j, j$.time.temporal.s sVar) {
        if (!(sVar instanceof j$.time.temporal.b)) {
            return (a0) sVar.i(this, j);
        }
        j$.time.temporal.b bVar = (j$.time.temporal.b) sVar;
        if (bVar.compareTo(j$.time.temporal.b.DAYS) >= 0 && bVar != j$.time.temporal.b.FOREVER) {
            return C(this.f24603a.d(j, sVar), this.f24605c, this.f24604b);
        }
        h hVarH = this.f24603a.d(j, sVar);
        x xVar = this.f24604b;
        ZoneId zoneId = this.f24605c;
        Objects.requireNonNull(hVarH, "localDateTime");
        Objects.requireNonNull(xVar, "offset");
        Objects.requireNonNull(zoneId, "zone");
        if (zoneId.C().f(hVarH).contains(xVar)) {
            return new a0(hVarH, zoneId, xVar);
        }
        hVarH.getClass();
        return o(j$.com.android.tools.r8.a.s(hVarH, xVar), hVarH.f24728b.f24738d, zoneId);
    }

    @Override // j$.time.chrono.j
    public final j$.time.chrono.m a() {
        return ((f) f()).a();
    }

    @Override // j$.time.chrono.j
    public final j b() {
        return this.f24603a.f24728b;
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m c(long j, j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return (a0) qVar.o(this, j);
        }
        j$.time.temporal.a aVar = (j$.time.temporal.a) qVar;
        int i10 = z.f24809a[aVar.ordinal()];
        if (i10 == 1) {
            return o(j, this.f24603a.f24728b.f24738d, this.f24605c);
        }
        if (i10 != 2) {
            return C(this.f24603a.c(j, qVar), this.f24605c, this.f24604b);
        }
        x xVarJ = x.J(aVar.f24763b.a(j, aVar));
        return (xVarJ.equals(this.f24604b) || !this.f24605c.C().f(this.f24603a).contains(xVarJ)) ? this : new a0(this.f24603a, this.f24605c, xVarJ);
    }

    @Override // java.lang.Comparable
    public final /* synthetic */ int compareTo(Object obj) {
        return j$.com.android.tools.r8.a.h(this, (j$.time.chrono.j) obj);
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
        if (obj instanceof a0) {
            a0 a0Var = (a0) obj;
            if (this.f24603a.equals(a0Var.f24603a) && this.f24604b.equals(a0Var.f24604b) && this.f24605c.equals(a0Var.f24605c)) {
                return true;
            }
        }
        return false;
    }

    @Override // j$.time.chrono.j
    public final j$.time.chrono.b f() {
        return this.f24603a.f24727a;
    }

    @Override // j$.time.chrono.j
    public final x g() {
        return this.f24604b;
    }

    public final int hashCode() {
        return (this.f24603a.hashCode() ^ this.f24604b.f24804b) ^ Integer.rotateLeft(this.f24605c.hashCode(), 3);
    }

    @Override // j$.time.temporal.n
    public final int i(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return j$.com.android.tools.r8.a.j(this, qVar);
        }
        int i10 = z.f24809a[((j$.time.temporal.a) qVar).ordinal()];
        if (i10 != 1) {
            return i10 != 2 ? this.f24603a.i(qVar) : this.f24604b.f24804b;
        }
        throw new j$.time.temporal.t("Invalid field 'InstantSeconds' for get() method, use getLong() instead");
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m j(f fVar) {
        return C(h.F(fVar, this.f24603a.f24728b), this.f24605c, this.f24604b);
    }

    @Override // j$.time.temporal.n
    public final j$.time.temporal.u k(j$.time.temporal.q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return (qVar == j$.time.temporal.a.INSTANT_SECONDS || qVar == j$.time.temporal.a.OFFSET_SECONDS) ? ((j$.time.temporal.a) qVar).f24763b : this.f24603a.k(qVar);
        }
        return qVar.j(this);
    }

    @Override // j$.time.temporal.n
    public final Object l(j$.time.format.b bVar) {
        return bVar == j$.time.temporal.r.f24786f ? this.f24603a.f24727a : j$.com.android.tools.r8.a.q(this, bVar);
    }

    @Override // j$.time.chrono.j
    public final j$.time.chrono.e p() {
        return this.f24603a;
    }

    @Override // j$.time.chrono.j
    public final j$.time.chrono.j r(ZoneId zoneId) {
        Objects.requireNonNull(zoneId, "zone");
        return this.f24605c.equals(zoneId) ? this : C(this.f24603a, zoneId, this.f24604b);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m s(long j, j$.time.temporal.b bVar) {
        return j == Long.MIN_VALUE ? d(Long.MAX_VALUE, bVar).d(1L, bVar) : d(-j, bVar);
    }

    public final String toString() {
        String str = this.f24603a.toString() + this.f24604b.f24805c;
        x xVar = this.f24604b;
        ZoneId zoneId = this.f24605c;
        if (xVar == zoneId) {
            return str;
        }
        return str + "[" + zoneId.toString() + "]";
    }

    @Override // j$.time.chrono.j
    public final ZoneId v() {
        return this.f24605c;
    }

    @Override // j$.time.temporal.n
    public final long w(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.l(this);
        }
        int i10 = z.f24809a[((j$.time.temporal.a) qVar).ordinal()];
        if (i10 != 1) {
            return i10 != 2 ? this.f24603a.w(qVar) : this.f24604b.f24804b;
        }
        return j$.com.android.tools.r8.a.t(this);
    }
}
