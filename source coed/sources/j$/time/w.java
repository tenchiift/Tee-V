package j$.time;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public final class w implements j$.time.temporal.m, j$.time.temporal.o, Comparable, Serializable {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ int f24796c = 0;
    private static final long serialVersionUID = 4183400860270640070L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f24797a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24798b;

    static {
        j$.time.format.o oVar = new j$.time.format.o();
        oVar.h(j$.time.temporal.a.YEAR, 4, 10, j$.time.format.v.EXCEEDS_PAD);
        oVar.c('-');
        oVar.g(j$.time.temporal.a.MONTH_OF_YEAR, 2);
        oVar.l(Locale.getDefault(), j$.time.format.u.SMART, null);
    }

    public w(int i10, int i11) {
        this.f24797a = i10;
        this.f24798b = i11;
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new s((byte) 12, this);
    }

    public final long C() {
        return ((((long) this.f24797a) * 12) + ((long) this.f24798b)) - 1;
    }

    @Override // j$.time.temporal.m
    /* JADX INFO: renamed from: D, reason: merged with bridge method [inline-methods] */
    public final w d(long j, j$.time.temporal.s sVar) {
        if (!(sVar instanceof j$.time.temporal.b)) {
            return (w) sVar.i(this, j);
        }
        switch (v.f24795b[((j$.time.temporal.b) sVar).ordinal()]) {
            case 1:
                return E(j);
            case 2:
                return F(j);
            case 3:
                return F(j$.com.android.tools.r8.a.v(j, 10));
            case 4:
                return F(j$.com.android.tools.r8.a.v(j, 100));
            case 5:
                return F(j$.com.android.tools.r8.a.v(j, 1000));
            case 6:
                j$.time.temporal.a aVar = j$.time.temporal.a.ERA;
                return c(j$.com.android.tools.r8.a.w(w(aVar), j), aVar);
            default:
                throw new j$.time.temporal.t("Unsupported unit: " + sVar);
        }
    }

    public final w E(long j) {
        if (j == 0) {
            return this;
        }
        long j10 = (((long) this.f24797a) * 12) + ((long) (this.f24798b - 1)) + j;
        j$.time.temporal.a aVar = j$.time.temporal.a.YEAR;
        long j11 = 12;
        return G(aVar.f24763b.a(j$.com.android.tools.r8.a.A(j10, j11), aVar), ((int) j$.com.android.tools.r8.a.z(j10, j11)) + 1);
    }

    public final w F(long j) {
        if (j == 0) {
            return this;
        }
        j$.time.temporal.a aVar = j$.time.temporal.a.YEAR;
        return G(aVar.f24763b.a(((long) this.f24797a) + j, aVar), this.f24798b);
    }

    public final w G(int i10, int i11) {
        return (this.f24797a == i10 && this.f24798b == i11) ? this : new w(i10, i11);
    }

    @Override // j$.time.temporal.m
    /* JADX INFO: renamed from: H, reason: merged with bridge method [inline-methods] */
    public final w c(long j, j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return (w) qVar.o(this, j);
        }
        j$.time.temporal.a aVar = (j$.time.temporal.a) qVar;
        aVar.s(j);
        int i10 = v.f24794a[aVar.ordinal()];
        if (i10 == 1) {
            int i11 = (int) j;
            j$.time.temporal.a.MONTH_OF_YEAR.s(i11);
            return G(this.f24797a, i11);
        }
        if (i10 == 2) {
            return E(j - C());
        }
        if (i10 == 3) {
            if (this.f24797a < 1) {
                j = 1 - j;
            }
            int i12 = (int) j;
            j$.time.temporal.a.YEAR.s(i12);
            return G(i12, this.f24798b);
        }
        if (i10 == 4) {
            int i13 = (int) j;
            j$.time.temporal.a.YEAR.s(i13);
            return G(i13, this.f24798b);
        }
        if (i10 != 5) {
            throw new j$.time.temporal.t(b.a("Unsupported field: ", qVar));
        }
        if (w(j$.time.temporal.a.ERA) == j) {
            return this;
        }
        int i14 = 1 - this.f24797a;
        j$.time.temporal.a.YEAR.s(i14);
        return G(i14, this.f24798b);
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        w wVar = (w) obj;
        int i10 = this.f24797a - wVar.f24797a;
        return i10 == 0 ? this.f24798b - wVar.f24798b : i10;
    }

    @Override // j$.time.temporal.n
    public final boolean e(j$.time.temporal.q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return qVar == j$.time.temporal.a.YEAR || qVar == j$.time.temporal.a.MONTH_OF_YEAR || qVar == j$.time.temporal.a.PROLEPTIC_MONTH || qVar == j$.time.temporal.a.YEAR_OF_ERA || qVar == j$.time.temporal.a.ERA;
        }
        return qVar != null && qVar.i(this);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof w) {
            w wVar = (w) obj;
            if (this.f24797a == wVar.f24797a && this.f24798b == wVar.f24798b) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return this.f24797a ^ (this.f24798b << 27);
    }

    @Override // j$.time.temporal.n
    public final int i(j$.time.temporal.q qVar) {
        return k(qVar).a(w(qVar), qVar);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m j(f fVar) {
        return (w) j$.com.android.tools.r8.a.a(fVar, this);
    }

    @Override // j$.time.temporal.n
    public final j$.time.temporal.u k(j$.time.temporal.q qVar) {
        if (qVar == j$.time.temporal.a.YEAR_OF_ERA) {
            return j$.time.temporal.u.e(1L, this.f24797a <= 0 ? 1000000000L : 999999999L);
        }
        return j$.time.temporal.r.d(this, qVar);
    }

    @Override // j$.time.temporal.n
    public final Object l(j$.time.format.b bVar) {
        if (bVar == j$.time.temporal.r.f24782b) {
            return j$.time.chrono.t.f24652c;
        }
        return bVar == j$.time.temporal.r.f24783c ? j$.time.temporal.b.MONTHS : j$.time.temporal.r.c(this, bVar);
    }

    @Override // j$.time.temporal.o
    public final j$.time.temporal.m o(j$.time.temporal.m mVar) {
        if (!j$.com.android.tools.r8.a.u(mVar).equals(j$.time.chrono.t.f24652c)) {
            throw new a("Adjustment only supported on ISO date-time");
        }
        return mVar.c(C(), j$.time.temporal.a.PROLEPTIC_MONTH);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m s(long j, j$.time.temporal.b bVar) {
        return j == Long.MIN_VALUE ? d(Long.MAX_VALUE, bVar).d(1L, bVar) : d(-j, bVar);
    }

    public final String toString() {
        int iAbs = Math.abs(this.f24797a);
        StringBuilder sb2 = new StringBuilder(9);
        if (iAbs < 1000) {
            int i10 = this.f24797a;
            if (i10 < 0) {
                sb2.append(i10 - 10000);
                sb2.deleteCharAt(1);
            } else {
                sb2.append(i10 + 10000);
                sb2.deleteCharAt(0);
            }
        } else {
            sb2.append(this.f24797a);
        }
        sb2.append(this.f24798b < 10 ? "-0" : aw.ky);
        sb2.append(this.f24798b);
        return sb2.toString();
    }

    @Override // j$.time.temporal.n
    public final long w(j$.time.temporal.q qVar) {
        int i10;
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.l(this);
        }
        int i11 = v.f24794a[((j$.time.temporal.a) qVar).ordinal()];
        if (i11 == 1) {
            i10 = this.f24798b;
        } else {
            if (i11 == 2) {
                return C();
            }
            if (i11 == 3) {
                int i12 = this.f24797a;
                if (i12 < 1) {
                    i12 = 1 - i12;
                }
                return i12;
            }
            if (i11 != 4) {
                if (i11 == 5) {
                    return this.f24797a < 1 ? 0 : 1;
                }
                throw new j$.time.temporal.t(b.a("Unsupported field: ", qVar));
            }
            i10 = this.f24797a;
        }
        return i10;
    }
}
