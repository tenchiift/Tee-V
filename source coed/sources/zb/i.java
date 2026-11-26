package zb;

import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes3.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int[] f37458a = new int[256];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int[] f37459b = new int[256];

    static {
        int i10;
        int i11 = 0;
        while (true) {
            if (i11 >= 8) {
                break;
            }
            f37458a[i11] = 1 << i11;
            i11++;
        }
        for (i10 = 8; i10 < 256; i10++) {
            int[] iArr = f37458a;
            iArr[i10] = ((iArr[i10 - 4] ^ iArr[i10 - 5]) ^ iArr[i10 - 6]) ^ iArr[i10 - 8];
        }
        for (int i12 = 0; i12 < 255; i12++) {
            f37459b[f37458a[i12]] = i12;
        }
    }

    public static int a(int i10) {
        while (i10 < 0) {
            i10 += SnappyFramed.STREAM_IDENTIFIER_FLAG;
        }
        while (i10 >= 256) {
            i10 -= 255;
        }
        return f37458a[i10];
    }
}
