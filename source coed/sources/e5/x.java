package e5;

import com.huawei.openalliance.ad.ppskit.constant.aw;

/* JADX INFO: loaded from: classes.dex */
public final class x {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String[] f22324a = {"audio/mpeg-L1", "audio/mpeg-L2", "audio/mpeg"};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int[] f22325b = {44100, 48000, 32000};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int[] f22326c = {32000, 64000, 96000, 128000, 160000, 192000, 224000, 256000, 288000, 320000, 352000, 384000, 416000, 448000};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int[] f22327d = {32000, 48000, 56000, 64000, 80000, 96000, 112000, 128000, 144000, 160000, 176000, 192000, 224000, 256000};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final int[] f22328e = {32000, 48000, 56000, 64000, 80000, 96000, 112000, 128000, 160000, 192000, 224000, 256000, 320000, 384000};

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final int[] f22329f = {32000, 40000, 48000, 56000, 64000, 80000, 96000, 112000, 128000, 160000, 192000, 224000, 256000, 320000};

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final int[] f22330g = {aw.ck, 16000, 24000, 32000, 40000, 48000, 56000, 64000, 80000, 96000, 112000, 128000, 144000, 160000};

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f22331a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f22332b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f22333c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f22334d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f22335e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f22336f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f22337g;

        public final boolean a(int i10) {
            int i11;
            int i12;
            int i13;
            int i14;
            if ((i10 & (-2097152)) != -2097152 || (i11 = (i10 >>> 19) & 3) == 1 || (i12 = (i10 >>> 17) & 3) == 0 || (i13 = (i10 >>> 12) & 15) == 0 || i13 == 15 || (i14 = (i10 >>> 10) & 3) == 3) {
                return false;
            }
            this.f22331a = i11;
            this.f22332b = x.f22324a[3 - i12];
            int i15 = x.f22325b[i14];
            this.f22334d = i15;
            if (i11 == 2) {
                this.f22334d = i15 / 2;
            } else if (i11 == 0) {
                this.f22334d = i15 / 4;
            }
            int i16 = (i10 >>> 9) & 1;
            int i17 = 1152;
            if (i12 != 1) {
                if (i12 != 2) {
                    if (i12 != 3) {
                        throw new IllegalArgumentException();
                    }
                    i17 = 384;
                }
            } else if (i11 != 3) {
                i17 = 576;
            }
            this.f22337g = i17;
            if (i12 == 3) {
                int i18 = i11 == 3 ? x.f22326c[i13 - 1] : x.f22327d[i13 - 1];
                this.f22336f = i18;
                this.f22333c = (((i18 * 12) / this.f22334d) + i16) * 4;
            } else {
                if (i11 == 3) {
                    int i19 = i12 == 2 ? x.f22328e[i13 - 1] : x.f22329f[i13 - 1];
                    this.f22336f = i19;
                    this.f22333c = ((i19 * 144) / this.f22334d) + i16;
                } else {
                    int i20 = x.f22330g[i13 - 1];
                    this.f22336f = i20;
                    this.f22333c = (((i12 == 1 ? 72 : 144) * i20) / this.f22334d) + i16;
                }
            }
            this.f22335e = ((i10 >> 6) & 3) == 3 ? 1 : 2;
            return true;
        }
    }

    public static int a(int i10) {
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        if ((i10 & (-2097152)) != -2097152 || (i11 = (i10 >>> 19) & 3) == 1 || (i12 = (i10 >>> 17) & 3) == 0 || (i13 = (i10 >>> 12) & 15) == 0 || i13 == 15 || (i14 = (i10 >>> 10) & 3) == 3) {
            return -1;
        }
        int i16 = f22325b[i14];
        if (i11 == 2) {
            i16 /= 2;
        } else if (i11 == 0) {
            i16 /= 4;
        }
        int i17 = (i10 >>> 9) & 1;
        if (i12 == 3) {
            return ((((i11 == 3 ? f22326c[i13 - 1] : f22327d[i13 - 1]) * 12) / i16) + i17) * 4;
        }
        if (i11 == 3) {
            i15 = i12 == 2 ? f22328e[i13 - 1] : f22329f[i13 - 1];
        } else {
            i15 = f22330g[i13 - 1];
        }
        if (i11 == 3) {
            return androidx.appcompat.app.r.a(i15, 144, i16, i17);
        }
        return androidx.appcompat.app.r.a(i12 == 1 ? 72 : 144, i15, i16, i17);
    }

    public static int b(int i10) {
        int i11;
        int i12;
        if ((i10 & (-2097152)) == -2097152 && (i11 = (i10 >>> 19) & 3) != 1 && (i12 = (i10 >>> 17) & 3) != 0) {
            int i13 = (i10 >>> 12) & 15;
            int i14 = (i10 >>> 10) & 3;
            if (i13 != 0 && i13 != 15 && i14 != 3) {
                if (i12 == 1) {
                    return i11 == 3 ? 1152 : 576;
                }
                if (i12 == 2) {
                    return 1152;
                }
                if (i12 == 3) {
                    return 384;
                }
                throw new IllegalArgumentException();
            }
        }
        return -1;
    }
}
