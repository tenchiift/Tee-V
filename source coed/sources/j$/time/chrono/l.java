package j$.time.chrono;

import j$.time.Duration;
import j$.time.Instant;
import j$.time.ZoneId;
import j$.util.Objects;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class l implements j, Serializable {
    private static final long serialVersionUID = -5261813987200935591L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final transient g f24633a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final transient j$.time.x f24634b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final transient ZoneId f24635c;

    public l(ZoneId zoneId, j$.time.x xVar, g gVar) {
        this.f24633a = (g) Objects.requireNonNull(gVar, "dateTime");
        this.f24634b = (j$.time.x) Objects.requireNonNull(xVar, "offset");
        this.f24635c = (ZoneId) Objects.requireNonNull(zoneId, "zone");
    }

    public static l C(ZoneId zoneId, j$.time.x xVar, g gVar) {
        Objects.requireNonNull(gVar, "localDateTime");
        Objects.requireNonNull(zoneId, "zone");
        if (zoneId instanceof j$.time.x) {
            return new l(zoneId, (j$.time.x) zoneId, gVar);
        }
        j$.time.zone.f fVarC = zoneId.C();
        j$.time.h hVarD = j$.time.h.D(gVar);
        List listF = fVarC.f(hVarD);
        if (listF.size() == 1) {
            xVar = (j$.time.x) listF.get(0);
        } else if (listF.size() == 0) {
            Object objE = fVarC.e(hVarD);
            j$.time.zone.b bVar = objE instanceof j$.time.zone.b ? (j$.time.zone.b) objE : null;
            gVar = gVar.E(gVar.f24619a, 0L, 0L, Duration.i(bVar.f24816d.f24804b - bVar.f24815c.f24804b, 0).f24597a, 0L);
            xVar = bVar.f24816d;
        } else {
            if (xVar == null || !listF.contains(xVar)) {
                xVar = (j$.time.x) listF.get(0);
            }
            gVar = gVar;
        }
        Objects.requireNonNull(xVar, "offset");
        return new l(zoneId, xVar, gVar);
    }

    public static l o(m mVar, j$.time.temporal.m mVar2) {
        l lVar = (l) mVar2;
        if (mVar.equals(lVar.a())) {
            return lVar;
        }
        throw new ClassCastException("Chronology mismatch, required: " + mVar.h() + ", actual: " + lVar.a().h());
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new f0((byte) 3, this);
    }

    @Override // j$.time.chrono.j
    public final /* synthetic */ long B() {
        return j$.com.android.tools.r8.a.t(this);
    }

    @Override // j$.time.temporal.m
    /* JADX INFO: renamed from: D, reason: merged with bridge method [inline-methods] */
    public final l d(long j, j$.time.temporal.s sVar) {
        if (!(sVar instanceof j$.time.temporal.b)) {
            return o(a(), sVar.i(this, j));
        }
        return o(a(), this.f24633a.d(j, sVar).o(this));
    }

    @Override // j$.time.chrono.j
    public final m a() {
        return f().a();
    }

    @Override // j$.time.chrono.j
    public final j$.time.j b() {
        return ((g) p()).b();
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m c(long j, j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return o(a(), qVar.o(this, j));
        }
        j$.time.temporal.a aVar = (j$.time.temporal.a) qVar;
        int i10 = k.f24631a[aVar.ordinal()];
        if (i10 == 1) {
            return d(j - j$.com.android.tools.r8.a.t(this), j$.time.temporal.b.SECONDS);
        }
        if (i10 != 2) {
            return C(this.f24635c, this.f24634b, this.f24633a.c(j, qVar));
        }
        j$.time.x xVarJ = j$.time.x.J(aVar.f24763b.a(j, aVar));
        g gVar = this.f24633a;
        gVar.getClass();
        Instant instantD = Instant.D(j$.com.android.tools.r8.a.s(gVar, xVarJ), gVar.f24620b.f24738d);
        ZoneId zoneId = this.f24635c;
        m mVarA = a();
        j$.time.x xVarD = zoneId.C().d(instantD);
        Objects.requireNonNull(xVarD, "offset");
        return new l(zoneId, xVarD, (g) mVarA.u(j$.time.h.G(instantD.f24600a, instantD.f24601b, xVarD)));
    }

    @Override // java.lang.Comparable
    public final /* synthetic */ int compareTo(Object obj) {
        return j$.com.android.tools.r8.a.h(this, (j) obj);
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
        return (obj instanceof j) && j$.com.android.tools.r8.a.h(this, (j) obj) == 0;
    }

    @Override // j$.time.chrono.j
    public final b f() {
        return ((g) p()).f();
    }

    @Override // j$.time.chrono.j
    public final j$.time.x g() {
        return this.f24634b;
    }

    public final int hashCode() {
        return (this.f24633a.hashCode() ^ this.f24634b.f24804b) ^ Integer.rotateLeft(this.f24635c.hashCode(), 3);
    }

    @Override // j$.time.temporal.n
    public final /* synthetic */ int i(j$.time.temporal.q qVar) {
        return j$.com.android.tools.r8.a.j(this, qVar);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m j(j$.time.f fVar) {
        return o(a(), fVar.o(this));
    }

    @Override // j$.time.temporal.n
    public final j$.time.temporal.u k(j$.time.temporal.q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return (qVar == j$.time.temporal.a.INSTANT_SECONDS || qVar == j$.time.temporal.a.OFFSET_SECONDS) ? ((j$.time.temporal.a) qVar).f24763b : ((g) p()).k(qVar);
        }
        return qVar.j(this);
    }

    @Override // j$.time.temporal.n
    public final /* synthetic */ Object l(j$.time.format.b bVar) {
        return j$.com.android.tools.r8.a.q(this, bVar);
    }

    @Override // j$.time.chrono.j
    public final e p() {
        return this.f24633a;
    }

    @Override // j$.time.chrono.j
    public final j r(ZoneId zoneId) {
        return C(zoneId, this.f24634b, this.f24633a);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m s(long j, j$.time.temporal.b bVar) {
        return o(a(), j$.time.temporal.r.b(this, j, bVar));
    }

    public final String toString() {
        String str = this.f24633a.toString() + this.f24634b.f24805c;
        j$.time.x xVar = this.f24634b;
        ZoneId zoneId = this.f24635c;
        if (xVar == zoneId) {
            return str;
        }
        return str + "[" + zoneId.toString() + "]";
    }

    @Override // j$.time.chrono.j
    public final ZoneId v() {
        return this.f24635c;
    }

    @Override // j$.time.temporal.n
    public final long w(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.l(this);
        }
        int i10 = i.f24628a[((j$.time.temporal.a) qVar).ordinal()];
        if (i10 != 1) {
            return i10 != 2 ? ((g) p()).w(qVar) : g().f24804b;
        }
        return B();
    }
}
