package t6;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.util.SparseArray;
import d7.j0;
import d7.w;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final byte[] f34245h = {0, 7, 8, 15};

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final byte[] f34246i = {0, 119, -120, -1};
    public static final byte[] j = {0, 17, 34, 51, 68, 85, 102, 119, -120, -103, -86, -69, -52, -35, -18, -1};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Paint f34247a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Paint f34248b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Canvas f34249c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final C0362b f34250d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f34251e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final h f34252f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Bitmap f34253g;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f34254a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int[] f34255b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int[] f34256c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int[] f34257d;

        public a(int i10, int[] iArr, int[] iArr2, int[] iArr3) {
            this.f34254a = i10;
            this.f34255b = iArr;
            this.f34256c = iArr2;
            this.f34257d = iArr3;
        }
    }

    /* JADX INFO: renamed from: t6.b$b, reason: collision with other inner class name */
    public static final class C0362b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f34258a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f34259b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f34260c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f34261d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f34262e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int f34263f;

        public C0362b(int i10, int i11, int i12, int i13, int i14, int i15) {
            this.f34258a = i10;
            this.f34259b = i11;
            this.f34260c = i12;
            this.f34261d = i13;
            this.f34262e = i14;
            this.f34263f = i15;
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f34264a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f34265b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final byte[] f34266c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final byte[] f34267d;

        public c(byte[] bArr, byte[] bArr2, int i10, boolean z10) {
            this.f34264a = i10;
            this.f34265b = z10;
            this.f34266c = bArr;
            this.f34267d = bArr2;
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f34268a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f34269b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final SparseArray<e> f34270c;

        public d(int i10, int i11, SparseArray sparseArray) {
            this.f34268a = i10;
            this.f34269b = i11;
            this.f34270c = sparseArray;
        }
    }

    public static final class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f34271a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f34272b;

        public e(int i10, int i11) {
            this.f34271a = i10;
            this.f34272b = i11;
        }
    }

    public static final class f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f34273a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f34274b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f34275c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f34276d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f34277e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int f34278f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final int f34279g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final int f34280h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final int f34281i;
        public final SparseArray<g> j;

        public f(int i10, boolean z10, int i11, int i12, int i13, int i14, int i15, int i16, int i17, SparseArray sparseArray) {
            this.f34273a = i10;
            this.f34274b = z10;
            this.f34275c = i11;
            this.f34276d = i12;
            this.f34277e = i13;
            this.f34278f = i14;
            this.f34279g = i15;
            this.f34280h = i16;
            this.f34281i = i17;
            this.j = sparseArray;
        }
    }

    public static final class g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f34282a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f34283b;

        public g(int i10, int i11) {
            this.f34282a = i10;
            this.f34283b = i11;
        }
    }

    public static final class h {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f34284a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f34285b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final SparseArray<f> f34286c = new SparseArray<>();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final SparseArray<a> f34287d = new SparseArray<>();

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final SparseArray<c> f34288e = new SparseArray<>();

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final SparseArray<a> f34289f = new SparseArray<>();

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final SparseArray<c> f34290g = new SparseArray<>();

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public C0362b f34291h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public d f34292i;

        public h(int i10, int i11) {
            this.f34284a = i10;
            this.f34285b = i11;
        }
    }

    public b(int i10, int i11) {
        Paint paint = new Paint();
        this.f34247a = paint;
        paint.setStyle(Paint.Style.FILL_AND_STROKE);
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC));
        paint.setPathEffect(null);
        Paint paint2 = new Paint();
        this.f34248b = paint2;
        paint2.setStyle(Paint.Style.FILL);
        paint2.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OVER));
        paint2.setPathEffect(null);
        this.f34249c = new Canvas();
        this.f34250d = new C0362b(719, 575, 0, 719, 0, 575);
        this.f34251e = new a(0, new int[]{0, -1, -16777216, -8421505}, b(), c());
        this.f34252f = new h(i10, i11);
    }

    public static byte[] a(int i10, int i11, w wVar) {
        byte[] bArr = new byte[i10];
        for (int i12 = 0; i12 < i10; i12++) {
            bArr[i12] = (byte) wVar.f(i11);
        }
        return bArr;
    }

    public static int[] b() {
        int[] iArr = new int[16];
        iArr[0] = 0;
        for (int i10 = 1; i10 < 16; i10++) {
            if (i10 < 8) {
                iArr[i10] = d(SnappyFramed.STREAM_IDENTIFIER_FLAG, (i10 & 1) != 0 ? SnappyFramed.STREAM_IDENTIFIER_FLAG : 0, (i10 & 2) != 0 ? SnappyFramed.STREAM_IDENTIFIER_FLAG : 0, (i10 & 4) != 0 ? SnappyFramed.STREAM_IDENTIFIER_FLAG : 0);
            } else {
                iArr[i10] = d(SnappyFramed.STREAM_IDENTIFIER_FLAG, (i10 & 1) != 0 ? 127 : 0, (i10 & 2) != 0 ? 127 : 0, (i10 & 4) == 0 ? 0 : 127);
            }
        }
        return iArr;
    }

    public static int[] c() {
        int[] iArr = new int[256];
        iArr[0] = 0;
        for (int i10 = 0; i10 < 256; i10++) {
            int i11 = SnappyFramed.STREAM_IDENTIFIER_FLAG;
            if (i10 < 8) {
                int i12 = (i10 & 1) != 0 ? SnappyFramed.STREAM_IDENTIFIER_FLAG : 0;
                int i13 = (i10 & 2) != 0 ? SnappyFramed.STREAM_IDENTIFIER_FLAG : 0;
                if ((i10 & 4) == 0) {
                    i11 = 0;
                }
                iArr[i10] = d(63, i12, i13, i11);
            } else {
                int i14 = i10 & 136;
                if (i14 == 0) {
                    iArr[i10] = d(SnappyFramed.STREAM_IDENTIFIER_FLAG, ((i10 & 1) != 0 ? 85 : 0) + ((i10 & 16) != 0 ? 170 : 0), ((i10 & 2) != 0 ? 85 : 0) + ((i10 & 32) != 0 ? 170 : 0), ((i10 & 4) == 0 ? 0 : 85) + ((i10 & 64) == 0 ? 0 : 170));
                } else if (i14 == 8) {
                    iArr[i10] = d(127, ((i10 & 1) != 0 ? 85 : 0) + ((i10 & 16) != 0 ? 170 : 0), ((i10 & 2) != 0 ? 85 : 0) + ((i10 & 32) != 0 ? 170 : 0), ((i10 & 4) == 0 ? 0 : 85) + ((i10 & 64) == 0 ? 0 : 170));
                } else if (i14 == 128) {
                    iArr[i10] = d(SnappyFramed.STREAM_IDENTIFIER_FLAG, ((i10 & 1) != 0 ? 43 : 0) + 127 + ((i10 & 16) != 0 ? 85 : 0), ((i10 & 2) != 0 ? 43 : 0) + 127 + ((i10 & 32) != 0 ? 85 : 0), ((i10 & 4) == 0 ? 0 : 43) + 127 + ((i10 & 64) == 0 ? 0 : 85));
                } else if (i14 == 136) {
                    iArr[i10] = d(SnappyFramed.STREAM_IDENTIFIER_FLAG, ((i10 & 1) != 0 ? 43 : 0) + ((i10 & 16) != 0 ? 85 : 0), ((i10 & 2) != 0 ? 43 : 0) + ((i10 & 32) != 0 ? 85 : 0), ((i10 & 4) == 0 ? 0 : 43) + ((i10 & 64) == 0 ? 0 : 85));
                }
            }
        }
        return iArr;
    }

    public static int d(int i10, int i11, int i12, int i13) {
        return (i10 << 24) | (i11 << 16) | (i12 << 8) | i13;
    }

    /* JADX WARN: Code duplicated, block: B:110:0x01d7 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:114:0x01f8  */
    /* JADX WARN: Code duplicated, block: B:118:0x0206 A[LOOP:3: B:87:0x0155->B:118:0x0206, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:132:0x0202 A[EDGE_INSN: B:132:0x0202->B:117:0x0202 BREAK  A[LOOP:3: B:87:0x0155->B:118:0x0206], SYNTHETIC] */
    public static void e(byte[] bArr, int[] iArr, int i10, int i11, int i12, Paint paint, Canvas canvas) {
        byte[] bArr2;
        int iF;
        int iF2;
        byte[] bArr3;
        boolean z10;
        int iF3;
        int iF4;
        int iF5;
        boolean z11;
        int iF6;
        w wVar = new w(bArr, bArr.length);
        int i13 = i11;
        int i14 = i12;
        byte[] bArrA = null;
        byte[] bArrA2 = null;
        byte[] bArrA3 = null;
        while (wVar.b() != 0) {
            int i15 = 8;
            int iF7 = wVar.f(8);
            if (iF7 != 240) {
                int i16 = 3;
                int i17 = 2;
                int i18 = 4;
                switch (iF7) {
                    case 16:
                        if (i10 == 3) {
                            bArr2 = bArrA == null ? f34246i : bArrA;
                        } else if (i10 == 2) {
                            bArr2 = bArrA3 == null ? f34245h : bArrA3;
                        } else {
                            bArr2 = null;
                        }
                        boolean z12 = false;
                        while (true) {
                            int iF8 = wVar.f(2);
                            if (iF8 != 0) {
                                iF = iF8;
                            } else {
                                if (wVar.e()) {
                                    int iF9 = wVar.f(3) + 3;
                                    iF = wVar.f(2);
                                    iF2 = iF9;
                                } else {
                                    if (wVar.e()) {
                                        iF = 0;
                                    } else {
                                        int iF10 = wVar.f(2);
                                        if (iF10 == 0) {
                                            iF = 0;
                                            z12 = true;
                                        } else if (iF10 == 1) {
                                            z12 = z12;
                                            iF = 0;
                                            iF2 = 2;
                                        } else if (iF10 == 2) {
                                            iF2 = wVar.f(4) + 12;
                                            iF = wVar.f(2);
                                            z12 = z12;
                                        } else if (iF10 != 3) {
                                            z12 = z12;
                                            iF = 0;
                                        } else {
                                            int iF11 = wVar.f(8) + 29;
                                            iF = wVar.f(2);
                                            iF2 = iF11;
                                        }
                                        iF2 = 0;
                                    }
                                    if (iF2 == 0 && paint != null) {
                                        if (bArr2 != 0) {
                                            iF = bArr2[iF];
                                        }
                                        paint.setColor(iArr[iF]);
                                        canvas.drawRect(i13, i14, i13 + iF2, i14 + 1, paint);
                                    }
                                    i13 += iF2;
                                    if (z12) {
                                        break;
                                    }
                                    paint = paint;
                                    z12 = z12;
                                }
                                if (iF2 == 0) {
                                }
                                i13 += iF2;
                                if (z12) {
                                    break;
                                    break;
                                } else {
                                    paint = paint;
                                    z12 = z12;
                                }
                            }
                            iF2 = 1;
                            if (iF2 == 0) {
                            }
                            i13 += iF2;
                            if (z12) {
                                break;
                                break;
                            } else {
                                paint = paint;
                                z12 = z12;
                            }
                        }
                        wVar.c();
                        break;
                    case 17:
                        if (i10 == 3) {
                            bArr3 = bArrA2 == null ? j : bArrA2;
                        } else {
                            bArr3 = null;
                        }
                        boolean z13 = false;
                        while (true) {
                            int iF12 = wVar.f(i18);
                            if (iF12 != 0) {
                                z10 = z13;
                                iF5 = iF12;
                                iF3 = 1;
                            } else if (wVar.e()) {
                                if (wVar.e()) {
                                    int iF13 = wVar.f(i17);
                                    if (iF13 == 0) {
                                        z10 = z13;
                                        iF3 = 1;
                                    } else if (iF13 != 1) {
                                        if (iF13 == i17) {
                                            iF3 = wVar.f(i18) + 9;
                                            iF4 = wVar.f(i18);
                                        } else if (iF13 != i16) {
                                            z10 = z13;
                                            iF3 = 0;
                                        } else {
                                            iF3 = wVar.f(i15) + 25;
                                            iF4 = wVar.f(i18);
                                        }
                                        iF5 = iF4;
                                    } else {
                                        z10 = z13;
                                        iF3 = 2;
                                    }
                                    iF5 = 0;
                                } else {
                                    iF3 = wVar.f(i17) + 4;
                                    iF5 = wVar.f(i18);
                                }
                                z10 = z13;
                            } else {
                                int iF14 = wVar.f(i16);
                                if (iF14 != 0) {
                                    iF3 = iF14 + 2;
                                    z10 = z13;
                                } else {
                                    z10 = true;
                                    iF3 = 0;
                                }
                                iF5 = 0;
                            }
                            if (iF3 != 0 && paint != null) {
                                if (bArr3 != 0) {
                                    iF5 = bArr3[iF5];
                                }
                                paint.setColor(iArr[iF5]);
                                canvas.drawRect(i13, i14, i13 + iF3, i14 + 1, paint);
                            }
                            i13 += iF3;
                            if (z10) {
                                break;
                            }
                            z13 = z10;
                            i16 = 3;
                            i17 = 2;
                            i18 = 4;
                            i15 = 8;
                        }
                        wVar.c();
                        break;
                    case 18:
                        boolean z14 = false;
                        while (true) {
                            int iF15 = wVar.f(8);
                            if (iF15 != 0) {
                                z11 = z14;
                                iF6 = 1;
                            } else if (wVar.e()) {
                                z11 = z14;
                                iF6 = wVar.f(7);
                                iF15 = wVar.f(8);
                            } else {
                                int iF16 = wVar.f(7);
                                if (iF16 != 0) {
                                    z11 = z14;
                                    iF6 = iF16;
                                    iF15 = 0;
                                } else {
                                    iF15 = 0;
                                    z11 = true;
                                    iF6 = 0;
                                }
                            }
                            if (iF6 != 0 && paint != null) {
                                paint.setColor(iArr[iF15]);
                                canvas.drawRect(i13, i14, i13 + iF6, i14 + 1, paint);
                            }
                            i13 += iF6;
                            if (z11) {
                                break;
                            } else {
                                z14 = z11;
                            }
                        }
                        break;
                    default:
                        switch (iF7) {
                            case 32:
                                bArrA3 = a(4, 4, wVar);
                                break;
                            case 33:
                                bArrA = a(4, 8, wVar);
                                break;
                            case 34:
                                bArrA2 = a(16, 8, wVar);
                                break;
                        }
                        break;
                }
            } else {
                i14 += 2;
                i13 = i11;
            }
        }
    }

    public static a f(w wVar, int i10) {
        int[] iArr;
        int iF;
        int i11;
        int iF2;
        int iF3;
        int iF4;
        int i12 = 8;
        int iF5 = wVar.f(8);
        wVar.l(8);
        int i13 = 2;
        int i14 = i10 - 2;
        int[] iArr2 = {0, -1, -16777216, -8421505};
        int[] iArrB = b();
        int[] iArrC = c();
        while (i14 > 0) {
            int iF6 = wVar.f(i12);
            int iF7 = wVar.f(i12);
            if ((iF7 & 128) != 0) {
                iArr = iArr2;
            } else {
                iArr = (iF7 & 64) != 0 ? iArrB : iArrC;
            }
            if ((iF7 & 1) != 0) {
                iF3 = wVar.f(i12);
                iF4 = wVar.f(i12);
                iF = wVar.f(i12);
                iF2 = wVar.f(i12);
                i11 = i14 - 6;
            } else {
                int iF8 = wVar.f(6) << i13;
                int iF9 = wVar.f(4) << 4;
                iF = wVar.f(4) << 4;
                i11 = i14 - 4;
                iF2 = wVar.f(i13) << 6;
                iF3 = iF8;
                iF4 = iF9;
            }
            if (iF3 == 0) {
                iF4 = 0;
                iF = 0;
                iF2 = SnappyFramed.STREAM_IDENTIFIER_FLAG;
            }
            double d10 = iF3;
            double d11 = iF4 - 128;
            double d12 = iF - 128;
            iArr[iF6] = d((byte) (255 - (iF2 & SnappyFramed.STREAM_IDENTIFIER_FLAG)), j0.k((int) ((1.402d * d11) + d10), 0, SnappyFramed.STREAM_IDENTIFIER_FLAG), j0.k((int) ((d10 - (0.34414d * d12)) - (d11 * 0.71414d)), 0, SnappyFramed.STREAM_IDENTIFIER_FLAG), j0.k((int) ((d12 * 1.772d) + d10), 0, SnappyFramed.STREAM_IDENTIFIER_FLAG));
            i14 = i11;
            iF5 = iF5;
            iArrC = iArrC;
            i12 = 8;
            i13 = 2;
        }
        return new a(iF5, iArr2, iArrB, iArrC);
    }

    public static c g(w wVar) {
        byte[] bArr;
        int iF = wVar.f(16);
        wVar.l(4);
        int iF2 = wVar.f(2);
        boolean zE = wVar.e();
        wVar.l(1);
        byte[] bArr2 = j0.f21518f;
        if (iF2 != 1) {
            if (iF2 == 0) {
                int iF3 = wVar.f(16);
                int iF4 = wVar.f(16);
                if (iF3 > 0) {
                    bArr2 = new byte[iF3];
                    wVar.h(iF3, bArr2);
                }
                if (iF4 > 0) {
                    bArr = new byte[iF4];
                    wVar.h(iF4, bArr);
                }
            }
            return new c(bArr2, bArr, iF, zE);
        }
        wVar.l(wVar.f(8) * 16);
        bArr = bArr2;
        return new c(bArr2, bArr, iF, zE);
    }
}
