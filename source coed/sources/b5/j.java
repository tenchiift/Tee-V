package b5;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final String[] f4490h = {"audio/mpeg-L1", "audio/mpeg-L2", "audio/mpeg"};

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final int[] f4491i = {44100, 48000, 32000};
    public static final int[] j = {32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448};

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final int[] f4492k = {32, 48, 56, 64, 80, 96, 112, 128, 144, 160, 176, 192, 224, 256};

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final int[] f4493l = {32, 48, 56, 64, 80, 96, 112, 128, 160, 192, 224, 256, 320, 384};

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final int[] f4494m = {32, 40, 48, 56, 64, 80, 96, 112, 128, 160, 192, 224, 256, 320};

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final int[] f4495n = {8, 16, 24, 32, 40, 48, 56, 64, 80, 96, 112, 128, 144, 160};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f4496a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f4497b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f4498c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f4499d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4500e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f4501f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f4502g;

    public static int a(int i10) {
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        if ((i10 & (-2097152)) != -2097152 || (i11 = (i10 >>> 19) & 3) == 1 || (i12 = (i10 >>> 17) & 3) == 0 || (i13 = (i10 >>> 12) & 15) == 0 || i13 == 15 || (i14 = (i10 >>> 10) & 3) == 3) {
            return -1;
        }
        int i16 = f4491i[i14];
        if (i11 == 2) {
            i16 /= 2;
        } else if (i11 == 0) {
            i16 /= 4;
        }
        int i17 = (i10 >>> 9) & 1;
        if (i12 == 3) {
            return ((((i11 == 3 ? j[i13 - 1] : f4492k[i13 - 1]) * 12000) / i16) + i17) * 4;
        }
        if (i11 == 3) {
            i15 = i12 == 2 ? f4493l[i13 - 1] : f4494m[i13 - 1];
        } else {
            i15 = f4495n[i13 - 1];
        }
        if (i11 == 3) {
            return androidx.appcompat.app.r.a(i15, 144000, i16, i17);
        }
        return androidx.appcompat.app.r.a(i12 == 1 ? 72000 : 144000, i15, i16, i17);
    }

    public static boolean b(int i10, j jVar) {
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int iA;
        int i16;
        if ((i10 & (-2097152)) != -2097152 || (i11 = (i10 >>> 19) & 3) == 1 || (i12 = (i10 >>> 17) & 3) == 0 || (i13 = (i10 >>> 12) & 15) == 0 || i13 == 15 || (i14 = (i10 >>> 10) & 3) == 3) {
            return false;
        }
        int i17 = f4491i[i14];
        if (i11 == 2) {
            i17 /= 2;
        } else if (i11 == 0) {
            i17 /= 4;
        }
        int i18 = (i10 >>> 9) & 1;
        if (i12 == 3) {
            i15 = i11 == 3 ? j[i13 - 1] : f4492k[i13 - 1];
            iA = (((i15 * 12000) / i17) + i18) * 4;
            i16 = 384;
        } else {
            if (i11 == 3) {
                i15 = i12 == 2 ? f4493l[i13 - 1] : f4494m[i13 - 1];
                iA = androidx.appcompat.app.r.a(i15, 144000, i17, i18);
                i16 = 1152;
            } else {
                i15 = f4495n[i13 - 1];
                int i19 = i12 == 1 ? 576 : 1152;
                iA = androidx.appcompat.app.r.a(i12 == 1 ? 72000 : 144000, i15, i17, i18);
                i16 = i19;
            }
        }
        String str = f4490h[3 - i12];
        int i20 = ((i10 >> 6) & 3) == 3 ? 1 : 2;
        jVar.f4496a = i11;
        jVar.f4497b = str;
        jVar.f4498c = iA;
        jVar.f4499d = i17;
        jVar.f4500e = i20;
        jVar.f4501f = i15 * 1000;
        jVar.f4502g = i16;
        return true;
    }
}
