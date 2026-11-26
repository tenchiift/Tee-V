package j$.time;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import j$.util.Objects;
import j$.util.concurrent.ConcurrentHashMap;
import java.io.DataInput;
import java.io.DataOutput;
import java.io.IOException;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;

/* JADX INFO: loaded from: classes2.dex */
public final class x extends ZoneId implements j$.time.temporal.n, j$.time.temporal.o, Comparable {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final ConcurrentHashMap f24799d = new ConcurrentHashMap(16, 0.75f, 4);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final ConcurrentHashMap f24800e = new ConcurrentHashMap(16, 0.75f, 4);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final x f24801f = J(0);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final x f24802g = J(-64800);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final x f24803h = J(64800);
    private static final long serialVersionUID = 2357656521762053153L;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24804b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final transient String f24805c;

    public x(int i10) {
        String string;
        this.f24804b = i10;
        if (i10 == 0) {
            string = "Z";
        } else {
            int iAbs = Math.abs(i10);
            StringBuilder sb2 = new StringBuilder();
            int i11 = iAbs / 3600;
            int i12 = (iAbs / 60) % 60;
            sb2.append(i10 < 0 ? aw.ky : "+");
            sb2.append(i11 < 10 ? "0" : "");
            sb2.append(i11);
            sb2.append(i12 < 10 ? ":0" : ":");
            sb2.append(i12);
            int i13 = iAbs % 60;
            if (i13 != 0) {
                sb2.append(i13 < 10 ? ":0" : ":");
                sb2.append(i13);
            }
            string = sb2.toString();
        }
        this.f24805c = string;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x008f A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:33:0x00a0  */
    /* JADX WARN: Code duplicated, block: B:35:0x00a8  */
    /* JADX WARN: Multi-variable type inference failed */
    public static x H(String str) {
        int iK;
        int iK2;
        int iK3;
        char cCharAt;
        Objects.requireNonNull(str, "offsetId");
        x xVar = (x) f24800e.get(str);
        if (xVar != null) {
            return xVar;
        }
        int length = str.length();
        if (length != 2) {
            if (length != 3) {
                if (length != 5) {
                    if (length == 6) {
                        iK = K(str, 1, false);
                        iK2 = K(str, 4, true);
                    } else if (length == 7) {
                        iK = K(str, 1, false);
                        iK2 = K(str, 3, false);
                        iK3 = K(str, 5, false);
                    } else {
                        if (length != 9) {
                            throw new a("Invalid ID for ZoneOffset, invalid format: ".concat(str));
                        }
                        iK = K(str, 1, false);
                        iK2 = K(str, 4, true);
                        iK3 = K(str, 7, true);
                    }
                    cCharAt = str.charAt(0);
                    if (cCharAt != '+' || cCharAt == '-') {
                        return cCharAt == '-' ? I(-iK, -iK2, -iK3) : I(iK, iK2, iK3);
                    }
                    throw new a("Invalid ID for ZoneOffset, plus/minus not found when expected: ".concat(str));
                }
                iK = K(str, 1, false);
                iK2 = K(str, 3, false);
            }
            iK3 = 0;
            cCharAt = str.charAt(0);
            if (cCharAt != '+') {
            }
            if (cCharAt == '-') {
            }
        }
        str = str.charAt(0) + "0" + str.charAt(1);
        iK = K(str, 1, false);
        iK2 = 0;
        iK3 = 0;
        cCharAt = str.charAt(0);
        if (cCharAt != '+') {
        }
        if (cCharAt == '-') {
        }
    }

    public static x I(int i10, int i11, int i12) {
        if (i10 < -18 || i10 > 18) {
            throw new a("Zone offset hours not in valid range: value " + i10 + " is not in the range -18 to 18");
        }
        if (i10 > 0) {
            if (i11 < 0 || i12 < 0) {
                throw new a("Zone offset minutes and seconds must be positive because hours is positive");
            }
        } else if (i10 < 0) {
            if (i11 > 0 || i12 > 0) {
                throw new a("Zone offset minutes and seconds must be negative because hours is negative");
            }
        } else if ((i11 > 0 && i12 < 0) || (i11 < 0 && i12 > 0)) {
            throw new a("Zone offset minutes and seconds must have the same sign");
        }
        if (i11 < -59 || i11 > 59) {
            throw new a("Zone offset minutes not in valid range: value " + i11 + " is not in the range -59 to 59");
        }
        if (i12 < -59 || i12 > 59) {
            throw new a("Zone offset seconds not in valid range: value " + i12 + " is not in the range -59 to 59");
        }
        if (Math.abs(i10) == 18 && (i11 | i12) != 0) {
            throw new a("Zone offset not in valid range: -18:00 to +18:00");
        }
        return J((i11 * 60) + (i10 * 3600) + i12);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static x J(int i10) {
        if (i10 < -64800 || i10 > 64800) {
            throw new a("Zone offset not in valid range: -18:00 to +18:00");
        }
        if (i10 % 900 != 0) {
            return new x(i10);
        }
        Integer numValueOf = Integer.valueOf(i10);
        ConcurrentHashMap concurrentHashMap = f24799d;
        x xVar = (x) concurrentHashMap.get(numValueOf);
        if (xVar != null) {
            return xVar;
        }
        concurrentHashMap.putIfAbsent(numValueOf, new x(i10));
        x xVar2 = (x) concurrentHashMap.get(numValueOf);
        f24800e.putIfAbsent(xVar2.f24805c, xVar2);
        return xVar2;
    }

    public static int K(CharSequence charSequence, int i10, boolean z10) {
        if (z10) {
            String str = (String) charSequence;
            if (str.charAt(i10 - 1) != ':') {
                throw new a("Invalid ID for ZoneOffset, colon not found when expected: " + ((Object) str));
            }
        }
        String str2 = (String) charSequence;
        char cCharAt = str2.charAt(i10);
        char cCharAt2 = str2.charAt(i10 + 1);
        if (cCharAt >= '0' && cCharAt <= '9' && cCharAt2 >= '0' && cCharAt2 <= '9') {
            return (cCharAt2 - '0') + ((cCharAt - '0') * 10);
        }
        throw new a("Invalid ID for ZoneOffset, non numeric characters found: " + ((Object) str2));
    }

    public static x L(DataInput dataInput) {
        byte b10 = dataInput.readByte();
        return b10 == 127 ? J(dataInput.readInt()) : J(b10 * 900);
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new s((byte) 8, this);
    }

    @Override // j$.time.ZoneId
    public final j$.time.zone.f C() {
        Objects.requireNonNull(this, "offset");
        return new j$.time.zone.f(this);
    }

    @Override // j$.time.ZoneId
    public final void G(DataOutput dataOutput) throws IOException {
        dataOutput.writeByte(8);
        M(dataOutput);
    }

    public final void M(DataOutput dataOutput) {
        int i10 = this.f24804b;
        int i11 = i10 % 900 == 0 ? i10 / 900 : 127;
        dataOutput.writeByte(i11);
        if (i11 == 127) {
            dataOutput.writeInt(i10);
        }
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        return ((x) obj).f24804b - this.f24804b;
    }

    @Override // j$.time.temporal.n
    public final boolean e(j$.time.temporal.q qVar) {
        if (qVar instanceof j$.time.temporal.a) {
            return qVar == j$.time.temporal.a.OFFSET_SECONDS;
        }
        return qVar != null && qVar.i(this);
    }

    @Override // j$.time.ZoneId
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof x) && this.f24804b == ((x) obj).f24804b;
    }

