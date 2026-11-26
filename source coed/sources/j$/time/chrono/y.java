package j$.time.chrono;

import java.io.InvalidObjectException;
import java.io.ObjectInputStream;

/* JADX INFO: loaded from: classes2.dex */
public final class y extends d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final j$.time.f f24657d = j$.time.f.K(1873, 1, 1);
    private static final long serialVersionUID = -305327627230580483L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final transient j$.time.f f24658a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final transient z f24659b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final transient int f24660c;

    /* JADX WARN: Code duplicated, block: B:10:0x0024  */
    /* JADX WARN: Code duplicated, block: B:9:0x0022  */
    public y(j$.time.f fVar) {
        boolean z10;
        j$.time.f fVar2 = f24657d;
        if (j$.time.b.b(fVar2)) {
            fVar.getClass();
            if (fVar.C(fVar2) < 0) {
                z10 = true;
            } else {
                z10 = false;
            }
        } else if (fVar.x() < fVar2.x()) {
            z10 = true;
        } else {
            z10 = false;
        }
        if (z10) {
            throw new j$.time.a("JapaneseDate before Meiji 6 is not supported");
        }
        z zVarH = z.h(fVar);
        this.f24659b = zVarH;
        this.f24660c = (fVar.f24672a - zVarH.f24664b.f24672a) + 1;
        this.f24658a = fVar;
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new f0((byte) 4, this);
    }

    @Override // j$.time.chrono.d
    public final n D() {
        return this.f24659b;
    }

    @Override // j$.time.chrono.d
    /* JADX INFO: renamed from: E */
    public final b s(long j, j$.time.temporal.s sVar) {
        return (y) super.s(j, sVar);
    }

    @Override // j$.time.chrono.d
    public final b F(long j) {
        return K(this.f24658a.N(j));
    }

    @Override // j$.time.chrono.d
    public final b G(long j) {
        return K(this.f24658a.O(j));
    }

    @Override // j$.time.chrono.d
    public final b H(long j) {
        return K(this.f24658a.P(j));
    }

    @Override // j$.time.chrono.d
    /* JADX INFO: renamed from: I */
    public final b j(j$.time.temporal.o oVar) {
        return (y) super.j(oVar);
    }

    @Override // j$.time.chrono.d, j$.time.temporal.m
    /* JADX INFO: renamed from: J, reason: merged with bridge method [inline-methods] */
    public final y c(long j, j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return (y) super.c(j, qVar);
        }
        j$.time.temporal.a aVar = (j$.time.temporal.a) qVar;
        if (w(aVar) == j) {
            return this;
        }
        int[] iArr = x.f24656a;
        int i10 = iArr[aVar.ordinal()];
        if (i10 == 3 || i10 == 8 || i10 == 9) {
            int iA = w.f24655c.j(aVar).a(j, aVar);
            int i11 = iArr[aVar.ordinal()];
            if (i11 == 3) {
                return L(this.f24659b, iA);
            }
            if (i11 == 8) {
                return L(z.q(iA), this.f24660c);
            }
            if (i11 == 9) {
                return K(this.f24658a.U(iA));
            }
        }
        return K(this.f24658a.c(j, qVar));
    }

    public final y K(j$.time.f fVar) {
        return fVar.equals(this.f24658a) ? this : new y(fVar);
    }

    public final y L(z zVar, int i10) {
        w.f24655c.getClass();
        if (zVar == null) {
            throw new ClassCastException("Era must be JapaneseEra");
        }
        int i11 = zVar.f24664b.f24672a;
        int i12 = (i11 + i10) - 1;
        if (i10 != 1 && (i12 < -999999999 || i12 > 999999999 || i12 < i11 || zVar != z.h(j$.time.f.K(i12, 1, 1)))) {
            throw new j$.time.a("Invalid yearOfEra value");
        }
        return K(this.f24658a.U(i12));
    }

    @Override // j$.time.chrono.b
    public final m a() {
        return w.f24655c;
    }

    @Override // j$.time.chrono.d, j$.time.chrono.b, j$.time.temporal.m
    public final b d(long j, j$.time.temporal.s sVar) {
        return (y) super.d(j, sVar);
    }

    @Override // j$.time.chrono.d, j$.time.temporal.m
    public final j$.time.temporal.m d(long j, j$.time.temporal.s sVar) {
        return (y) super.d(j, sVar);
    }

    @Override // j$.time.chrono.d, j$.time.chrono.b, j$.time.temporal.n
    public final boolean e(j$.time.temporal.q qVar) {
        if (qVar == j$.time.temporal.a.ALIGNED_DAY_OF_WEEK_IN_MONTH || qVar == j$.time.temporal.a.ALIGNED_DAY_OF_WEEK_IN_YEAR || qVar == j$.time.temporal.a.ALIGNED_WEEK_OF_MONTH || qVar == j$.time.temporal.a.ALIGNED_WEEK_OF_YEAR) {
            return false;
        }
        if (qVar instanceof j$.time.temporal.a) {
            return ((j$.time.temporal.a) qVar).isDateBased();
        }
        return qVar != null && qVar.i(this);
    }

    @Override // j$.time.chrono.d
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof y) {
            return this.f24658a.equals(((y) obj).f24658a);
        }
        return false;
    }

    @Override // j$.time.chrono.d, j$.time.chrono.b
    public final int hashCode() {
        w.f24655c.getClass();
        return this.f24658a.hashCode() ^ (-688086063);
    }

    @Override // j$.time.chrono.d, j$.time.temporal.m
    public final j$.time.temporal.m j(j$.time.f fVar) {
        return (y) super.j(fVar);
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0060  */
    /* JADX WARN: Code duplicated, block: B:27:0x0068  */
    /* JADX WARN: Code duplicated, block: B:28:0x006b  */
    @Override // j$.time.chrono.d, j$.time.temporal.n
    public final j$.time.temporal.u k(j$.time.temporal.q qVar) {
        int iH;
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.j(this);
        }
        if (!e(qVar)) {
            throw new j$.time.temporal.t(j$.time.b.a("Unsupported field: ", qVar));
        }
        j$.time.temporal.a aVar = (j$.time.temporal.a) qVar;
        int i10 = x.f24656a[aVar.ordinal()];
        if (i10 == 1) {
            return j$.time.temporal.u.e(1L, this.f24658a.J());
        }
        if (i10 != 2) {
            if (i10 != 3) {
                return w.f24655c.j(aVar);
            }
            z zVar = this.f24659b;
            int i11 = zVar.f24664b.f24672a;
            z zVarN = zVar.n();
            return zVarN != null ? j$.time.temporal.u.e(1L, (zVarN.f24664b.f24672a - i11) + 1) : j$.time.temporal.u.e(1L, 999999999 - i11);
        }
        z zVarN2 = this.f24659b.n();
        if (zVarN2 != null) {
            j$.time.f fVar = zVarN2.f24664b;
            if (fVar.f24672a == this.f24658a.f24672a) {
                iH = fVar.H() - 1;
            } else if (this.f24658a.I()) {
                iH = 366;
            } else {
                iH = 365;
            }
        } else if (this.f24658a.I()) {
            iH = 366;
        } else {
            iH = 365;
        }
        if (this.f24660c == 1) {
            iH -= this.f24659b.f24664b.H() - 1;
        }
        return j$.time.temporal.u.e(1L, iH);
    }

    @Override // j$.time.chrono.d, j$.time.temporal.m
    public final j$.time.temporal.m s(long j, j$.time.temporal.b bVar) {
        return (y) super.s(j, bVar);
    }

    @Override // j$.time.temporal.n
    public final long w(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.l(this);
        }
        switch (x.f24656a[((j$.time.temporal.a) qVar).ordinal()]) {
            case 2:
                return this.f24660c == 1 ? (this.f24658a.H() - this.f24659b.f24664b.H()) + 1 : this.f24658a.H();
            case 3:
                return this.f24660c;
            case 4:
            case 5:
            case 6:
            case 7:
                throw new j$.time.temporal.t(j$.time.b.a("Unsupported field: ", qVar));
            case 8:
                return this.f24659b.f24663a;
            default:
                return this.f24658a.w(qVar);
        }
    }

    @Override // j$.time.chrono.d, j$.time.chrono.b
    public final long x() {
        return this.f24658a.x();
    }

    @Override // j$.time.chrono.d, j$.time.chrono.b
    public final e y(j$.time.j jVar) {
        return new g(this, jVar);
    }
}
