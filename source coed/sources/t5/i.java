package t5;

import c5.c1;
import com.google.android.exoplayer2.Format;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import d7.p;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import l5.x;
import org.checkerframework.checker.nullness.qual.EnsuresNonNullIf;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class i extends h {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public a f34235n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f34236o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f34237p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public x.c f34238q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public x.a f34239r;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final x.c f34240a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final byte[] f34241b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final x.b[] f34242c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f34243d;

        public a(x.c cVar, byte[] bArr, x.b[] bVarArr, int i10) {
            this.f34240a = cVar;
            this.f34241b = bArr;
            this.f34242c = bVarArr;
            this.f34243d = i10;
        }
    }

    @Override // t5.h
    public final void a(long j) {
        this.f34227g = j;
        this.f34237p = j != 0;
        x.c cVar = this.f34238q;
        this.f34236o = cVar != null ? cVar.f27381e : 0;
    }

    @Override // t5.h
    public final long b(d7.x xVar) {
        byte b10 = xVar.f21581a[0];
        if ((b10 & 1) == 1) {
            return -1L;
        }
        a aVar = this.f34235n;
        d7.a.e(aVar);
        int i10 = aVar.f34243d;
        x.c cVar = aVar.f34240a;
        int i11 = !aVar.f34242c[(b10 >> 1) & (SnappyFramed.STREAM_IDENTIFIER_FLAG >>> (8 - i10))].f27376a ? cVar.f27381e : cVar.f27382f;
        long j = this.f34237p ? (this.f34236o + i11) / 4 : 0;
        byte[] bArr = xVar.f21581a;
        int length = bArr.length;
        int i12 = xVar.f21583c + 4;
        if (length < i12) {
            byte[] bArrCopyOf = Arrays.copyOf(bArr, i12);
            xVar.y(bArrCopyOf.length, bArrCopyOf);
        } else {
            xVar.z(i12);
        }
        byte[] bArr2 = xVar.f21581a;
        int i13 = xVar.f21583c;
        bArr2[i13 - 4] = (byte) (j & 255);
        bArr2[i13 - 3] = (byte) ((j >>> 8) & 255);
        bArr2[i13 - 2] = (byte) ((j >>> 16) & 255);
        bArr2[i13 - 1] = (byte) ((j >>> 24) & 255);
        this.f34237p = true;
        this.f34236o = i11;
        return j;
    }

    /* JADX WARN: Code duplicated, block: B:173:0x03da A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:175:0x03dd  */
    @Override // t5.h
    @EnsuresNonNullIf(expression = {"#3.format"}, result = false)
    public final boolean c(d7.x xVar, long j, h.a aVar) throws IOException {
        a aVar2;
        int i10;
        if (this.f34235n != null) {
            aVar.f34233a.getClass();
            return false;
        }
        x.c cVar = this.f34238q;
        if (cVar != null) {
            if (this.f34239r == null) {
                this.f34239r = x.a(xVar, true, true);
            } else {
                int i11 = xVar.f21583c;
                byte[] bArr = new byte[i11];
                System.arraycopy(xVar.f21581a, 0, bArr, 0, i11);
                int i12 = cVar.f27377a;
                int i13 = 5;
                x.b(5, xVar, false);
                int iQ = xVar.q() + 1;
                a5.h hVar = new a5.h(xVar.f21581a);
                hVar.e(xVar.f21582b * 8);
                int i14 = 0;
                while (true) {
                    int i15 = 16;
                    if (i14 >= iQ) {
                        int i16 = 6;
                        int iC = hVar.c(6) + 1;
                        for (int i17 = 0; i17 < iC; i17++) {
                            if (hVar.c(16) != 0) {
                                throw c1.a(null, "placeholder of time domain transforms not zeroed out");
                            }
                        }
                        int i18 = 1;
                        int iC2 = hVar.c(6) + 1;
                        int i19 = 0;
                        while (true) {
                            int i20 = 3;
                            if (i19 >= iC2) {
                                int iC3 = hVar.c(i16) + 1;
                                int i21 = 0;
                                while (i21 < iC3) {
                                    if (hVar.c(16) > 2) {
                                        throw c1.a(null, "residueType greater than 2 is not decodable");
                                    }
                                    hVar.e(24);
                                    hVar.e(24);
                                    hVar.e(24);
                                    int iC4 = hVar.c(i16) + 1;
                                    int i22 = 8;
                                    hVar.e(8);
                                    int[] iArr = new int[iC4];
                                    for (int i23 = 0; i23 < iC4; i23++) {
                                        iArr[i23] = ((hVar.b() ? hVar.c(5) : 0) * 8) + hVar.c(3);
                                    }
                                    int i24 = 0;
                                    while (i24 < iC4) {
                                        int i25 = 0;
                                        while (i25 < i22) {
                                            if ((iArr[i24] & (1 << i25)) != 0) {
                                                hVar.e(i22);
                                            }
                                            i25++;
                                            i22 = 8;
                                        }
                                        i24++;
                                        i22 = 8;
                                    }
                                    i21++;
                                    i16 = 6;
                                }
                                int iC5 = hVar.c(i16) + 1;
                                for (int i26 = 0; i26 < iC5; i26++) {
                                    int iC6 = hVar.c(16);
                                    if (iC6 != 0) {
                                        p.b("VorbisUtil", "mapping type other than 0 not supported: " + iC6);
                                    } else {
                                        int iC7 = hVar.b() ? hVar.c(4) + 1 : 1;
                                        if (hVar.b()) {
                                            int iC8 = hVar.c(8) + 1;
                                            for (int i27 = 0; i27 < iC8; i27++) {
                                                int i28 = i12 - 1;
                                                int i29 = 0;
                                                for (int i30 = i28; i30 > 0; i30 >>>= 1) {
                                                    i29++;
                                                }
                                                hVar.e(i29);
                                                int i31 = 0;
                                                while (i28 > 0) {
                                                    i31++;
                                                    i28 >>>= 1;
                                                }
                                                hVar.e(i31);
                                            }
                                        }
                                        if (hVar.c(2) != 0) {
                                            throw c1.a(null, "to reserved bits must be zero after mapping coupling steps");
                                        }
                                        if (iC7 > 1) {
                                            for (int i32 = 0; i32 < i12; i32++) {
                                                hVar.e(4);
                                            }
                                        }
                                        for (int i33 = 0; i33 < iC7; i33++) {
                                            hVar.e(8);
                                            hVar.e(8);
                                            hVar.e(8);
                                        }
                                    }
                                }
                                int iC9 = hVar.c(6);
                                int i34 = iC9 + 1;
                                x.b[] bVarArr = new x.b[i34];
                                for (int i35 = 0; i35 < i34; i35++) {
                                    boolean zB = hVar.b();
                                    hVar.c(16);
                                    hVar.c(16);
                                    hVar.c(8);
                                    bVarArr[i35] = new x.b(zB);
                                }
                                if (!hVar.b()) {
                                    throw c1.a(null, "framing bit after modes not set as expected");
                                }
                                int i36 = 0;
                                while (iC9 > 0) {
                                    i36++;
                                    iC9 >>>= 1;
                                }
                                aVar2 = new a(cVar, bArr, bVarArr, i36);
                                break;
                            }
                            int iC10 = hVar.c(i15);
                            if (iC10 == 0) {
                                int i37 = 8;
                                hVar.e(8);
                                hVar.e(16);
                                hVar.e(16);
                                hVar.e(6);
                                hVar.e(8);
                                int iC11 = hVar.c(4) + 1;
                                int i38 = 0;
                                while (i38 < iC11) {
                                    hVar.e(i37);
                                    i38++;
                                    i37 = 8;
                                }
                            } else {
                                if (iC10 != i18) {
                                    throw c1.a(null, "floor type greater than 1 not decodable: " + iC10);
                                }
                                int iC12 = hVar.c(5);
                                int[] iArr2 = new int[iC12];
                                int i39 = -1;
                                for (int i40 = 0; i40 < iC12; i40++) {
                                    int iC13 = hVar.c(4);
                                    iArr2[i40] = iC13;
                                    if (iC13 > i39) {
                                        i39 = iC13;
                                    }
                                }
                                int i41 = i39 + 1;
                                int[] iArr3 = new int[i41];
                                int i42 = 0;
                                while (i42 < i41) {
                                    iArr3[i42] = hVar.c(i20) + 1;
                                    int iC14 = hVar.c(2);
                                    int i43 = 8;
                                    if (iC14 > 0) {
                                        hVar.e(8);
                                    }
                                    int i44 = 0;
                                    for (int i45 = 1; i44 < (i45 << iC14); i45 = 1) {
                                        hVar.e(i43);
                                        i44++;
                                        i43 = 8;
                                    }
                                    i42++;
                                    i20 = 3;
                                }
                                hVar.e(2);
                                int iC15 = hVar.c(4);
                                int i46 = 0;
                                int i47 = 0;
                                for (int i48 = 0; i48 < iC12; i48++) {
                                    i46 += iArr3[iArr2[i48]];
                                    while (i47 < i46) {
                                        hVar.e(iC15);
                                        i47++;
                                    }
                                }
                            }
                            i19++;
                            i16 = 6;
                            i15 = 16;
                            i18 = 1;
                        }
                    } else {
                        if (hVar.c(24) != 5653314) {
                            throw c1.a(null, "expected code book to start with [0x56, 0x43, 0x42] at " + ((hVar.f354b * 8) + hVar.f355c));
                        }
                        int iC16 = hVar.c(16);
                        int iC17 = hVar.c(24);
                        long[] jArr = new long[iC17];
                        long jFloor = 0;
                        if (hVar.b()) {
                            int iC18 = hVar.c(i13) + 1;
                            i10 = iC17;
                            int i49 = 0;
                            while (i49 < i10) {
                                int i50 = 0;
                                for (int i51 = i10 - i49; i51 > 0; i51 >>>= 1) {
                                    i50++;
                                }
                                int iC19 = hVar.c(i50);
                                int i52 = 0;
                                while (i52 < iC19 && i49 < i10) {
                                    jArr[i49] = iC18;
                                    i49++;
                                    i52++;
                                    iQ = iQ;
                                }
                                iC18++;
                                iQ = iQ;
                            }
                        } else {
                            boolean zB2 = hVar.b();
                            int i53 = 0;
                            while (i53 < iC17) {
                                if (!zB2) {
                                    jArr[i53] = hVar.c(i13) + 1;
                                } else if (hVar.b()) {
                                    jArr[i53] = hVar.c(i13) + 1;
                                } else {
                                    jArr[i53] = 0;
                                }
                                i53++;
                                iC17 = iC17;
                            }
                            i10 = iC17;
                        }
                        int i54 = iQ;
                        int iC20 = hVar.c(4);
                        if (iC20 > 2) {
                            throw c1.a(null, "lookup type greater than 2 not decodable: " + iC20);
                        }
                        if (iC20 == 1 || iC20 == 2) {
                            hVar.e(32);
                            hVar.e(32);
                            int iC21 = hVar.c(4) + 1;
                            hVar.e(1);
                            if (iC20 != 1) {
                                jFloor = ((long) i10) * ((long) iC16);
                            } else if (iC16 != 0) {
                                jFloor = (long) Math.floor(Math.pow(i10, 1.0d / ((double) iC16)));
                            }
                            hVar.e((int) (((long) iC21) * jFloor));
                        }
                        i14++;
                        iQ = i54;
                        i13 = 5;
                    }
                }
            }
            this.f34235n = aVar2;
            if (aVar2 == null) {
                return true;
            }
            x.c cVar2 = aVar2.f34240a;
            ArrayList arrayList = new ArrayList();
            arrayList.add(cVar2.f27383g);
            arrayList.add(aVar2.f34241b);
            Format.b bVar = new Format.b();
            bVar.f9448k = "audio/vorbis";
            bVar.f9444f = cVar2.f27380d;
            bVar.f9445g = cVar2.f27379c;
            bVar.f9460x = cVar2.f27377a;
            bVar.f9461y = cVar2.f27378b;
            bVar.f9450m = arrayList;
            aVar.f34233a = new Format(bVar);
            return true;
        }
        x.b(1, xVar, false);
        xVar.i();
        int iQ2 = xVar.q();
        int i55 = xVar.i();
        int iF = xVar.f();
        int i56 = iF <= 0 ? -1 : iF;
        int iF2 = xVar.f();
        int i57 = iF2 <= 0 ? -1 : iF2;
        xVar.f();
        int iQ3 = xVar.q();
        int iPow = (int) Math.pow(2.0d, iQ3 & 15);
        int iPow2 = (int) Math.pow(2.0d, (iQ3 & ct.f14579i) >> 4);
        xVar.q();
        this.f34238q = new x.c(iQ2, i55, i56, i57, iPow, iPow2, Arrays.copyOf(xVar.f21581a, xVar.f21583c));
        aVar2 = null;
        this.f34235n = aVar2;
        if (aVar2 == null) {
            return true;
        }
        x.c cVar3 = aVar2.f34240a;
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(cVar3.f27383g);
        arrayList2.add(aVar2.f34241b);
        Format.b bVar2 = new Format.b();
        bVar2.f9448k = "audio/vorbis";
        bVar2.f9444f = cVar3.f27380d;
        bVar2.f9445g = cVar3.f27379c;
        bVar2.f9460x = cVar3.f27377a;
        bVar2.f9461y = cVar3.f27378b;
        bVar2.f9450m = arrayList2;
        aVar.f34233a = new Format(bVar2);
        return true;
    }

    @Override // t5.h
    public final void d(boolean z10) {
        super.d(z10);
        if (z10) {
            this.f34235n = null;
            this.f34238q = null;
            this.f34239r = null;
        }
        this.f34236o = 0;
        this.f34237p = false;
    }
}
