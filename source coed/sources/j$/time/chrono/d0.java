package j$.time.chrono;

import j$.util.Objects;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;

/* JADX INFO: loaded from: classes2.dex */
public final class d0 extends d {
    private static final long serialVersionUID = 1300372329181994526L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final transient j$.time.f f24614a;

    public d0(j$.time.f fVar) {
        Objects.requireNonNull(fVar, "isoDate");
        this.f24614a = fVar;
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new f0((byte) 7, this);
    }

    @Override // j$.time.chrono.d
    public final n D() {
        return J() >= 1 ? e0.ROC : e0.BEFORE_ROC;
    }

    @Override // j$.time.chrono.d
    /* JADX INFO: renamed from: E */
    public final b s(long j, j$.time.temporal.s sVar) {
        return (d0) super.s(j, sVar);
    }

    @Override // j$.time.chrono.d
    public final b F(long j) {
        return L(this.f24614a.N(j));
    }

    @Override // j$.time.chrono.d
    public final b G(long j) {
        return L(this.f24614a.O(j));
    }

    @Override // j$.time.chrono.d
    public final b H(long j) {
        return L(this.f24614a.P(j));
    }

    @Override // j$.time.chrono.d
    /* JADX INFO: renamed from: I */
    public final b j(j$.time.temporal.o oVar) {
        return (d0) super.j(oVar);
    }

    public final int J() {
        return this.f24614a.f24672a - 1911;
    }

    /* JADX WARN: Code duplicated, block: B:16:0x004a  */
    /* JADX WARN: Code duplicated, block: B:18:0x005c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:19:0x005e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:22:0x006b  */
    /* JADX WARN: Code duplicated, block: B:24:0x007c  */
    /* JADX WARN: Code duplicated, block: B:26:0x0089  */
    /* JADX WARN: Code duplicated, block: B:28:0x0092  */
    /* JADX WARN: Code duplicated, block: B:29:0x0095  */
    @Override // j$.time.chrono.d, j$.time.temporal.m
    /* JADX INFO: renamed from: K, reason: merged with bridge method [inline-methods] */
    public final d0 c(long j, j$.time.temporal.q qVar) {
        int iA;
        int i10;
        int i11;
        if (!(qVar instanceof j$.time.temporal.a)) {
            return (d0) super.c(j, qVar);
        }
        j$.time.temporal.a aVar = (j$.time.temporal.a) qVar;
        if (w(aVar) == j) {
            return this;
        }
        int[] iArr = c0.f24613a;
        int i12 = iArr[aVar.ordinal()];
        if (i12 == 4) {
            iA = b0.f24611c.j(aVar).a(j, aVar);
            i10 = iArr[aVar.ordinal()];
            if (i10 != 4) {
                j$.time.f fVar = this.f24614a;
                if (J() >= 1) {
                    i11 = iA + 1911;
                } else {
                    i11 = 1912 - iA;
                }
                return L(fVar.U(i11));
            }
            if (i10 != 6) {
                return L(this.f24614a.U(iA + 1911));
            }
            if (i10 == 7) {
                return L(this.f24614a.U(1912 - J()));
            }
        } else {
            if (i12 == 5) {
                b0.f24611c.j(aVar).b(j, aVar);
                long J = ((long) J()) * 12;
                j$.time.f fVar2 = this.f24614a;
                return L(fVar2.O(j - ((J + ((long) fVar2.f24673b)) - 1)));
            }
            if (i12 == 6 || i12 == 7) {
                iA = b0.f24611c.j(aVar).a(j, aVar);
                i10 = iArr[aVar.ordinal()];
                if (i10 != 4) {
                    j$.time.f fVar3 = this.f24614a;
                    if (J() >= 1) {
                        i11 = iA + 1911;
                    } else {
                        i11 = 1912 - iA;
                    }
                    return L(fVar3.U(i11));
                }
                if (i10 != 6) {
                    return L(this.f24614a.U(iA + 1911));
                }
                if (i10 == 7) {
                    return L(this.f24614a.U(1912 - J()));
                }
            }
        }
        return L(this.f24614a.c(j, qVar));
    }

    public final d0 L(j$.time.f fVar) {
        return fVar.equals(this.f24614a) ? this : new d0(fVar);
    }

    @Override // j$.time.chrono.b
    public final m a() {
        return b0.f24611c;
    }

    @Override // j$.time.chrono.d, j$.time.chrono.b, j$.time.temporal.m
    public final b d(long j, j$.time.temporal.s sVar) {
        return (d0) super.d(j, sVar);
    }

    @Override // j$.time.chrono.d, j$.time.temporal.m
    public final j$.time.temporal.m d(long j, j$.time.temporal.s sVar) {
        return (d0) super.d(j, sVar);
    }

    @Override // j$.time.chrono.d
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof d0) {
            return this.f24614a.equals(((d0) obj).f24614a);
        }
        return false;
    }

    @Override // j$.time.chrono.d, j$.time.chrono.b
    public final int hashCode() {
        b0.f24611c.getClass();
        return this.f24614a.hashCode() ^ (-1990173233);
    }

    @Override // j$.time.chrono.d, j$.time.temporal.m
    public final j$.time.temporal.m j(j$.time.f fVar) {
        return (d0) super.j(fVar);
    }

    @Override // j$.time.chrono.d, j$.time.temporal.n
    public final j$.time.temporal.u k(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.j(this);
        }
        if (!j$.com.android.tools.r8.a.m(this, qVar)) {
            throw new j$.time.temporal.t(j$.time.b.a("Unsupported field: ", qVar));
        }
        j$.time.temporal.a aVar = (j$.time.temporal.a) qVar;
        int i10 = c0.f24613a[aVar.ordinal()];
        if (i10 == 1 || i10 == 2 || i10 == 3) {
            return this.f24614a.k(qVar);
        }
        if (i10 != 4) {
            return b0.f24611c.j(aVar);
        }
        j$.time.temporal.u uVar = j$.time.temporal.a.YEAR.f24763b;
        return j$.time.temporal.u.e(1L, J() <= 0 ? (-uVar.f24788a) + 1912 : uVar.f24791d - 1911);
    }

    @Override // j$.time.chrono.d, j$.time.temporal.m
    public final j$.time.temporal.m s(long j, j$.time.temporal.b bVar) {
        return (d0) super.s(j, bVar);
    }

    @Override // j$.time.temporal.n
    public final long w(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.l(this);
        }
        int i10 = c0.f24613a[((j$.time.temporal.a) qVar).ordinal()];
        if (i10 == 4) {
            int iJ = J();
            if (iJ < 1) {
                iJ = 1 - iJ;
            }
            return iJ;
        }
        if (i10 == 5) {
            return ((((long) J()) * 12) + ((long) this.f24614a.f24673b)) - 1;
        }
        if (i10 == 6) {
            return J();
        }
        if (i10 != 7) {
            return this.f24614a.w(qVar);
        }
        return J() < 1 ? 0 : 1;
    }

    @Override // j$.time.chrono.d, j$.time.chrono.b
    public final long x() {
        return this.f24614a.x();
    }

    @Override // j$.time.chrono.d, j$.time.chrono.b
    public final e y(j$.time.j jVar) {
        return new g(this, jVar);
    }
}