    @Override // j$.time.ZoneId
    public final String h() {
        return this.f24805c;
    }

    @Override // j$.time.ZoneId
    public final int hashCode() {
        return this.f24804b;
    }

    @Override // j$.time.temporal.n
    public final int i(j$.time.temporal.q qVar) {
        if (qVar == j$.time.temporal.a.OFFSET_SECONDS) {
            return this.f24804b;
        }
        if (b.b(qVar)) {
            throw new j$.time.temporal.t(b.a("Unsupported field: ", qVar));
        }
        return j$.time.temporal.r.d(this, qVar).a(w(qVar), qVar);
    }

    @Override // j$.time.temporal.n
    public final j$.time.temporal.u k(j$.time.temporal.q qVar) {
        return j$.time.temporal.r.d(this, qVar);
    }

    @Override // j$.time.temporal.n
    public final Object l(j$.time.format.b bVar) {
        return (bVar == j$.time.temporal.r.f24784d || bVar == j$.time.temporal.r.f24785e) ? this : j$.time.temporal.r.c(this, bVar);
    }

    @Override // j$.time.temporal.o
    public final j$.time.temporal.m o(j$.time.temporal.m mVar) {
        return mVar.c(this.f24804b, j$.time.temporal.a.OFFSET_SECONDS);
    }

    @Override // j$.time.ZoneId
    public final String toString() {
        return this.f24805c;
    }

    @Override // j$.time.temporal.n
    public final long w(j$.time.temporal.q qVar) {
        if (qVar == j$.time.temporal.a.OFFSET_SECONDS) {
            return this.f24804b;
        }
        if (qVar instanceof j$.time.temporal.a) {
            throw new j$.time.temporal.t(b.a("Unsupported field: ", qVar));
        }
        return qVar.l(this);
    }
}
