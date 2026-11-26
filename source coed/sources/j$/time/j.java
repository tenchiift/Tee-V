package j$.time;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import j$.util.Objects;
import java.io.DataInput;
import java.io.DataOutput;
import java.io.IOException;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class j implements j$.time.temporal.m, j$.time.temporal.o, Comparable, Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final j f24731e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final j f24732f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final j f24733g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final j[] f24734h = new j[24];
    private static final long serialVersionUID = 6414437269572265201L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte f24735a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final byte f24736b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte f24737c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f24738d;

    static {
        int i10 = 0;
        while (true) {
            j[] jVarArr = f24734h;
            if (i10 >= jVarArr.length) {
                j jVar = jVarArr[0];
                f24733g = jVar;
                j jVar2 = jVarArr[12];
                f24731e = jVar;
                f24732f = new j(23, 59, 59, 999999999);
                return;
            }
            jVarArr[i10] = new j(i10, 0, 0, 0);
            i10++;
        }
    }

    public j(int i10, int i11, int i12, int i13) {
        this.f24735a = (byte) i10;
        this.f24736b = (byte) i11;
        this.f24737c = (byte) i12;
        this.f24738d = i13;
    }

    public static j D(int i10, int i11, int i12, int i13) {
        return ((i11 | i12) | i13) == 0 ? f24734h[i10] : new j(i10, i11, i12, i13);
    }

    public static j E(j$.time.temporal.n nVar) {
        Objects.requireNonNull(nVar, "temporal");
        j jVar = (j) nVar.l(j$.time.temporal.r.f24787g);
        if (jVar != null) {
            return jVar;
        }
        throw new a("Unable to obtain LocalTime from TemporalAccessor: " + nVar + " of type " + nVar.getClass().getName());
    }

    public static j G(long j) {
        j$.time.temporal.a.NANO_OF_DAY.s(j);
        int i10 = (int) (j / 3600000000000L);
        long j10 = j - (((long) i10) * 3600000000000L);
        int i11 = (int) (j10 / 60000000000L);
        long j11 = j10 - (((long) i11) * 60000000000L);
        int i12 = (int) (j11 / 1000000000);
        return D(i10, i11, i12, (int) (j11 - (((long) i12) * 1000000000)));
    }

    public static j M(DataInput dataInput) throws IOException {
        int i10;
        int i11;
        int i12 = dataInput.readByte();
        int i13 = 0;
        if (i12 >= 0) {
            byte b10 = dataInput.readByte();
            if (b10 < 0) {
                int i14 = ~b10;
                i10 = 0;
                i13 = i14;
                i11 = 0;
            } else {
                byte b11 = dataInput.readByte();
                if (b11 < 0) {
                    i11 = ~b11;
                    i13 = b10;
                } else {
                    i10 = dataInput.readInt();
                    i13 = b10;
                    i11 = b11;
                }
            }
            j$.time.temporal.a.HOUR_OF_DAY.s(i12);
            j$.time.temporal.a.MINUTE_OF_HOUR.s(i13);
            j$.time.temporal.a.SECOND_OF_MINUTE.s(i11);
            j$.time.temporal.a.NANO_OF_SECOND.s(i10);
            return D(i12, i13, i11, i10);
        }
        i12 = ~i12;
        i11 = 0;
        i10 = 0;
        j$.time.temporal.a.HOUR_OF_DAY.s(i12);
        j$.time.temporal.a.MINUTE_OF_HOUR.s(i13);
        j$.time.temporal.a.SECOND_OF_MINUTE.s(i11);
        j$.time.temporal.a.NANO_OF_SECOND.s(i10);
        return D(i12, i13, i11, i10);
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new s((byte) 4, this);
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: C, reason: merged with bridge method [inline-methods] */
    public final int compareTo(j jVar) {
        int iCompare = Integer.compare(this.f24735a, jVar.f24735a);
        return (iCompare == 0 && (iCompare = Integer.compare(this.f24736b, jVar.f24736b)) == 0 && (iCompare = Integer.compare(this.f24737c, jVar.f24737c)) == 0) ? Integer.compare(this.f24738d, jVar.f24738d) : iCompare;
    }

    public final int F(j$.time.temporal.q qVar) {
        switch (i.f24729a[((j$.time.temporal.a) qVar).ordinal()]) {
            case 1:
                return this.f24738d;
            case 2:
                throw new j$.time.temporal.t("Invalid field 'NanoOfDay' for get() method, use getLong() instead");
            case 3:
                return this.f24738d / 1000;
            case 4:
                throw new j$.time.temporal.t("Invalid field 'MicroOfDay' for get() method, use getLong() instead");
            case 5:
                return this.f24738d / aw.fU;
            case 6:
                return (int) (N() / 1000000);
            case 7:
                return this.f24737c;
            case 8:
                return O();
            case 9:
                return this.f24736b;
            case 10:
                return (this.f24735a * 60) + this.f24736b;
            case 11:
                return this.f24735a % 12;
            case 12:
                int i10 = this.f24735a % 12;
                if (i10 % 12 == 0) {
                    return 12;
                }
                return i10;
            case 13:
                return this.f24735a;
            case 14:
                byte b10 = this.f24735a;
                if (b10 == 0) {
                    return 24;
                }
                return b10;
            case 15:
                return this.f24735a / 12;
            default:
                throw new j$.time.temporal.t(b.a("Unsupported field: ", qVar));
        }
    }

    @Override // j$.time.temporal.m
    /* JADX INFO: renamed from: H, reason: merged with bridge method [inline-methods] */
    public final j d(long j, j$.time.temporal.s sVar) {
        if (!(sVar instanceof j$.time.temporal.b)) {
            return (j) sVar.i(this, j);
        }
        switch (i.f24730b[((j$.time.temporal.b) sVar).ordinal()]) {
            case 1:
                return K(j);
            case 2:
                return K((j % 86400000000L) * 1000);
            case 3:
                return K((j % 86400000) * 1000000);
            case 4:
                return L(j);
            case 5:
                return J(j);
            case 6:
                return I(j);
            case 7:
                return I((j % 2) * 12);
            default:
                throw new j$.time.temporal.t("Unsupported unit: " + sVar);
        }
    }

    public final j I(long j) {
        return j == 0 ? this : D(((((int) (j % 24)) + this.f24735a) + 24) % 24, this.f24736b, this.f24737c, this.f24738d);
    }

    public final j J(long j) {
        if (j != 0) {
            int i10 = (this.f24735a * 60) + this.f24736b;
            int i11 = ((((int) (j % 1440)) + i10) + 1440) % 1440;
            if (i10 != i11) {
                return D(i11 / 60, i11 % 60, this.f24737c, this.f24738d);
            }
        }
        return this;
    }

    public final j K(long j) {
        if (j != 0) {
            long jN = N();
            long j10 = (((j % 86400000000000L) + jN) + 86400000000000L) % 86400000000000L;
            if (jN != j10) {
                return D((int) (j10 / 3600000000000L), (int) ((j10 / 60000000000L) % 60), (int) ((j10 / 1000000000) % 60), (int) (j10 % 1000000000));
            }
        }
        return this;
    }

    public final j L(long j) {
        if (j != 0) {
            int i10 = (this.f24736b * 60) + (this.f24735a * 3600) + this.f24737c;
            int i11 = ((((int) (j % 86400)) + i10) + 86400) % 86400;
            if (i10 != i11) {
                return D(i11 / 3600, (i11 / 60) % 60, i11 % 60, this.f24738d);
            }
        }
        return this;
    }

    public final long N() {
        return (((long) this.f24737c) * 1000000000) + (((long) this.f24736b) * 60000000000L) + (((long) this.f24735a) * 3600000000000L) + ((long) this.f24738d);
    }

    public final int O() {
        return (this.f24736b * 60) + (this.f24735a * 3600) + this.f24737c;
    }

    @Override // j$.time.temporal.m
    /* JADX INFO: renamed from: P, reason: merged with bridge method [inline-methods] */
    public final j c(long j, j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return (j) qVar.o(this, j);
        }
        j$.time.temporal.a aVar = (j$.time.temporal.a) qVar;
        aVar.s(j);
        switch (i.f24729a[aVar.ordinal()]) {
            case 1:
                return Q((int) j);
            case 2:
                return G(j);
            case 3:
                return Q(((int) j) * 1000);
            case 4:
                return G(j * 1000);
            case 5:
                return Q(((int) j) * aw.fU);
            case 6:
                return G(j * 1000000);
            case 7:
                int i10 = (int) j;
                if (this.f24737c != i10) {
                    j$.time.temporal.a.SECOND_OF_MINUTE.s(i10);
                    return D(this.f24735a, this.f24736b, i10, this.f24738d);
                }
                return this;
            case 8:
                return L(j - ((long) O()));
            case 9:
                int i11 = (int) j;
                if (this.f24736b != i11) {
                    j$.time.temporal.a.MINUTE_OF_HOUR.s(i11);
                    return D(this.f24735a, i11, this.f24737c, this.f24738d);
                }
                return this;
            case 10:
                return J(j - ((long) ((this.f24735a * 60) + this.f24736b)));
            case 11:
                return I(j - ((long) (this.f24735a % 12)));
            case 12:
                if (j == 12) {
                    j = 0;
                }
                return I(j - ((long) (this.f24735a % 12)));
            case 13:
                int i12 = (int) j;
                if (this.f24735a != i12) {
                    j$.time.temporal.a.HOUR_OF_DAY.s(i12);
                    return D(i12, this.f24736b, this.f24737c, this.f24738d);
                }
                return this;
            case 14:
                if (j == 24) {
                    j = 0;
                }
                int i13 = (int) j;
                if (this.f24735a != i13) {
                    j$.time.temporal.a.HOUR_OF_DAY.s(i13);
                    return D(i13, this.f24736b, this.f24737c, this.f24738d);
                }
                return this;
            case 15:
                return I((j - ((long) (this.f24735a / 12))) * 12);
            default:
                throw new j$.time.temporal.t(b.a("Unsupported field: ", qVar));
        }
    }

    public final j Q(int i10) {
        if (this.f24738d == i10) {
            return this;
        }
        j$.time.temporal.a.NANO_OF_SECOND.s(i10);
        return D(this.f24735a, this.f24736b, this.f24737c, i10);
    }

    public final void R(DataOutput dataOutput) {
        if (this.f24738d != 0) {
            dataOutput.writeByte(this.f24735a);
            dataOutput.writeByte(this.f24736b);
            dataOutput.writeByte(this.f24737c);
            dataOutput.writeInt(this.f24738d);
            return;
        }
        if (this.f24737c != 0) {
            dataOutput.writeByte(this.f24735a);
            dataOutput.writeByte(this.f24736b);
            dataOutput.writeByte(~this.f24737c);
        } else if (this.f24736b == 0) {
            dataOutput.writeByte(~this.f24735a);
        } else {
            dataOutput.writeByte(this.f24735a);
            dataOutput.writeByte(~this.f24736b);
        }
    }

    @Override // j$.time.temporal.n
    public final boolean e(j$.time.temporal.q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return ((j$.time.temporal.a) qVar).w();
        }
        return qVar != null && qVar.i(this);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof j) {
            j jVar = (j) obj;
            if (this.f24735a == jVar.f24735a && this.f24736b == jVar.f24736b && this.f24737c == jVar.f24737c && this.f24738d == jVar.f24738d) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        long jN = N();
        return (int) (jN ^ (jN >>> 32));
    }

    @Override // j$.time.temporal.n
    public final int i(j$.time.temporal.q qVar) {
        return qVar instanceof j$.time.temporal.a ? F(qVar) : j$.time.temporal.r.a(this, qVar);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m j(f fVar) {
        return (j) j$.com.android.tools.r8.a.a(fVar, this);
    }

    @Override // j$.time.temporal.n
    public final j$.time.temporal.u k(j$.time.temporal.q qVar) {
        return j$.time.temporal.r.d(this, qVar);
    }

    @Override // j$.time.temporal.n
    public final Object l(j$.time.format.b bVar) {
        if (bVar == j$.time.temporal.r.f24782b || bVar == j$.time.temporal.r.f24781a || bVar == j$.time.temporal.r.f24785e || bVar == j$.time.temporal.r.f24784d) {
            return null;
        }
        if (bVar == j$.time.temporal.r.f24787g) {
            return this;
        }
        if (bVar == j$.time.temporal.r.f24786f) {
            return null;
        }
        return bVar == j$.time.temporal.r.f24783c ? j$.time.temporal.b.NANOS : bVar.a(this);
    }

    @Override // j$.time.temporal.o
    public final j$.time.temporal.m o(j$.time.temporal.m mVar) {
        return mVar.c(N(), j$.time.temporal.a.NANO_OF_DAY);
    }

    @Override // j$.time.temporal.m
    public final j$.time.temporal.m s(long j, j$.time.temporal.b bVar) {
        return j == Long.MIN_VALUE ? d(Long.MAX_VALUE, bVar).d(1L, bVar) : d(-j, bVar);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder(18);
        byte b10 = this.f24735a;
        byte b11 = this.f24736b;
        byte b12 = this.f24737c;
        int i10 = this.f24738d;
        sb2.append(b10 < 10 ? "0" : "");
        sb2.append((int) b10);
        sb2.append(b11 < 10 ? ":0" : ":");
        sb2.append((int) b11);
        if (b12 > 0 || i10 > 0) {
            sb2.append(b12 < 10 ? ":0" : ":");
            sb2.append((int) b12);
            if (i10 > 0) {
                sb2.append('.');
                if (i10 % aw.fU == 0) {
                    sb2.append(Integer.toString((i10 / aw.fU) + 1000).substring(1));
                } else if (i10 % 1000 == 0) {
                    sb2.append(Integer.toString((i10 / 1000) + aw.fU).substring(1));
                } else {
                    sb2.append(Integer.toString(i10 + 1000000000).substring(1));
                }
            }
        }
        return sb2.toString();
    }

    @Override // j$.time.temporal.n
    public final long w(j$.time.temporal.q qVar) {
        if (!(qVar instanceof j$.time.temporal.a)) {
            return qVar.l(this);
        }
        if (qVar == j$.time.temporal.a.NANO_OF_DAY) {
            return N();
        }
        return qVar == j$.time.temporal.a.MICRO_OF_DAY ? N() / 1000 : F(qVar);
    }
}
