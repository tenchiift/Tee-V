package e5;

import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int[] f22179a = {2002, 2000, 1920, 1601, 1600, 1001, 1000, 960, 800, 800, 480, 400, 400, 2048};

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f22180a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f22181b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f22182c;

        public a(int i10, int i11, int i12) {
            this.f22180a = i10;
            this.f22181b = i11;
            this.f22182c = i12;
        }
    }

    public static void a(int i10, d7.x xVar) {
        xVar.x(7);
        byte[] bArr = xVar.f21581a;
        bArr[0] = -84;
        bArr[1] = 64;
        bArr[2] = -1;
        bArr[3] = -1;
        bArr[4] = (byte) ((i10 >> 16) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        bArr[5] = (byte) ((i10 >> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        bArr[6] = (byte) (i10 & SnappyFramed.STREAM_IDENTIFIER_FLAG);
    }

    /* JADX WARN: Code duplicated, block: B:40:0x0087  */
    /* JADX WARN: Code duplicated, block: B:44:0x008f  */
    /* JADX WARN: Code duplicated, block: B:47:0x0094  */
    public static a b(d7.w wVar) {
        int i10;
        int i11;
        int iF = wVar.f(16);
        int iF2 = wVar.f(16);
        if (iF2 == 65535) {
            iF2 = wVar.f(24);
            i10 = 7;
        } else {
            i10 = 4;
        }
        int i12 = iF2 + i10;
        if (iF == 44097) {
            i12 += 2;
        }
        if (wVar.f(2) == 3) {
            do {
                wVar.f(2);
            } while (wVar.e());
        }
        int iF3 = wVar.f(10);
        if (wVar.e() && wVar.f(3) > 0) {
            wVar.l(2);
        }
        int i13 = wVar.e() ? 48000 : 44100;
        int iF4 = wVar.f(4);
        int[] iArr = f22179a;
        if (i13 == 44100 && iF4 == 13) {
            i11 = iArr[iF4];
        } else if (i13 != 48000 || iF4 >= 14) {
            i11 = 0;
        } else {
            int i14 = iArr[iF4];
            int i15 = iF3 % 5;
            if (i15 == 1) {
                if (iF4 != 3 || iF4 == 8) {
                    i11 = i14 + 1;
                } else {
                    i11 = i14;
                }
            } else if (i15 != 2) {
                if (i15 == 3) {
                    if (iF4 != 3) {
                    }
                    i11 = i14 + 1;
                } else if (i15 == 4 && (iF4 == 3 || iF4 == 8 || iF4 == 11)) {
                    i11 = i14 + 1;
                } else {
                    i11 = i14;
                }
            } else if (iF4 == 8 || iF4 == 11) {
                i11 = i14 + 1;
            } else {
                i11 = i14;
            }
        }
        return new a(i13, i12, i11);
    }
}
