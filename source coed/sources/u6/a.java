package u6;

import android.graphics.Bitmap;
import d7.j0;
import d7.x;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.zip.Inflater;
import org.iq80.snappy.SnappyFramed;
import r6.b;
import r6.d;
import r6.f;

/* JADX INFO: loaded from: classes.dex */
public final class a extends b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f34690b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final x f34691c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final C0370a f34692d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Inflater f34693e;

    /* JADX INFO: renamed from: u6.a$a, reason: collision with other inner class name */
    public static final class C0370a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final x f34694a = new x();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int[] f34695b = new int[256];

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f34696c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f34697d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f34698e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f34699f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f34700g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f34701h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f34702i;
    }

    public a() {
        super("PgsDecoder");
        this.f34690b = new x();
        this.f34691c = new x();
        this.f34692d = new C0370a();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:21:0x007f  */
    @Override // r6.b
    public final d b(int i10, boolean z10, byte[] bArr) throws f {
        int[] iArr;
        r6.a aVarA;
        int i11;
        int iQ;
        int i12;
        int i13;
        int iS;
        x xVar = this.f34690b;
        xVar.y(i10, bArr);
        if (xVar.a() > 0 && (xVar.f21581a[xVar.f21582b] & 255) == 120) {
            if (this.f34693e == null) {
                this.f34693e = new Inflater();
            }
            Inflater inflater = this.f34693e;
            x xVar2 = this.f34691c;
            if (j0.C(xVar, xVar2, inflater)) {
                xVar.y(xVar2.f21583c, xVar2.f21581a);
            }
        }
        C0370a c0370a = this.f34692d;
        int i14 = 0;
        c0370a.f34697d = 0;
        int[] iArr2 = c0370a.f34695b;
        x xVar3 = c0370a.f34694a;
        c0370a.f34698e = 0;
        c0370a.f34699f = 0;
        c0370a.f34700g = 0;
        c0370a.f34701h = 0;
        c0370a.f34702i = 0;
        xVar3.x(0);
        c0370a.f34696c = false;
        ArrayList arrayList = new ArrayList();
        while (xVar.a() >= 3) {
            int i15 = xVar.f21583c;
            int iQ2 = xVar.q();
            int iV = xVar.v();
            int i16 = xVar.f21582b + iV;
            if (i16 > i15) {
                xVar.A(i15);
                iArr = iArr2;
                aVarA = null;
            } else {
                if (iQ2 != 128) {
                    switch (iQ2) {
                        case 20:
                            if (iV % 5 == 2) {
                                xVar.B(2);
                                Arrays.fill(iArr2, i14);
                                int i17 = iV / 5;
                                int i18 = 0;
                                while (i18 < i17) {
                                    int iQ3 = xVar.q();
                                    double dQ = xVar.q();
                                    double dQ2 = xVar.q() - 128;
                                    int[] iArr3 = iArr2;
                                    double dQ3 = xVar.q() - 128;
                                    iArr3[iQ3] = (j0.k((int) ((1.402d * dQ2) + dQ), 0, SnappyFramed.STREAM_IDENTIFIER_FLAG) << 16) | (xVar.q() << 24) | (j0.k((int) ((dQ - (0.34414d * dQ3)) - (dQ2 * 0.71414d)), 0, SnappyFramed.STREAM_IDENTIFIER_FLAG) << 8) | j0.k((int) ((dQ3 * 1.772d) + dQ), 0, SnappyFramed.STREAM_IDENTIFIER_FLAG);
                                    i18++;
                                    iArr2 = iArr3;
                                }
                                iArr = iArr2;
                                c0370a.f34696c = true;
                            } else {
                                iArr = iArr2;
                            }
                            break;
                        case 21:
                            if (iV >= 4) {
                                xVar.B(3);
                                int i19 = iV - 4;
                                if (!((128 & xVar.q()) != 0)) {
                                    i12 = xVar3.f21582b;
                                    i13 = xVar3.f21583c;
                                    if (i12 < i13 && i19 > 0) {
                                        int iMin = Math.min(i19, i13 - i12);
                                        xVar.c(i12, xVar3.f21581a, iMin);
                                        xVar3.A(i12 + iMin);
                                    }
                                } else if (i19 >= 7 && (iS = xVar.s()) >= 4) {
                                    c0370a.f34701h = xVar.v();
                                    c0370a.f34702i = xVar.v();
                                    xVar3.x(iS - 4);
                                    i19 = iV - 11;
                                    i12 = xVar3.f21582b;
                                    i13 = xVar3.f21583c;
                                    if (i12 < i13) {
                                        int iMin2 = Math.min(i19, i13 - i12);
                                        xVar.c(i12, xVar3.f21581a, iMin2);
                                        xVar3.A(i12 + iMin2);
                                    }
                                }
                            }
                            iArr = iArr2;
                            break;
                        case 22:
                            if (iV >= 19) {
                                c0370a.f34697d = xVar.v();
                                c0370a.f34698e = xVar.v();
                                xVar.B(11);
                                c0370a.f34699f = xVar.v();
                                c0370a.f34700g = xVar.v();
                            }
                            iArr = iArr2;
                            break;
                        default:
                            iArr = iArr2;
                            break;
                    }
                    aVarA = null;
                } else {
                    iArr = iArr2;
                    if (c0370a.f34697d == 0 || c0370a.f34698e == 0 || c0370a.f34701h == 0 || c0370a.f34702i == 0 || (i11 = xVar3.f21583c) == 0 || xVar3.f21582b != i11 || !c0370a.f34696c) {
                        aVarA = null;
                    } else {
                        xVar3.A(0);
                        int i20 = c0370a.f34701h * c0370a.f34702i;
                        int[] iArr4 = new int[i20];
                        int i21 = 0;
                        while (i21 < i20) {
                            int iQ4 = xVar3.q();
                            if (iQ4 != 0) {
                                iQ = i21 + 1;
                                iArr4[i21] = iArr[iQ4];
                            } else {
                                int iQ5 = xVar3.q();
                                if (iQ5 != 0) {
                                    iQ = ((iQ5 & 64) == 0 ? iQ5 & 63 : ((iQ5 & 63) << 8) | xVar3.q()) + i21;
                                    Arrays.fill(iArr4, i21, iQ, (iQ5 & 128) == 0 ? 0 : iArr[xVar3.q()]);
                                }
                            }
                            i21 = iQ;
                        }
                        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(iArr4, c0370a.f34701h, c0370a.f34702i, Bitmap.Config.ARGB_8888);
                        r6.a.C0327a c0327a = new r6.a.C0327a();
                        c0327a.f32064b = bitmapCreateBitmap;
                        float f10 = c0370a.f34699f;
                        float f11 = c0370a.f34697d;
                        c0327a.f32070h = f10 / f11;
                        c0327a.f32071i = 0;
                        float f12 = c0370a.f34700g;
                        float f13 = c0370a.f34698e;
                        c0327a.f32067e = f12 / f13;
                        c0327a.f32068f = 0;
                        c0327a.f32069g = 0;
                        c0327a.f32073l = c0370a.f34701h / f11;
                        c0327a.f32074m = c0370a.f34702i / f13;
                        aVarA = c0327a.a();
                    }
                    c0370a.f34697d = 0;
                    c0370a.f34698e = 0;
                    c0370a.f34699f = 0;
                    c0370a.f34700g = 0;
                    c0370a.f34701h = 0;
                    c0370a.f34702i = 0;
                    xVar3.x(0);
                    c0370a.f34696c = false;
                }
                xVar.A(i16);
            }
            if (aVarA != null) {
                arrayList.add(aVarA);
            }
            iArr2 = iArr;
            i14 = 0;
        }
        return new com.google.android.exoplayer2.ui.b(DesugarCollections.unmodifiableList(arrayList));
    }
}
