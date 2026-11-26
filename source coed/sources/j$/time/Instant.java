package j$.time;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import j$.util.Objects;
import java.io.IOException;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class Instant implements j$.time.temporal.m, j$.time.temporal.o, Comparable, Serializable {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Instant f24599c = new Instant(0, 0);
    private static final long serialVersionUID = -665713676816604388L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f24600a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24601b;

    static {
        D(-31557014167219200L, 0L);
        D(31556889864403199L, 999999999L);
    }

    public Instant(long j, int i10) {
        this.f24600a = j;
        this.f24601b = i10;
    }

    public static Instant C(long j, int i10) {
        if ((((long) i10) | j) == 0) {
            return f24599c;
        }
        if (j < -31557014167219200L || j > 31556889864403199L) {
            throw new a("Instant exceeds minimum or maximum instant");
        }
        return new Instant(j, i10);
    }

    public static Instant D(long j, long j10) {
        return C(j$.com.android.tools.r8.a.w(j, j$.com.android.tools.r8.a.A(j10, 1000000000L)), (int) j$.com.android.tools.r8.a.z(j10, 1000000000L));
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new s((byte) 2, this);
    }

    public final Instant E(long j, long j10) {
        if ((j | j10) == 0) {
            return this;
        }
        return D(j$.com.android.tools.r8.a.w(j$.com.android.tools.r8.a.w(this.f24600a, j), j10 / 1000000000), ((long) this.f24601b) + (j10 % 1000000000));
    }

    @Override // j$.time.temporal.m
    /* JADX INFO: renamed from: F, reason: merged with bridge method [inline-methods] */
    public final Instant d(long j, j$.time.temporal.s sVar) {
        if (!(sVar instanceof j$.time.temporal.b)) {
            return (Instant) sVar.i(this, j);
        }
        switch (d.f24667b[((j$.time.temporal.b) sVar).ordinal()]) {
            case 1:
                return E(0L, j);
            case 2:
                return E(j / 1000000, (j % 1000000) * 1000);
            case 3:
                return E(j / 1000, (j % 1000) * 1000000);
            case 4:
                return E(j, 0L);
            case 5:
                return E(j$.com.android.tools.r8.a.v(j, 60), 0L);
            case 6:
                return E(j$.com.android.tools.r8.a.v(j, 3600), 0L);
            case 7:
                return E(j$.com.android.tools.r8.a.v(j, 43200), 0L);
            case 8:
                return E(j$.com.android.tools.r8.a.v(j, 86400), 0L);
            default:
                throw new j$.time.temporal.t("Unsupported unit: " + sVar);
        }
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m c(long j, j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return (Instant) qVar.o(this, j);
        }
        j$.time.temporal.a aVar = (j$.time.temporal.a) qVar;
        aVar.s(j);
        int i10 = d.f24666a[aVar.ordinal()];
        if (i10 != 1) {
            if (i10 == 2) {
                int i11 = ((int) j) * 1000;
                if (i11 != this.f24601b) {
                    return C(this.f24600a, i11);
                }
            } else if (i10 == 3) {
                int i12 = ((int) j) * aw.fU;
                if (i12 != this.f24601b) {
                    return C(this.f24600a, i12);
                }
            } else {
                if (i10 != 4) {
                    throw new j$.time.temporal.t(b.a("Unsupported field: ", qVar));
                }
                if (j != this.f24600a) {
                    return C(j, this.f24601b);
                }
            }
        } else if (j != this.f24601b) {
            return C(this.f24600a, (int) j);
        }
        return this;
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        Instant instant = (Instant) obj;
        int iCompare = Long.compare(this.f24600a, instant.f24600a);
        return iCompare != 0 ? iCompare : this.f24601b - instant.f24601b;
    }

    @Override // j$.time.temporal.n
    public final boolean e(j$.time.temporal.q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return qVar == j$.time.temporal.a.INSTANT_SECONDS || qVar == j$.time.temporal.a.NANO_OF_SECOND || qVar == j$.time.temporal.a.MICRO_OF_SECOND || qVar == j$.time.temporal.a.MILLI_OF_SECOND;
        }
        return qVar != null && qVar.i(this);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof Instant) {
            Instant instant = (Instant) obj;
            if (this.f24600a == instant.f24600a && this.f24601b == instant.f24601b) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        long j = this.f24600a;
        return (this.f24601b * 51) + ((int) (j ^ (j >>> 32)));
    }

    @Override // j$.time.temporal.n
    public final int i(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return j$.time.temporal.r.d(this, qVar).a(qVar.l(this), qVar);
        }
        int i10 = d.f24666a[((j$.time.temporal.a) qVar).ordinal()];
        if (i10 == 1) {
            return this.f24601b;
        }
        if (i10 == 2) {
            return this.f24601b / 1000;
        }
        if (i10 == 3) {
            return this.f24601b / aw.fU;
        }
        if (i10 == 4) {
            j$.time.temporal.a aVar = j$.time.temporal.a.INSTANT_SECONDS;
            aVar.f24763b.a(this.f24600a, aVar);
        }
        throw new j$.time.temporal.t(b.a("Unsupported field: ", qVar));
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m j(f fVar) {
        return (Instant) j$.com.android.tools.r8.a.a(fVar, this);
    }

    @Override // j$.time.temporal.n
    public final j$.time.temporal.u k(j$.time.temporal.q qVar) {
        return j$.time.temporal.r.d(this, qVar);
    }

    @Override // j$.time.temporal.n
    public final Object l(j$.time.format.b bVar) {
        if (bVar == j$.time.temporal.r.f24783c) {
            return j$.time.temporal.b.NANOS;
        }
        if (bVar == j$.time.temporal.r.f24782b || bVar == j$.time.temporal.r.f24781a || bVar == j$.time.temporal.r.f24785e || bVar == j$.time.temporal.r.f24784d || bVar == j$.time.temporal.r.f24786f || bVar == j$.time.temporal.r.f24787g) {
            return null;
        }
        return bVar.a(this);
    }

    @Override // j$.time.temporal.o
    public final j$.time.temporal.m o(j$.time.temporal.m mVar) {
        return mVar.c(this.f24600a, j$.time.temporal.a.INSTANT_SECONDS).c(this.f24601b, j$.time.temporal.a.NANO_OF_SECOND);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m s(long j, j$.time.temporal.b bVar) {
        return j == Long.MIN_VALUE ? d(Long.MAX_VALUE, bVar).d(1L, bVar) : d(-j, bVar);
    }

    public long toEpochMilli() {
        long j = this.f24600a;
        return (j >= 0 || this.f24601b <= 0) ? j$.com.android.tools.r8.a.w(j$.com.android.tools.r8.a.v(j, 1000), this.f24601b / aw.fU) : j$.com.android.tools.r8.a.w(j$.com.android.tools.r8.a.v(j + 1, 1000), (this.f24601b / aw.fU) - 1000);
    }

    public final String toString() {
        j$.time.format.a aVar = j$.time.format.a.f24675e;
        StringBuilder sb2 = new StringBuilder(32);
        j$.time.format.f fVar = aVar.f24676a;
        Objects.requireNonNull(this, "temporal");
        Objects.requireNonNull(sb2, "appendable");
        try {
            fVar.i(new j$.time.format.q(this, aVar), sb2);
            return sb2.toString();
        } catch (IOException e10) {
            throw new a(e10.getMessage(), e10);
        }
    }

    @Override // j$.time.temporal.n
    public final long w(j$.time.temporal.q qVar) {
        int i10;
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.l(this);
        }
        int i11 = d.f24666a[((j$.time.temporal.a) qVar).ordinal()];
        if (i11 == 1) {
            i10 = this.f24601b;
        } else if (i11 == 2) {
            i10 = this.f24601b / 1000;
        } else {
            if (i11 != 3) {
                if (i11 == 4) {
                    return this.f24600a;
                }
                throw new j$.time.temporal.t(b.a("Unsupported field: ", qVar));
            }
            i10 = this.f24601b / aw.fU;
        }
        return i10;
    }
}
