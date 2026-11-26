package e5;

import org.videolan.libvlc.MediaPlayer;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int[] f22154a = {1, 2, 3, 6};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int[] f22155b = {48000, 44100, 32000};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int[] f22156c = {24000, 22050, 16000};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int[] f22157d = {2, 1, 2, 3, 3, 4, 4, 5};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final int[] f22158e = {32, 40, 48, 56, 64, 80, 96, 112, 128, 160, 192, 224, 256, 320, 384, 448, 512, 576, 640};

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final int[] f22159f = {69, 87, 104, 121, 139, 174, 208, 243, MediaPlayer.Event.ESSelected, 348, 417, 487, 557, 696, 835, 975, 1114, 1253, 1393};

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f22160a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f22161b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f22162c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f22163d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f22164e;

        public a(String str, int i10, int i11, int i12, int i13) {
            this.f22160a = str;
            this.f22162c = i10;
            this.f22161b = i11;
            this.f22163d = i12;
            this.f22164e = i13;
        }
    }

    public static int a(int i10, int i11) {
        int i12 = i11 / 2;
        if (i10 < 0 || i10 >= 3 || i11 < 0 || i12 >= 19) {
            return -1;
        }
        int i13 = f22155b[i10];
        if (i13 == 44100) {
            return ((i11 % 2) + f22159f[i12]) * 2;
        }
        int i14 = f22158e[i12];
        return i13 == 32000 ? i14 * 6 : i14 * 4;
    }

    public static a b(d7.w wVar) {
        int iA;
        int i10;
        int i11;
        String str;
        int i12;
        int i13;
        int iF;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19 = (wVar.f21578b * 8) + wVar.f21579c;
        wVar.l(40);
        boolean z10 = wVar.f(5) > 10;
        wVar.j(i19);
        int[] iArr = f22157d;
        int[] iArr2 = f22155b;
        int i20 = -1;
        if (z10) {
            wVar.l(16);
            int iF2 = wVar.f(2);
            if (iF2 == 0) {
                i20 = 0;
            } else if (iF2 == 1) {
                i20 = 1;
            } else if (iF2 == 2) {
                i20 = 2;
            }
            wVar.l(3);
            iA = (wVar.f(11) + 1) * 2;
            int iF3 = wVar.f(2);
            if (iF3 == 3) {
                i14 = f22156c[wVar.f(2)];
                i15 = 6;
                iF = 3;
            } else {
                iF = wVar.f(2);
                int i21 = f22154a[iF];
                i14 = iArr2[iF3];
                i15 = i21;
            }
            int i22 = i15 * 256;
            int iF4 = wVar.f(3);
            boolean zE = wVar.e();
            i11 = iArr[iF4] + (zE ? 1 : 0);
            wVar.l(10);
            if (wVar.e()) {
                wVar.l(8);
            }
            if (iF4 == 0) {
                wVar.l(5);
                if (wVar.e()) {
                    wVar.l(8);
                }
            }
            if (i20 == 1 && wVar.e()) {
                wVar.l(16);
            }
            if (wVar.e()) {
                if (iF4 > 2) {
                    wVar.l(2);
                }
                if ((iF4 & 1) == 0 || iF4 <= 2) {
                    i17 = 6;
                } else {
                    i17 = 6;
                    wVar.l(6);
                }
                if ((iF4 & 4) != 0) {
                    wVar.l(i17);
                }
                if (zE && wVar.e()) {
                    wVar.l(5);
                }
                if (i20 == 0) {
                    if (wVar.e()) {
                        i18 = 6;
                        wVar.l(6);
                    } else {
                        i18 = 6;
                    }
                    if (iF4 == 0 && wVar.e()) {
                        wVar.l(i18);
                    }
                    if (wVar.e()) {
                        wVar.l(i18);
                    }
                    int i23 = 2;
                    int iF5 = wVar.f(2);
                    if (iF5 == 1) {
                        wVar.l(5);
                    } else {
                        if (iF5 == 2) {
                            wVar.l(12);
                        } else if (iF5 == 3) {
                            int iF6 = wVar.f(5);
                            if (wVar.e()) {
                                wVar.l(5);
                                if (wVar.e()) {
                                    wVar.l(4);
                                }
                                if (wVar.e()) {
                                    wVar.l(4);
                                }
                                if (wVar.e()) {
                                    wVar.l(4);
                                }
                                if (wVar.e()) {
                                    wVar.l(4);
                                }
                                if (wVar.e()) {
                                    wVar.l(4);
                                }
                                if (wVar.e()) {
                                    wVar.l(4);
                                }
                                if (wVar.e()) {
                                    wVar.l(4);
                                }
                                if (wVar.e()) {
                                    if (wVar.e()) {
                                        wVar.l(4);
                                    }
                                    if (wVar.e()) {
                                        wVar.l(4);
                                    }
                                }
                            }
                            if (wVar.e()) {
                                wVar.l(5);
                                if (wVar.e()) {
                                    wVar.l(7);
                                    if (wVar.e()) {
                                        wVar.l(8);
                                    }
                                }
                            }
                            i23 = 2;
                            wVar.l((iF6 + 2) * 8);
                            wVar.c();
                        }
                        i23 = 2;
                    }
                    if (iF4 < i23) {
                        if (wVar.e()) {
                            wVar.l(14);
                        }
                        if (iF4 == 0 && wVar.e()) {
                            wVar.l(14);
                        }
                    }
                    if (wVar.e()) {
                        if (iF == 0) {
                            wVar.l(5);
                        } else {
                            for (int i24 = 0; i24 < i15; i24++) {
                                if (wVar.e()) {
                                    wVar.l(5);
                                }
                            }
                        }
                    }
                }
            }
            if (wVar.e()) {
                wVar.l(5);
                if (iF4 == 2) {
                    wVar.l(4);
                }
                if (iF4 >= 6) {
                    wVar.l(2);
                }
                if (wVar.e()) {
                    wVar.l(8);
                }
                if (iF4 == 0 && wVar.e()) {
                    wVar.l(8);
                }
                if (iF3 < 3) {
                    wVar.k();
                }
            }
            if (i20 == 0 && iF != 3) {
                wVar.k();
            }
            if (i20 == 2 && (iF == 3 || wVar.e())) {
                i16 = 6;
                wVar.l(6);
            } else {
                i16 = 6;
            }
            str = (wVar.e() && wVar.f(i16) == 1 && wVar.f(8) == 1) ? "audio/eac3-joc" : "audio/eac3";
            i12 = i14;
            i13 = i22;
        } else {
            wVar.l(32);
            int iF7 = wVar.f(2);
            String str2 = iF7 == 3 ? null : "audio/ac3";
            iA = a(iF7, wVar.f(6));
            wVar.l(8);
            int iF8 = wVar.f(3);
            if ((iF8 & 1) == 0 || iF8 == 1) {
                i10 = 2;
            } else {
                i10 = 2;
                wVar.l(2);
            }
            if ((iF8 & 4) != 0) {
                wVar.l(i10);
            }
            if (iF8 == i10) {
                wVar.l(i10);
            }
            i20 = iF7 < 3 ? iArr2[iF7] : -1;
            i11 = iArr[iF8] + (wVar.e() ? 1 : 0);
            str = str2;
            i12 = i20;
            i13 = 1536;
        }
        return new a(str, i11, i12, iA, i13);
    }
}
