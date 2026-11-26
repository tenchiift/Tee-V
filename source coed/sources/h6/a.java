package h6;

import android.net.Uri;
import d7.j0;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final a f23843c = new a(new C0240a[0]);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final C0240a f23844d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f23845a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final C0240a[] f23846b;

    /* JADX INFO: renamed from: h6.a$a, reason: collision with other inner class name */
    public static final class C0240a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f23847a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Uri[] f23848b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int[] f23849c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final long[] f23850d;

        public C0240a(int i10, int[] iArr, Uri[] uriArr, long[] jArr) {
            d7.a.b(iArr.length == uriArr.length);
            this.f23847a = i10;
            this.f23849c = iArr;
            this.f23848b = uriArr;
            this.f23850d = jArr;
        }

        public final int a(int i10) {
            int i11;
            int i12 = i10 + 1;
            while (true) {
                int[] iArr = this.f23849c;
                if (i12 >= iArr.length || (i11 = iArr[i12]) == 0 || i11 == 1) {
                    break;
                }
                i12++;
            }
            return i12;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || C0240a.class != obj.getClass()) {
                return false;
            }
            C0240a c0240a = (C0240a) obj;
            return this.f23847a == c0240a.f23847a && Arrays.equals(this.f23848b, c0240a.f23848b) && Arrays.equals(this.f23849c, c0240a.f23849c) && Arrays.equals(this.f23850d, c0240a.f23850d);
        }

        public final int hashCode() {
            int i10 = (int) 0;
            return (((Arrays.hashCode(this.f23850d) + ((Arrays.hashCode(this.f23849c) + (((((this.f23847a * 31) + i10) * 31) + Arrays.hashCode(this.f23848b)) * 31)) * 31)) * 31) + i10) * 31;
        }
    }

    static {
        int iMax = Math.max(0, 0);
        int[] iArrCopyOf = Arrays.copyOf(new int[0], iMax);
        Arrays.fill(iArrCopyOf, 0, iMax, 0);
        int iMax2 = Math.max(0, 0);
        long[] jArrCopyOf = Arrays.copyOf(new long[0], iMax2);
        Arrays.fill(jArrCopyOf, 0, iMax2, -9223372036854775807L);
        f23844d = new C0240a(0, iArrCopyOf, (Uri[]) Arrays.copyOf(new Uri[0], 0), jArrCopyOf);
    }

    public a(C0240a[] c0240aArr) {
        this.f23845a = c0240aArr.length;
        this.f23846b = c0240aArr;
    }

    public final C0240a a(int i10) {
        return i10 < 0 ? f23844d : this.f23846b[i10];
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || a.class != obj.getClass()) {
            return false;
        }
        a aVar = (a) obj;
        int i10 = j0.f21513a;
        return this.f23845a == aVar.f23845a && Arrays.equals(this.f23846b, aVar.f23846b);
    }

    public final int hashCode() {
        return Arrays.hashCode(this.f23846b) + (((((this.f23845a * 961) + ((int) 0)) * 31) + ((int) (-9223372036854775807L))) * 961);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("AdPlaybackState(adsId=null, adResumePositionUs=0, adGroups=[");
        int i10 = 0;
        while (true) {
            C0240a[] c0240aArr = this.f23846b;
            if (i10 >= c0240aArr.length) {
                sb2.append("])");
                return sb2.toString();
            }
            sb2.append("adGroup(timeUs=0, ads=[");
            c0240aArr[i10].getClass();
            for (int i11 = 0; i11 < c0240aArr[i10].f23849c.length; i11++) {
                sb2.append("ad(state=");
                int i12 = c0240aArr[i10].f23849c[i11];
                if (i12 == 0) {
                    sb2.append('_');
                } else if (i12 == 1) {
                    sb2.append('R');
                } else if (i12 == 2) {
                    sb2.append('S');
                } else if (i12 == 3) {
                    sb2.append('P');
                } else if (i12 != 4) {
                    sb2.append('?');
                } else {
                    sb2.append('!');
                }
                sb2.append(", durationUs=");
                sb2.append(c0240aArr[i10].f23850d[i11]);
                sb2.append(')');
                if (i11 < c0240aArr[i10].f23849c.length - 1) {
                    sb2.append(", ");
                }
            }
            sb2.append("])");
            if (i10 < c0240aArr.length - 1) {
                sb2.append(", ");
            }
            i10++;
        }
    }
}
