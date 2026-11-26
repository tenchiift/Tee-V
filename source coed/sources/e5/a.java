package e5;

import c5.c1;
import com.huawei.openalliance.ad.ppskit.constant.aw;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int[] f22129a = {96000, 88200, 64000, 48000, 44100, 32000, 24000, 22050, 16000, 12000, 11025, aw.ck, 7350};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int[] f22130b = {0, 1, 2, 3, 4, 5, 6, 8, -1, -1, -1, 7, 8, -1, 8, -1};

    /* JADX INFO: renamed from: e5.a$a, reason: collision with other inner class name */
    public static final class C0217a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f22131a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f22132b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f22133c;

        public C0217a(int i10, int i11, String str) {
            this.f22131a = i10;
            this.f22132b = i11;
            this.f22133c = str;
        }
    }

    public static byte[] a(int i10, int i11) {
        int i12 = -1;
        for (int i13 = 0; i13 < 13; i13++) {
            if (i10 == f22129a[i13]) {
                i12 = i13;
            }
        }
        int i14 = -1;
        for (int i15 = 0; i15 < 16; i15++) {
            if (i11 == f22130b[i15]) {
                i14 = i15;
            }
        }
        if (i10 == -1 || i14 == -1) {
            throw new IllegalArgumentException(androidx.appcompat.widget.p.a(i10, "Invalid sample rate or number of channels: ", i11, ", "));
        }
        return b(2, i12, i14);
    }

    public static byte[] b(int i10, int i11, int i12) {
        return new byte[]{(byte) (((i10 << 3) & 248) | ((i11 >> 1) & 7)), (byte) (((i11 << 7) & 128) | ((i12 << 3) & 120))};
    }

    public static int c(int i10) {
        if (i10 == 2) {
            return 10;
        }
        if (i10 == 5) {
            return 11;
        }
        if (i10 == 29) {
            return 12;
        }
        if (i10 == 42) {
            return 16;
        }
        if (i10 != 22) {
            return i10 != 23 ? 0 : 15;
        }
        return 1073741824;
    }

    public static C0217a d(d7.w wVar, boolean z10) throws c1 {
        int iF;
        int iF2;
        int iF3 = wVar.f(5);
        if (iF3 == 31) {
            iF3 = wVar.f(6) + 32;
        }
        int iF4 = wVar.f(4);
        int[] iArr = f22129a;
        if (iF4 == 15) {
            iF = wVar.f(24);
        } else {
            if (iF4 >= 13) {
                throw c1.a(null, null);
            }
            iF = iArr[iF4];
        }
        int iF5 = wVar.f(4);
        String strF = androidx.appcompat.view.menu.r.f(iF3, "mp4a.40.");
        if (iF3 == 5 || iF3 == 29) {
            int iF6 = wVar.f(4);
            if (iF6 == 15) {
                iF2 = wVar.f(24);
            } else {
                if (iF6 >= 13) {
                    throw c1.a(null, null);
                }
                iF2 = iArr[iF6];
            }
            iF = iF2;
            int iF7 = wVar.f(5);
            if (iF7 == 31) {
                iF7 = wVar.f(6) + 32;
            }
            iF3 = iF7;
            if (iF3 == 22) {
                iF5 = wVar.f(4);
            }
        }
        if (z10) {
            if (iF3 != 1 && iF3 != 2 && iF3 != 3 && iF3 != 4 && iF3 != 6 && iF3 != 7 && iF3 != 17) {
                switch (iF3) {
                    case 19:
                    case 20:
                    case 21:
                    case 22:
                    case 23:
                        break;
                    default:
                        throw c1.c("Unsupported audio object type: " + iF3);
                }
            }
            if (wVar.e()) {
                d7.p.f("AacUtil", "Unexpected frameLengthFlag = 1");
            }
            if (wVar.e()) {
                wVar.l(14);
            }
            boolean zE = wVar.e();
            if (iF5 == 0) {
                throw new UnsupportedOperationException();
            }
            if (iF3 == 6 || iF3 == 20) {
                wVar.l(3);
            }
            if (zE) {
                if (iF3 == 22) {
                    wVar.l(16);
                }
                if (iF3 == 17 || iF3 == 19 || iF3 == 20 || iF3 == 23) {
                    wVar.l(3);
                }
                wVar.l(1);
            }
            switch (iF3) {
                case 17:
                case 19:
                case 20:
                case 21:
                case 22:
                case 23:
                    int iF8 = wVar.f(2);
                    if (iF8 == 2 || iF8 == 3) {
                        throw c1.c("Unsupported epConfig: " + iF8);
                    }
                    break;
            }
        }
        int i10 = f22130b[iF5];
        if (i10 != -1) {
            return new C0217a(iF, i10, strF);
        }
        throw c1.a(null, null);
    }
}
