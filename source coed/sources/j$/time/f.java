package j$.time;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import j$.util.Objects;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class f implements j$.time.temporal.m, j$.time.temporal.o, j$.time.chrono.b, Serializable {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final f f24670d = K(-999999999, 1, 1);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final f f24671e = K(999999999, 12, 31);
    private static final long serialVersionUID = 2942565459149668126L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f24672a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final short f24673b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final short f24674c;

    static {
        K(1970, 1, 1);
    }

    public f(int i10, int i11, int i12) {
        this.f24672a = i10;
        this.f24673b = (short) i11;
        this.f24674c = (short) i12;
    }

    public static f D(int i10, int i11, int i12) {
        int i13 = 28;
        if (i12 > 28) {
            if (i11 != 2) {
                i13 = (i11 == 4 || i11 == 6 || i11 == 9 || i11 == 11) ? 30 : 31;
            } else {
                j$.time.chrono.t.f24652c.getClass();
                if (j$.time.chrono.t.j(i10)) {
                    i13 = 29;
                }
            }
            if (i12 > i13) {
                if (i12 == 29) {
                    throw new a("Invalid date 'February 29' as '" + i10 + "' is not a leap year");
                }
                throw new a("Invalid date '" + l.F(i11).name() + " " + i12 + "'");
            }
        }
        return new f(i10, i11, i12);
    }

    public static f E(j$.time.temporal.n nVar) {
        Objects.requireNonNull(nVar, "temporal");
        f fVar = (f) nVar.l(j$.time.temporal.r.f24786f);
        if (fVar != null) {
            return fVar;
        }
        throw new a("Unable to obtain LocalDate from TemporalAccessor: " + nVar + " of type " + nVar.getClass().getName());
    }

    public static f K(int i10, int i11, int i12) {
        j$.time.temporal.a.YEAR.s(i10);
        j$.time.temporal.a.MONTH_OF_YEAR.s(i11);
        j$.time.temporal.a.DAY_OF_MONTH.s(i12);
        return D(i10, i11, i12);
    }

    public static f L(long j) {
        long j10;
        j$.time.temporal.a.EPOCH_DAY.s(j);
        long j11 = 719468 + j;
        if (j11 < 0) {
            long j12 = ((j + 719469) / 146097) - 1;
            j10 = j12 * 400;
            j11 += (-j12) * 146097;
        } else {
            j10 = 0;
        }
        long j13 = ((j11 * 400) + 591) / 146097;
        long j14 = j11 - ((j13 / 400) + (((j13 / 4) + (j13 * 365)) - (j13 / 100)));
        if (j14 < 0) {
            j13--;
            j14 = j11 - ((j13 / 400) + (((j13 / 4) + (365 * j13)) - (j13 / 100)));
        }
        int i10 = (int) j14;
        int i11 = ((i10 * 5) + 2) / 153;
        int i12 = ((i11 + 2) % 12) + 1;
        int i13 = (i10 - (((i11 * 306) + 5) / 10)) + 1;
        long j15 = j13 + j10 + ((long) (i11 / 10));
        j$.time.temporal.a aVar = j$.time.temporal.a.YEAR;
        return new f(aVar.f24763b.a(j15, aVar), i12, i13);
    }

    public static f Q(int i10, int i11, int i12) {
        if (i11 == 2) {
            j$.time.chrono.t.f24652c.getClass();
            i12 = Math.min(i12, j$.time.chrono.t.j((long) i10) ? 29 : 28);
        } else if (i11 == 4 || i11 == 6 || i11 == 9 || i11 == 11) {
            i12 = Math.min(i12, 30);
        }
        return new f(i10, i11, i12);
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new s((byte) 3, this);
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: A, reason: merged with bridge method [inline-methods] */
    public final int compareTo(j$.time.chrono.b bVar) {
        return bVar instanceof f ? C((f) bVar) : j$.com.android.tools.r8.a.f(this, bVar);
    }

    public final int C(f fVar) {
        int i10 = this.f24672a - fVar.f24672a;
        if (i10 != 0) {
            return i10;
        }
        int i11 = this.f24673b - fVar.f24673b;
        return i11 == 0 ? this.f24674c - fVar.f24674c : i11;
    }

    public final int F(j$.time.temporal.q qVar) {
        switch (e.f24668a[((j$.time.temporal.a) qVar).ordinal()]) {
            case 1:
                return this.f24674c;
            case 2:
                return H();
            case 3:
                return ((this.f24674c - 1) / 7) + 1;
            case 4:
                int i10 = this.f24672a;
                return i10 >= 1 ? i10 : 1 - i10;
            case 5:
                return G().getValue();
            case 6:
                return ((this.f24674c - 1) % 7) + 1;
            case 7:
                return ((H() - 1) % 7) + 1;
            case 8:
                throw new j$.time.temporal.t("Invalid field 'EpochDay' for get() method, use getLong() instead");
            case 9:
                return ((H() - 1) / 7) + 1;
            case 10:
                return this.f24673b;
            case 11:
                throw new j$.time.temporal.t("Invalid field 'ProlepticMonth' for get() method, use getLong() instead");
            case 12:
                return this.f24672a;
            case 13:
                return this.f24672a >= 1 ? 1 : 0;
            default:
                throw new j$.time.temporal.t(b.a("Unsupported field: ", qVar));
        }
    }

    public final c G() {
        return c.C(((int) j$.com.android.tools.r8.a.z(x() + 3, 7)) + 1);
    }

    public final int H() {
        return (l.F(this.f24673b).C(I()) + this.f24674c) - 1;
    }

    public final boolean I() {
        j$.time.chrono.t tVar = j$.time.chrono.t.f24652c;
        long j = this.f24672a;
        tVar.getClass();
        return j$.time.chrono.t.j(j);
    }

    public final int J() {
        short s10 = this.f24673b;
        if (s10 != 2) {
            return (s10 == 4 || s10 == 6 || s10 == 9 || s10 == 11) ? 30 : 31;
        }
        return I() ? 29 : 28;
    }

    @Override // j$.time.temporal.m
    /* JADX INFO: renamed from: M, reason: merged with bridge method [inline-methods] */
    public final f d(long j, j$.time.temporal.s sVar) {
        if (!(sVar instanceof j$.time.temporal.b)) {
            return (f) sVar.i(this, j);
        }
        switch (e.f24669b[((j$.time.temporal.b) sVar).ordinal()]) {
            case 1:
                return N(j);
            case 2:
                return N(j$.com.android.tools.r8.a.v(j, 7));
            case 3:
                return O(j);
            case 4:
                return P(j);
            case 5:
                return P(j$.com.android.tools.r8.a.v(j, 10));
            case 6:
                return P(j$.com.android.tools.r8.a.v(j, 100));
            case 7:
                return P(j$.com.android.tools.r8.a.v(j, 1000));
            case 8:
                j$.time.temporal.a aVar = j$.time.temporal.a.ERA;
                return c(j$.com.android.tools.r8.a.w(w(aVar), j), aVar);
            default:
                throw new j$.time.temporal.t("Unsupported unit: " + sVar);
        }
    }

    public final f N(long j) {
        if (j == 0) {
            return this;
        }
        long j10 = ((long) this.f24674c) + j;
        if (j10 > 0) {
            if (j10 <= 28) {
                return new f(this.f24672a, this.f24673b, (int) j10);
            }
            if (j10 <= 59) {
                long J = J();
                if (j10 <= J) {
                    return new f(this.f24672a, this.f24673b, (int) j10);
                }
                short s10 = this.f24673b;
                if (s10 < 12) {
                    return new f(this.f24672a, s10 + 1, (int) (j10 - J));
                }
                j$.time.temporal.a.YEAR.s(this.f24672a + 1);
                return new f(this.f24672a + 1, 1, (int) (j10 - J));
            }
        }
        return L(j$.com.android.tools.r8.a.w(x(), j));
    }

    public final f O(long j) {
        if (j == 0) {
            return this;
        }
        long j10 = (((long) this.f24672a) * 12) + ((long) (this.f24673b - 1)) + j;
        j$.time.temporal.a aVar = j$.time.temporal.a.YEAR;
        long j11 = 12;
        return Q(aVar.f24763b.a(j$.com.android.tools.r8.a.A(j10, j11), aVar), ((int) j$.com.android.tools.r8.a.z(j10, j11)) + 1, this.f24674c);
    }

    public final f P(long j) {
        if (j == 0) {
            return this;
        }
        j$.time.temporal.a aVar = j$.time.temporal.a.YEAR;
        return Q(aVar.f24763b.a(((long) this.f24672a) + j, aVar), this.f24673b, this.f24674c);
    }

    @Override // j$.time.temporal.m
    /* JADX INFO: renamed from: R, reason: merged with bridge method [inline-methods] */
    public final f c(long j, j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return (f) qVar.o(this, j);
        }
        j$.time.temporal.a aVar = (j$.time.temporal.a) qVar;
        aVar.s(j);
        switch (e.f24668a[aVar.ordinal()]) {
            case 1:
                int i10 = (int) j;
                if (this.f24674c != i10) {
                    return K(this.f24672a, this.f24673b, i10);
                }
                return this;
            case 2:
                return T((int) j);
            case 3:
                return N(j$.com.android.tools.r8.a.v(j - w(j$.time.temporal.a.ALIGNED_WEEK_OF_MONTH), 7));
            case 4:
                if (this.f24672a < 1) {
                    j = 1 - j;
                }
                return U((int) j);
            case 5:
                return N(j - ((long) G().getValue()));
            case 6:
                return N(j - w(j$.time.temporal.a.ALIGNED_DAY_OF_WEEK_IN_MONTH));
            case 7:
                return N(j - w(j$.time.temporal.a.ALIGNED_DAY_OF_WEEK_IN_YEAR));
            case 8:
                return L(j);
            case 9:
                return N(j$.com.android.tools.r8.a.v(j - w(j$.time.temporal.a.ALIGNED_WEEK_OF_YEAR), 7));
            case 10:
                int i11 = (int) j;
                if (this.f24673b != i11) {
                    j$.time.temporal.a.MONTH_OF_YEAR.s(i11);
                    return Q(this.f24672a, i11, this.f24674c);
                }
                return this;
            case 11:
                return O(j - (((((long) this.f24672a) * 12) + ((long) this.f24673b)) - 1));
            case 12:
                return U((int) j);
            case 13:
                if (w(j$.time.temporal.a.ERA) != j) {
                    return U(1 - this.f24672a);
                }
                return this;
            default:
                throw new j$.time.temporal.t(b.a("Unsupported field: ", qVar));
        }
    }

    @Override // j$.time.temporal.m
    /* JADX INFO: renamed from: S, reason: merged with bridge method [inline-methods] */
    public final f j(j$.time.temporal.o oVar) {
        return oVar instanceof f ? (f) oVar : (f) oVar.o(this);
    }

    public final f T(int i10) {
        if (H() == i10) {
            return this;
        }
        int i11 = this.f24672a;
        long j = i11;
        j$.time.temporal.a.YEAR.s(j);
        j$.time.temporal.a.DAY_OF_YEAR.s(i10);
        j$.time.chrono.t.f24652c.getClass();
        boolean zJ = j$.time.chrono.t.j(j);
        if (i10 == 366 && !zJ) {
            throw new a("Invalid date 'DayOfYear 366' as '" + i11 + "' is not a leap year");
        }
        l lVarF = l.F(((i10 - 1) / 31) + 1);
        if (i10 > (lVarF.D(zJ) + lVarF.C(zJ)) - 1) {
            lVarF = l.f24740a[((((int) 1) + 12) + lVarF.ordinal()) % 12];
        }
        return new f(i11, lVarF.getValue(), (i10 - lVarF.C(zJ)) + 1);
    }

    public final f U(int i10) {
        if (this.f24672a == i10) {
            return this;
        }
        j$.time.temporal.a.YEAR.s(i10);
        return Q(i10, this.f24673b, this.f24674c);
    }

    @Override // j$.time.chrono.b
    public final j$.time.chrono.m a() {
        return j$.time.chrono.t.f24652c;
    }

    @Override // j$.time.temporal.n
    public final boolean e(j$.time.temporal.q qVar) {
        return j$.com.android.tools.r8.a.m(this, qVar);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof f) && C((f) obj) == 0;
    }

    @Override // j$.time.chrono.b
    public final int hashCode() {
        int i10 = this.f24672a;
        return (((i10 << 11) + (this.f24673b << 6)) + this.f24674c) ^ (i10 & (-2048));
    }

    @Override // j$.time.temporal.n
    public final int i(j$.time.temporal.q qVar) {
        return qVar instanceof j$.time.temporal.a ? F(qVar) : j$.time.temporal.r.a(this, qVar);
    }

    @Override // j$.time.temporal.n
    public final j$.time.temporal.u k(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.j(this);
        }
        j$.time.temporal.a aVar = (j$.time.temporal.a) qVar;
        if (!aVar.isDateBased()) {
            throw new j$.time.temporal.t(b.a("Unsupported field: ", qVar));
        }
        int i10 = e.f24668a[aVar.ordinal()];
        if (i10 == 1) {
            return j$.time.temporal.u.e(1L, J());
        }
        if (i10 == 2) {
            return j$.time.temporal.u.e(1L, I() ? 366 : 365);
        }
        if (i10 == 3) {
            return j$.time.temporal.u.e(1L, (l.F(this.f24673b) != l.FEBRUARY || I()) ? 5L : 4L);
        }
        if (i10 != 4) {
            return aVar.f24763b;
        }
        return this.f24672a <= 0 ? j$.time.temporal.u.e(1L, 1000000000L) : j$.time.temporal.u.e(1L, 999999999L);
    }

    @Override // j$.time.temporal.n
    public final Object l(j$.time.format.b bVar) {
        return bVar == j$.time.temporal.r.f24786f ? this : j$.com.android.tools.r8.a.o(this, bVar);
    }

    @Override // j$.time.temporal.o
    public final j$.time.temporal.m o(j$.time.temporal.m mVar) {
        return j$.com.android.tools.r8.a.a(this, mVar);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m s(long j, j$.time.temporal.b bVar) {
        return j == Long.MIN_VALUE ? d(Long.MAX_VALUE, bVar).d(1L, bVar) : d(-j, bVar);
    }

    @Override // j$.time.chrono.b
    public final String toString() {
        int i10 = this.f24672a;
        short s10 = this.f24673b;
        short s11 = this.f24674c;
        int iAbs = Math.abs(i10);
        StringBuilder sb2 = new StringBuilder(10);
        if (iAbs >= 1000) {
            if (i10 > 9999) {
                sb2.append('+');
            }
            sb2.append(i10);
        } else if (i10 < 0) {
            sb2.append(i10 - 10000);
            sb2.deleteCharAt(1);
        } else {
            sb2.append(i10 + 10000);
            sb2.deleteCharAt(0);
        }
        String str = aw.ky;
        sb2.append(s10 < 10 ? "-0" : aw.ky);
        sb2.append((int) s10);
        if (s11 < 10) {
            str = "-0";
        }
        sb2.append(str);
        sb2.append((int) s11);
        return sb2.toString();
    }

    @Override // j$.time.temporal.n
    public final long w(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.l(this);
        }
        if (qVar == j$.time.temporal.a.EPOCH_DAY) {
            return x();
        }
        return qVar == j$.time.temporal.a.PROLEPTIC_MONTH ? ((((long) this.f24672a) * 12) + ((long) this.f24673b)) - 1 : F(qVar);
    }

    @Override // j$.time.chrono.b
    public final long x() {
        long j;
        long j10 = this.f24672a;
        long j11 = this.f24673b;
        long j12 = 365 * j10;
        if (j10 >= 0) {
            j = ((j10 + 399) / 400) + (((3 + j10) / 4) - ((99 + j10) / 100)) + j12;
        } else {
            j = j12 - ((j10 / (-400)) + ((j10 / (-4)) - (j10 / (-100))));
        }
        long j13 = (((367 * j11) - 362) / 12) + j + ((long) (this.f24674c - 1));
        if (j11 > 2) {
            j13 = !I() ? j13 - 2 : j13 - 1;
        }
        return j13 - 719528;
    }

    @Override // j$.time.chrono.b
    public final j$.time.chrono.e y(j jVar) {
        return h.F(this, jVar);
    }
}
