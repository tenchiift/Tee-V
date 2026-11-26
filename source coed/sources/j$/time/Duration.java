package j$.time;

import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;
import java.math.BigInteger;

/* JADX INFO: loaded from: classes2.dex */
public final class Duration implements Comparable, Serializable {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Duration f24596c = new Duration(0, 0);
    private static final long serialVersionUID = 3078945930695997490L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f24597a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24598b;

    static {
        BigInteger.valueOf(1000000000L);
    }

    public Duration(long j, int i10) {
        this.f24597a = j;
        this.f24598b = i10;
    }

    public static Duration i(long j, int i10) {
        return (((long) i10) | j) == 0 ? f24596c : new Duration(j, i10);
    }

    public static Duration j(long j) {
        long j10 = j / 1000000000;
        int i10 = (int) (j % 1000000000);
        if (i10 < 0) {
            i10 = (int) (((long) i10) + 1000000000);
            j10--;
        }
        return i(j10, i10);
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new s((byte) 1, this);
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        Duration duration = (Duration) obj;
        int iCompare = Long.compare(this.f24597a, duration.f24597a);
        return iCompare != 0 ? iCompare : this.f24598b - duration.f24598b;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof Duration) {
            Duration duration = (Duration) obj;
            if (this.f24597a == duration.f24597a && this.f24598b == duration.f24598b) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        long j = this.f24597a;
        return (this.f24598b * 51) + ((int) (j ^ (j >>> 32)));
    }

    public long toMillis() {
        long j = this.f24597a;
        long j10 = this.f24598b;
        if (j < 0) {
            j++;
            j10 -= 1000000000;
        }
        return j$.com.android.tools.r8.a.w(j$.com.android.tools.r8.a.v(j, 1000), j10 / 1000000);
    }

    public final String toString() {
        if (this == f24596c) {
            return "PT0S";
        }
        long j = this.f24597a;
        if (j < 0 && this.f24598b > 0) {
            j++;
        }
        long j10 = j / 3600;
        int i10 = (int) ((j % 3600) / 60);
        int i11 = (int) (j % 60);
        StringBuilder sb2 = new StringBuilder(24);
        sb2.append("PT");
        if (j10 != 0) {
            sb2.append(j10);
            sb2.append('H');
        }
        if (i10 != 0) {
            sb2.append(i10);
            sb2.append('M');
        }
        if (i11 == 0 && this.f24598b == 0 && sb2.length() > 2) {
            return sb2.toString();
        }
        if (this.f24597a >= 0 || this.f24598b <= 0 || i11 != 0) {
            sb2.append(i11);
        } else {
            sb2.append("-0");
        }
        if (this.f24598b > 0) {
            int length = sb2.length();
            if (this.f24597a < 0) {
                sb2.append(2000000000 - ((long) this.f24598b));
            } else {
                sb2.append(((long) this.f24598b) + 1000000000);
            }
            while (sb2.charAt(sb2.length() - 1) == '0') {
                sb2.setLength(sb2.length() - 1);
            }
            sb2.setCharAt(length, '.');
        }
        sb2.append('S');
        return sb2.toString();
    }
}
