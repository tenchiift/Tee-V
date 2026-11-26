package s5;

import android.util.Pair;
import c5.c1;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.drm.DrmInitData;
import com.google.android.exoplayer2.video.ColorInfo;
import com.google.android.gms.common.api.internal.z;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import com.unity3d.services.core.device.MimeTypes;
import d7.j0;
import d7.p;
import d7.s;
import d7.w;
import d7.x;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import l5.q;
import org.iq80.snappy.SnappyFramed;
import q9.l0;
import q9.r;
import zc.g0;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final byte[] f32415a;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f32416a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f32417b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f32418c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f32419d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final boolean f32420e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final x f32421f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final x f32422g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f32423h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f32424i;

        public a(x xVar, x xVar2, boolean z10) throws c1 {
            this.f32422g = xVar;
            this.f32421f = xVar2;
            this.f32420e = z10;
            xVar2.A(12);
            this.f32416a = xVar2.t();
            xVar.A(12);
            this.f32424i = xVar.t();
            l5.k.a("first_chunk must be 1", xVar.d() == 1);
            this.f32417b = -1;
        }

        public final boolean a() {
            int i10 = this.f32417b + 1;
            this.f32417b = i10;
            if (i10 == this.f32416a) {
                return false;
            }
            boolean z10 = this.f32420e;
            x xVar = this.f32421f;
            this.f32419d = z10 ? xVar.u() : xVar.r();
            if (this.f32417b == this.f32423h) {
                x xVar2 = this.f32422g;
                this.f32418c = xVar2.t();
                xVar2.B(4);
                int i11 = this.f32424i - 1;
                this.f32424i = i11;
                this.f32423h = i11 > 0 ? xVar2.t() - 1 : -1;
            }
            return true;
        }
    }

    /* JADX INFO: renamed from: s5.b$b, reason: collision with other inner class name */
    public interface InterfaceC0337b {
        int a();

        int b();

        int c();
    }

    public static final class c implements InterfaceC0337b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f32425a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f32426b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final x f32427c;

        public c(s5.a.b bVar, Format format) {
            x xVar = bVar.f32414b;
            this.f32427c = xVar;
            xVar.A(12);
            int iT = xVar.t();
            if ("audio/raw".equals(format.f9425l)) {
                int iX = j0.x(format.A, format.f9437y);
                if (iT == 0 || iT % iX != 0) {
                    p.f("AtomParsers", "Audio sample size mismatch. stsd sample size: " + iX + ", stsz sample size: " + iT);
                    iT = iX;
                }
            }
            this.f32425a = iT == 0 ? -1 : iT;
            this.f32426b = xVar.t();
        }

        @Override // s5.b.InterfaceC0337b
        public final int a() {
            int i10 = this.f32425a;
            return i10 == -1 ? this.f32427c.t() : i10;
        }

        @Override // s5.b.InterfaceC0337b
        public final int b() {
            return this.f32426b;
        }

        @Override // s5.b.InterfaceC0337b
        public final int c() {
            return this.f32425a;
        }
    }

    public static final class d implements InterfaceC0337b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final x f32428a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f32429b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f32430c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f32431d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f32432e;

        public d(s5.a.b bVar) {
            x xVar = bVar.f32414b;
            this.f32428a = xVar;
            xVar.A(12);
            this.f32430c = xVar.t() & SnappyFramed.STREAM_IDENTIFIER_FLAG;
            this.f32429b = xVar.t();
        }

        @Override // s5.b.InterfaceC0337b
        public final int a() {
            x xVar = this.f32428a;
            int i10 = this.f32430c;
            if (i10 == 8) {
                return xVar.q();
            }
            if (i10 == 16) {
                return xVar.v();
            }
            int i11 = this.f32431d;
            this.f32431d = i11 + 1;
            if (i11 % 2 != 0) {
                return this.f32432e & 15;
            }
            int iQ = xVar.q();
            this.f32432e = iQ;
            return (iQ & ct.f14579i) >> 4;
        }

        @Override // s5.b.InterfaceC0337b
        public final int b() {
            return this.f32429b;
        }

        @Override // s5.b.InterfaceC0337b
        public final int c() {
            return -1;
        }
    }

    static {
        int i10 = j0.f21513a;
        f32415a = "OpusHead".getBytes(p9.c.f30913c);
    }

    public static Pair a(int i10, x xVar) {
        xVar.A(i10 + 12);
        xVar.B(1);
        b(xVar);
        xVar.B(2);
        int iQ = xVar.q();
        if ((iQ & 128) != 0) {
            xVar.B(2);
        }
        if ((iQ & 64) != 0) {
            xVar.B(xVar.v());
        }
        if ((iQ & 32) != 0) {
            xVar.B(2);
        }
        xVar.B(1);
        b(xVar);
        String strE = s.e(xVar.q());
        if ("audio/mpeg".equals(strE) || "audio/vnd.dts".equals(strE) || "audio/vnd.dts.hd".equals(strE)) {
            return Pair.create(strE, null);
        }
        xVar.B(12);
        xVar.B(1);
        int iB = b(xVar);
        byte[] bArr = new byte[iB];
        xVar.c(0, bArr, iB);
        return Pair.create(strE, bArr);
    }

    public static int b(x xVar) {
        int iQ = xVar.q();
        int i10 = iQ & 127;
        while ((iQ & 128) == 128) {
            iQ = xVar.q();
            i10 = (i10 << 7) | (iQ & 127);
        }
        return i10;
    }

    public static Pair<Integer, k> c(x xVar, int i10, int i11) throws c1 {
        k kVar;
        Pair<Integer, k> pairCreate;
        int i12;
        int i13;
        int i14 = xVar.f21582b;
        while (i14 - i10 < i11) {
            xVar.A(i14);
            int iD = xVar.d();
            l5.k.a("childAtomSize must be positive", iD > 0);
            if (xVar.d() == 1936289382) {
                int i15 = i14 + 8;
                int i16 = -1;
                Integer numValueOf = null;
                String strO = null;
                int i17 = 0;
                while (i15 - i14 < iD) {
                    xVar.A(i15);
                    int iD2 = xVar.d();
                    int iD3 = xVar.d();
                    if (iD3 == 1718775137) {
                        numValueOf = Integer.valueOf(xVar.d());
                    } else if (iD3 == 1935894637) {
                        xVar.B(4);
                        strO = xVar.o(4, p9.c.f30913c);
                    } else if (iD3 == 1935894633) {
                        i16 = i15;
                        i17 = iD2;
                    }
                    i15 += iD2;
                }
                byte[] bArr = null;
                if ("cenc".equals(strO) || "cbc1".equals(strO) || "cens".equals(strO) || "cbcs".equals(strO)) {
                    l5.k.a("frma atom is mandatory", numValueOf != null);
                    l5.k.a("schi atom is mandatory", i16 != -1);
                    int i18 = i16 + 8;
                    while (true) {
                        if (i18 - i16 >= i17) {
                            kVar = null;
                            break;
                        }
                        xVar.A(i18);
                        int iD4 = xVar.d();
                        if (xVar.d() == 1952804451) {
                            int iB = s5.a.b(xVar.d());
                            xVar.B(1);
                            if (iB == 0) {
                                xVar.B(1);
                                i13 = 0;
                                i12 = 0;
                            } else {
                                int iQ = xVar.q();
                                i12 = iQ & 15;
                                i13 = (iQ & ct.f14579i) >> 4;
                            }
                            boolean z10 = xVar.q() == 1;
                            int iQ2 = xVar.q();
                            byte[] bArr2 = new byte[16];
                            xVar.c(0, bArr2, 16);
                            if (z10 && iQ2 == 0) {
                                int iQ3 = xVar.q();
                                byte[] bArr3 = new byte[iQ3];
                                xVar.c(0, bArr3, iQ3);
                                bArr = bArr3;
                            }
                            kVar = new k(z10, strO, iQ2, bArr2, i13, i12, bArr);
                            break;
                        }
                        i18 += iD4;
                    }
                    l5.k.a("tenc atom is mandatory", kVar != null);
                    int i19 = j0.f21513a;
                    pairCreate = Pair.create(numValueOf, kVar);
                } else {
                    pairCreate = null;
                }
                if (pairCreate != null) {
                    return pairCreate;
                }
            }
            i14 += iD;
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0285 A[DONT_INVERT, LOOP:12: B:100:0x0285->B:104:0x028f, LOOP_START, PHI: r17
      0x0285: PHI (r17v4 int) = (r17v3 int), (r17v5 int) binds: [B:99:0x0283, B:104:0x028f] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:101:0x0287  */
    /* JADX WARN: Code duplicated, block: B:104:0x028f A[LOOP:12: B:100:0x0285->B:104:0x028f, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:105:0x0295 A[EDGE_INSN: B:105:0x0295->B:106:0x0296 BREAK  A[LOOP:12: B:100:0x0285->B:104:0x028f]] */
    /* JADX WARN: Code duplicated, block: B:107:0x0298 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:112:0x02a2  */
    /* JADX WARN: Code duplicated, block: B:114:0x02de  */
    /* JADX WARN: Code duplicated, block: B:115:0x02e1  */
    /* JADX WARN: Code duplicated, block: B:120:0x02ff  */
    /* JADX WARN: Code duplicated, block: B:122:0x030d  */
    /* JADX WARN: Code duplicated, block: B:124:0x031b  */
    /* JADX WARN: Code duplicated, block: B:152:0x03d7  */
    /* JADX WARN: Code duplicated, block: B:153:0x03da  */
    /* JADX WARN: Code duplicated, block: B:156:0x03e4  */
    /* JADX WARN: Code duplicated, block: B:158:0x03ea  */
    /* JADX WARN: Code duplicated, block: B:161:0x03f3 A[LOOP:4: B:159:0x03f0->B:161:0x03f3, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:164:0x0418  */
    /* JADX WARN: Code duplicated, block: B:166:0x041b  */
    /* JADX WARN: Code duplicated, block: B:167:0x041d  */
    /* JADX WARN: Code duplicated, block: B:171:0x042e  */
    /* JADX WARN: Code duplicated, block: B:173:0x0439  */
    /* JADX WARN: Code duplicated, block: B:181:0x0470  */
    /* JADX WARN: Code duplicated, block: B:182:0x0472  */
    /* JADX WARN: Code duplicated, block: B:184:0x0479  */
    /* JADX WARN: Code duplicated, block: B:188:0x0492  */
    /* JADX WARN: Code duplicated, block: B:189:0x0494  */
    /* JADX WARN: Code duplicated, block: B:192:0x0499  */
    /* JADX WARN: Code duplicated, block: B:193:0x049c  */
    /* JADX WARN: Code duplicated, block: B:195:0x049f  */
    /* JADX WARN: Code duplicated, block: B:196:0x04a2  */
    /* JADX WARN: Code duplicated, block: B:198:0x04a5  */
    /* JADX WARN: Code duplicated, block: B:199:0x04a7  */
    /* JADX WARN: Code duplicated, block: B:201:0x04ab  */
    /* JADX WARN: Code duplicated, block: B:202:0x04ae  */
    /* JADX WARN: Code duplicated, block: B:206:0x04ba  */
    /* JADX WARN: Code duplicated, block: B:208:0x04c6  */
    /* JADX WARN: Code duplicated, block: B:211:0x04d5  */
    /* JADX WARN: Code duplicated, block: B:237:0x0277 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:238:0x01f3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:242:0x01eb A[EDGE_INSN: B:242:0x01eb->B:70:0x01eb BREAK  A[LOOP:10: B:66:0x01ce->B:69:0x01d6], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:245:0x0295 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:246:0x028d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:62:0x019a  */
    /* JADX WARN: Code duplicated, block: B:65:0x01c8  */
    /* JADX WARN: Code duplicated, block: B:67:0x01d0  */
    /* JADX WARN: Code duplicated, block: B:69:0x01d6 A[LOOP:10: B:66:0x01ce->B:69:0x01d6, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:73:0x0211 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:74:0x0213  */
    /* JADX WARN: Code duplicated, block: B:76:0x0217 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:81:0x0232  */
    /* JADX WARN: Code duplicated, block: B:84:0x023a  */
    /* JADX WARN: Code duplicated, block: B:85:0x023c  */
    /* JADX WARN: Code duplicated, block: B:88:0x0241  */
    /* JADX WARN: Code duplicated, block: B:90:0x0247  */
    /* JADX WARN: Code duplicated, block: B:93:0x0257 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:95:0x0266  */
    public static m d(j jVar, s5.a.C0336a c0336a, q qVar) throws c1 {
        InterfaceC0337b dVar;
        boolean z10;
        int iT;
        int iT2;
        int iT3;
        int iC;
        int i10;
        InterfaceC0337b interfaceC0337b;
        long j;
        x xVar;
        long[] jArr;
        long[] jArr2;
        int i11;
        long j10;
        long[] jArr3;
        int[] iArr;
        long[] jArrCopyOf;
        int[] iArrCopyOf;
        x xVar2;
        int i12;
        int i13;
        int i14;
        long j11;
        long j12;
        int i15;
        int i16;
        int i17;
        int iT4;
        int iD;
        int i18;
        int i19;
        int i20;
        int i21;
        int i22;
        int[] iArrCopyOf2;
        int i23;
        boolean z11;
        String str;
        long[] jArr4;
        long[] jArr5;
        int[] iArr2;
        int iMax;
        long j13;
        long j14;
        int i24;
        boolean zA;
        int i25;
        int iA;
        int i26;
        int iT5;
        int[] iArr3;
        long jK;
        int i27;
        int i28;
        long j15;
        int[] iArr4;
        long[] jArr6;
        long[] jArr7;
        int i29;
        int i30;
        boolean z12;
        int[] iArr5;
        int[] iArr6;
        int i31;
        boolean z13;
        int i32;
        int i33;
        int i34;
        int[] iArr7;
        int[] iArr8;
        boolean z14;
        boolean z15;
        long[] jArr8;
        int[] iArr9;
        int i35;
        int[] iArr10;
        long[] jArr9;
        int i36;
        long j16;
        int i37;
        int i38;
        long j17;
        int i39;
        int i40;
        int[] iArr11;
        int[] iArr12;
        long j18;
        int i41;
        int i42;
        int i43;
        boolean z16;
        long j19;
        int i44;
        boolean z17;
        Format format = jVar.f32515f;
        s5.a.b bVarD = c0336a.d(1937011578);
        if (bVarD != null) {
            dVar = new c(bVarD, format);
        } else {
            s5.a.b bVarD2 = c0336a.d(1937013298);
            if (bVarD2 == null) {
                throw c1.a(null, "Track has no sample table size information");
            }
            dVar = new d(bVarD2);
        }
        int iB = dVar.b();
        if (iB == 0) {
            return new m(jVar, new long[0], new int[0], 0, new long[0], new int[0], 0L);
        }
        s5.a.b bVarD3 = c0336a.d(1937007471);
        if (bVarD3 == null) {
            bVarD3 = c0336a.d(1668232756);
            bVarD3.getClass();
            z10 = true;
        } else {
            z10 = false;
        }
        x xVar3 = bVarD3.f32414b;
        s5.a.b bVarD4 = c0336a.d(1937011555);
        bVarD4.getClass();
        x xVar4 = bVarD4.f32414b;
        s5.a.b bVarD5 = c0336a.d(1937011827);
        bVarD5.getClass();
        x xVar5 = bVarD5.f32414b;
        s5.a.b bVarD6 = c0336a.d(1937011571);
        x xVar6 = bVarD6 != null ? bVarD6.f32414b : null;
        s5.a.b bVarD7 = c0336a.d(1668576371);
        x xVar7 = bVarD7 != null ? bVarD7.f32414b : null;
        a aVar = new a(xVar4, xVar3, z10);
        xVar5.A(12);
        int iT6 = xVar5.t() - 1;
        int iT7 = xVar5.t();
        int iT8 = xVar5.t();
        if (xVar7 != null) {
            xVar7.A(12);
            iT = xVar7.t();
        } else {
            iT = 0;
        }
        if (xVar6 != null) {
            xVar6.A(12);
            iT2 = xVar6.t();
            if (iT2 > 0) {
                iT3 = xVar6.t() - 1;
            } else {
                xVar6 = null;
            }
            iC = dVar.c();
            i10 = jVar.f32511b;
            interfaceC0337b = dVar;
            j = jVar.f32512c;
            xVar = xVar7;
            jArr = jVar.f32518i;
            jArr2 = jVar.f32517h;
            i11 = iT2;
            String str2 = format.f9425l;
            j10 = 0;
            if (iC == -1 && (("audio/raw".equals(str2) || "audio/g711-mlaw".equals(str2) || "audio/g711-alaw".equals(str2)) && iT6 == 0 && iT == 0 && i11 == 0)) {
                int i45 = aVar.f32416a;
                long[] jArr10 = new long[i45];
                int[] iArr13 = new int[i45];
                while (aVar.a()) {
                    int i46 = aVar.f32417b;
                    long[] jArr11 = jArr10;
                    int[] iArr14 = iArr13;
                    jArr11[i46] = aVar.f32419d;
                    iArr14[i46] = aVar.f32418c;
                    jArr10 = jArr11;
                    iArr13 = iArr14;
                }
                long[] jArr12 = jArr10;
                int[] iArr15 = iArr13;
                long j20 = iT8;
                int i47 = 8192 / iC;
                int i48 = 0;
                int iG = 0;
                while (i48 < i45) {
                    iG += j0.g(iArr15[i48], i47);
                    i48++;
                    iC = iC;
                }
                int i49 = iC;
                long[] jArr13 = new long[iG];
                iArrCopyOf2 = new int[iG];
                long[] jArr14 = new long[iG];
                iArr2 = new int[iG];
                int i50 = 0;
                int i51 = 0;
                iMax = 0;
                int i52 = 0;
                while (i50 < i45) {
                    int i53 = iArr15[i50];
                    long j21 = jArr12[i50];
                    int i54 = i50;
                    int i55 = i53;
                    while (i55 > 0) {
                        int iMin = Math.min(i47, i55);
                        jArr13[i52] = j21;
                        int i56 = i55;
                        int i57 = i49 * iMin;
                        iArrCopyOf2[i52] = i57;
                        iMax = Math.max(iMax, i57);
                        jArr14[i52] = ((long) i51) * j20;
                        iArr2[i52] = 1;
                        j21 += (long) iArrCopyOf2[i52];
                        i51 += iMin;
                        i55 = i56 - iMin;
                        i52++;
                        i45 = i45;
                    }
                    i50 = i54 + 1;
                }
                j13 = ((long) i51) * j20;
                jArr4 = jArr13;
                jArr5 = jArr14;
            } else {
                jArr3 = new long[iB];
                iArr = new int[iB];
                jArrCopyOf = new long[iB];
                iArrCopyOf = new int[iB];
                xVar2 = xVar6;
                i12 = iT8;
                i13 = i11;
                i14 = iT7;
                j11 = 0;
                j12 = 0;
                i15 = 0;
                i16 = 0;
                i17 = 0;
                iT4 = iT3;
                iD = 0;
                i18 = iT;
                i19 = iT6;
                i20 = 0;
                while (true) {
                    if (i20 >= iB) {
                        i21 = i19;
                        i22 = i14;
                        iArrCopyOf2 = iArr;
                        i23 = i16;
                        break;
                    }
                    j14 = j12;
                    i24 = i16;
                    zA = true;
                    while (i24 == 0) {
                        zA = aVar.a();
                        if (!zA) {
                            break;
                        }
                        int i58 = i19;
                        long j22 = aVar.f32419d;
                        i24 = aVar.f32418c;
                        j14 = j22;
                        i19 = i58;
                        i14 = i14;
                        iB = iB;
                    }
                    i25 = iB;
                    i21 = i19;
                    i22 = i14;
                    if (!zA) {
                        p.f("AtomParsers", "Unexpected end of chunk data");
                        long[] jArrCopyOf2 = Arrays.copyOf(jArr3, i20);
                        iArrCopyOf2 = Arrays.copyOf(iArr, i20);
                        jArrCopyOf = Arrays.copyOf(jArrCopyOf, i20);
                        iArrCopyOf = Arrays.copyOf(iArrCopyOf, i20);
                        iB = i20;
                        jArr3 = jArrCopyOf2;
                        i23 = i24;
                        break;
                    }
                    if (xVar != null) {
                        iT5 = i17;
                        while (iT5 == 0 && i18 > 0) {
                            iT5 = xVar.t();
                            iD = xVar.d();
                            i18--;
                        }
                        i17 = iT5 - 1;
                    }
                    jArr3[i20] = j14;
                    iA = interfaceC0337b.a();
                    iArr[i20] = iA;
                    if (iA > i15) {
                        i15 = iA;
                    }
                    jArrCopyOf[i20] = j11 + ((long) iD);
                    if (xVar2 == null) {
                        i26 = 1;
                    } else {
                        i26 = 0;
                    }
                    iArrCopyOf[i20] = i26;
                    if (i20 == iT4) {
                        iArrCopyOf[i20] = 1;
                        i13--;
                        if (i13 > 0) {
                            xVar2.getClass();
                            iT4 = xVar2.t() - 1;
                        }
                    }
                    j11 += (long) i12;
                    i14 = i22 - 1;
                    if (i14 == 0 || i21 <= 0) {
                        i19 = i21;
                    } else {
                        int iT9 = xVar5.t();
                        int iD2 = xVar5.d();
                        i19 = i21 - 1;
                        i14 = iT9;
                        i12 = iD2;
                    }
                    long j23 = j14 + ((long) iArr[i20]);
                    i16 = i24 - 1;
                    i20++;
                    j12 = j23;
                    iB = i25;
                }
                long j24 = j11 + ((long) iD);
                if (xVar == null) {
                    z11 = true;
                    break;
                }
                while (true) {
                    if (i18 <= 0) {
                        z11 = true;
                        break;
                    }
                    if (xVar.t() != 0) {
                        z11 = false;
                        break;
                    }
                    xVar.d();
                    i18--;
                }
                if (i13 == 0 || i22 != 0 || i23 != 0 || i21 != 0 || i17 != 0 || !z11) {
                    StringBuilder sb2 = new StringBuilder("Inconsistent stbl box for track ");
                    sb2.append(jVar.f32510a);
                    sb2.append(": remainingSynchronizationSamples ");
                    sb2.append(i13);
                    sb2.append(", remainingSamplesAtTimestampDelta ");
                    sb2.append(i22);
                    sb2.append(", remainingSamplesInChunk ");
                    sb2.append(i23);
                    sb2.append(", remainingTimestampDeltaChanges ");
                    sb2.append(i21);
                    sb2.append(", remainingSamplesAtTimestampOffset ");
                    sb2.append(i17);
                    if (z11) {
                        str = "";
                    } else {
                        str = ", ctts invalid";
                    }
                    sb2.append(str);
                    p.f("AtomParsers", sb2.toString());
                }
                jArr4 = jArr3;
                jArr5 = jArrCopyOf;
                iArr2 = iArrCopyOf;
                iMax = i15;
                j13 = j24;
            }
            iArr3 = iArrCopyOf2;
            jK = j0.K(j13, 1000000L, jVar.f32512c);
            if (jArr2 == null) {
                j0.L(jArr5, j);
                return new m(jVar, jArr4, iArr3, iMax, jArr5, iArr2, jK);
            }
            int i59 = iMax;
            i27 = iB;
            i28 = i59;
            j15 = j13;
            iArr4 = iArr2;
            jArr6 = jArr5;
            if (jArr7.length == 1) {
                i29 = i10;
                if (i29 == 1 || jArr6.length < 2) {
                    jArr7 = jArr2;
                    jArr7 = jArr2;
                } else {
                    jArr.getClass();
                    long j25 = jArr[0];
                    long[] jArr15 = jArr4;
                    long jK2 = j0.K(jArr7[0], jVar.f32512c, jVar.f32513d) + j25;
                    int length = jArr6.length - 1;
                    int iK = j0.k(4, 0, length);
                    int iK2 = j0.k(jArr6.length - 4, 0, length);
                    long j26 = jArr6[0];
                    if (j26 > j25 || j25 >= jArr6[iK] || jArr6[iK2] >= jK2 || jK2 > j15) {
                        jArr7 = jArr2;
                        jArr7 = jArr2;
                        jArr7 = jArr2;
                        jArr7 = jArr2;
                        z17 = false;
                    } else {
                        z17 = true;
                    }
                    if (z17) {
                        long jK3 = j0.K(j25 - j26, format.f9438z, jVar.f32512c);
                        long jK4 = j0.K(j15 - jK2, format.f9438z, jVar.f32512c);
                        if (jK3 != 0 || jK4 != 0) {
                            jArr7 = jArr2;
                            jArr7 = jArr2;
                            if (jK3 <= 2147483647L && jK4 <= 2147483647L) {
                                qVar.f27356a = (int) jK3;
                                qVar.f27357b = (int) jK4;
                                j0.L(jArr6, j);
                                return new m(jVar, jArr15, iArr3, i28, jArr6, iArr4, j0.K(jArr7[0], 1000000L, jVar.f32513d));
                            }
                        }
                        jArr7 = jArr2;
                        iArr4 = iArr4;
                        iArr3 = iArr3;
                        i28 = i28;
                        jArr4 = jArr15;
                    } else {
                        jArr7 = jArr2;
                        jArr4 = jArr15;
                        iArr3 = iArr3;
                        i28 = i28;
                    }
                }
            } else {
                jArr7 = jArr2;
                i29 = i10;
            }
            i30 = 1;
            if (jArr7.length == 1) {
                if (jArr7[0] == 0) {
                    jArr.getClass();
                    j19 = jArr[0];
                    for (i44 = 0; i44 < jArr6.length; i44++) {
                        jArr6[i44] = j0.K(jArr6[i44] - j19, 1000000L, jVar.f32512c);
                    }
                    return new m(jVar, jArr4, iArr3, i28, jArr6, iArr4, j0.K(j15 - j19, 1000000L, jVar.f32512c));
                }
                i30 = 1;
            }
            if (i29 == i30) {
                z12 = true;
            } else {
                z12 = false;
            }
            iArr5 = new int[jArr7.length];
            iArr6 = new int[jArr7.length];
            jArr.getClass();
            i31 = 0;
            z13 = false;
            i32 = 0;
            i33 = 0;
            while (i31 < jArr7.length) {
                iArr11 = iArr5;
                iArr12 = iArr6;
                j18 = jArr[i31];
                if (j18 != -1) {
                    i41 = i31;
                    boolean z18 = z13;
                    long jK5 = j0.K(jArr7[i31], jVar.f32512c, jVar.f32513d);
                    iArr11[i41] = j0.f(jArr6, j18, true);
                    iArr12[i41] = j0.b(jArr6, j18 + jK5, z12);
                    while (true) {
                        i42 = iArr11[i41];
                        i43 = iArr12[i41];
                        if (i42 >= i43 || (iArr4[i42] & 1) != 0) {
                            break;
                        }
                        iArr11[i41] = i42 + 1;
                    }
                    int i60 = (i43 - i42) + i32;
                    if (i33 != i42) {
                        z16 = true;
                    } else {
                        z16 = false;
                    }
                    z13 = z18 | z16;
                    i33 = i43;
                    i32 = i60;
                } else {
                    i41 = i31;
                }
                i31 = i41 + 1;
                iArr5 = iArr11;
                iArr6 = iArr12;
                i28 = i28;
            }
            i34 = i28;
            iArr7 = iArr5;
            iArr8 = iArr6;
            boolean z19 = z13;
            if (i32 != i27) {
                z14 = true;
            } else {
                z14 = false;
            }
            z15 = z19 | z14;
            if (z15) {
                jArr8 = new long[i32];
            } else {
                jArr8 = jArr4;
            }
            if (z15) {
                iArr9 = new int[i32];
            } else {
                iArr9 = iArr3;
            }
            if (z15) {
                i35 = 0;
            } else {
                i35 = i34;
            }
            if (z15) {
                iArr10 = new int[i32];
            } else {
                iArr10 = iArr4;
            }
            jArr9 = new long[i32];
            i36 = i35;
            j16 = 0;
            i37 = 0;
            i38 = 0;
            while (i37 < jArr7.length) {
                j17 = jArr[i37];
                i39 = iArr7[i37];
                long[] jArr16 = jArr7;
                i40 = iArr8[i37];
                int i61 = i36;
                if (z15) {
                    int i62 = i40 - i39;
                    System.arraycopy(jArr4, i39, jArr8, i38, i62);
                    System.arraycopy(iArr3, i39, iArr9, i38, i62);
                    System.arraycopy(iArr4, i39, iArr10, i38, i62);
                }
                i36 = i61;
                while (i39 < i40) {
                    long[] jArr17 = jArr4;
                    int[] iArr16 = iArr3;
                    long jK6 = j0.K(j16, 1000000L, jVar.f32513d);
                    long j27 = jArr6[i39] - j17;
                    long[] jArr18 = jArr6;
                    int[] iArr17 = iArr4;
                    long j28 = j10;
                    jArr9[i38] = jK6 + j0.K(Math.max(j28, j27), 1000000L, jVar.f32512c);
                    if (!z15 && iArr9[i38] > i36) {
                        i36 = iArr16[i39];
                    }
                    i38++;
                    i39++;
                    j10 = j28;
                    jArr4 = jArr17;
                    iArr3 = iArr16;
                    iArr4 = iArr17;
                    jArr6 = jArr18;
                }
                j16 += jArr16[i37];
                i37++;
                jArr4 = jArr4;
                iArr3 = iArr3;
                iArr4 = iArr4;
                jArr6 = jArr6;
                jArr7 = jArr16;
            }
            return new m(jVar, jArr8, iArr9, i36, jArr9, iArr10, j0.K(j16, 1000000L, jVar.f32513d));
        }
        iT2 = 0;
        iT3 = -1;
        iC = dVar.c();
        i10 = jVar.f32511b;
        interfaceC0337b = dVar;
        j = jVar.f32512c;
        xVar = xVar7;
        jArr = jVar.f32518i;
        jArr2 = jVar.f32517h;
        i11 = iT2;
        String str3 = format.f9425l;
        j10 = 0;
        if (iC == -1) {
            jArr3 = new long[iB];
            iArr = new int[iB];
            jArrCopyOf = new long[iB];
            iArrCopyOf = new int[iB];
            xVar2 = xVar6;
            i12 = iT8;
            i13 = i11;
            i14 = iT7;
            j11 = 0;
            j12 = 0;
            i15 = 0;
            i16 = 0;
            i17 = 0;
            iT4 = iT3;
            iD = 0;
            i18 = iT;
            i19 = iT6;
            i20 = 0;
            while (true) {
                if (i20 >= iB) {
                    i21 = i19;
                    i22 = i14;
                    iArrCopyOf2 = iArr;
                    i23 = i16;
                    break;
                }
                j14 = j12;
                i24 = i16;
                zA = true;
                while (i24 == 0) {
                    zA = aVar.a();
                    if (!zA) {
                        break;
                        break;
                    }
                    int i510 = i19;
                    long j29 = aVar.f32419d;
                    i24 = aVar.f32418c;
                    j14 = j29;
                    i19 = i510;
                    i14 = i14;
                    iB = iB;
                }
                i25 = iB;
                i21 = i19;
                i22 = i14;
                if (!zA) {
                    p.f("AtomParsers", "Unexpected end of chunk data");
                    long[] jArrCopyOf3 = Arrays.copyOf(jArr3, i20);
                    iArrCopyOf2 = Arrays.copyOf(iArr, i20);
                    jArrCopyOf = Arrays.copyOf(jArrCopyOf, i20);
                    iArrCopyOf = Arrays.copyOf(iArrCopyOf, i20);
                    iB = i20;
                    jArr3 = jArrCopyOf3;
                    i23 = i24;
                    break;
                }
                if (xVar != null) {
                    iT5 = i17;
                    while (iT5 == 0) {
                        iT5 = xVar.t();
                        iD = xVar.d();
                        i18--;
                    }
                    i17 = iT5 - 1;
                }
                jArr3[i20] = j14;
                iA = interfaceC0337b.a();
                iArr[i20] = iA;
                if (iA > i15) {
                    i15 = iA;
                }
                jArrCopyOf[i20] = j11 + ((long) iD);
                if (xVar2 == null) {
                    i26 = 1;
                } else {
                    i26 = 0;
                }
                iArrCopyOf[i20] = i26;
                if (i20 == iT4) {
                    iArrCopyOf[i20] = 1;
                    i13--;
                    if (i13 > 0) {
                        xVar2.getClass();
                        iT4 = xVar2.t() - 1;
                    }
                }
                j11 += (long) i12;
                i14 = i22 - 1;
                if (i14 == 0) {
                    i19 = i21;
                } else {
                    i19 = i21;
                }
                long j210 = j14 + ((long) iArr[i20]);
                i16 = i24 - 1;
                i20++;
                j12 = j210;
                iB = i25;
            }
            long j211 = j11 + ((long) iD);
            if (xVar == null) {
                z11 = true;
                break;
            }
            while (true) {
                if (i18 <= 0) {
                    z11 = true;
                    break;
                }
                if (xVar.t() != 0) {
                    z11 = false;
                    break;
                }
                xVar.d();
                i18--;
            }
            if (i13 == 0) {
                StringBuilder sb3 = new StringBuilder("Inconsistent stbl box for track ");
                sb3.append(jVar.f32510a);
                sb3.append(": remainingSynchronizationSamples ");
                sb3.append(i13);
                sb3.append(", remainingSamplesAtTimestampDelta ");
                sb3.append(i22);
                sb3.append(", remainingSamplesInChunk ");
                sb3.append(i23);
                sb3.append(", remainingTimestampDeltaChanges ");
                sb3.append(i21);
                sb3.append(", remainingSamplesAtTimestampOffset ");
                sb3.append(i17);
                if (z11) {
                    str = ", ctts invalid";
                } else {
                    str = "";
                }
                sb3.append(str);
                p.f("AtomParsers", sb3.toString());
            } else {
                StringBuilder sb4 = new StringBuilder("Inconsistent stbl box for track ");
                sb4.append(jVar.f32510a);
                sb4.append(": remainingSynchronizationSamples ");
                sb4.append(i13);
                sb4.append(", remainingSamplesAtTimestampDelta ");
                sb4.append(i22);
                sb4.append(", remainingSamplesInChunk ");
                sb4.append(i23);
                sb4.append(", remainingTimestampDeltaChanges ");
                sb4.append(i21);
                sb4.append(", remainingSamplesAtTimestampOffset ");
                sb4.append(i17);
                if (z11) {
                    str = ", ctts invalid";
                } else {
                    str = "";
                }
                sb4.append(str);
                p.f("AtomParsers", sb4.toString());
            }
            jArr4 = jArr3;
            jArr5 = jArrCopyOf;
            iArr2 = iArrCopyOf;
            iMax = i15;
            j13 = j211;
        } else {
            jArr3 = new long[iB];
            iArr = new int[iB];
            jArrCopyOf = new long[iB];
            iArrCopyOf = new int[iB];
            xVar2 = xVar6;
            i12 = iT8;
            i13 = i11;
            i14 = iT7;
            j11 = 0;
            j12 = 0;
            i15 = 0;
            i16 = 0;
            i17 = 0;
            iT4 = iT3;
            iD = 0;
            i18 = iT;
            i19 = iT6;
            i20 = 0;
            while (true) {
                if (i20 >= iB) {
                    i21 = i19;
                    i22 = i14;
                    iArrCopyOf2 = iArr;
                    i23 = i16;
                    break;
                }
                j14 = j12;
                i24 = i16;
                zA = true;
                while (i24 == 0) {
                    zA = aVar.a();
                    if (!zA) {
                        break;
                        break;
                    }
                    int i511 = i19;
                    long j212 = aVar.f32419d;
                    i24 = aVar.f32418c;
                    j14 = j212;
                    i19 = i511;
                    i14 = i14;
                    iB = iB;
                }
                i25 = iB;
                i21 = i19;
                i22 = i14;
                if (!zA) {
                    p.f("AtomParsers", "Unexpected end of chunk data");
                    long[] jArrCopyOf4 = Arrays.copyOf(jArr3, i20);
                    iArrCopyOf2 = Arrays.copyOf(iArr, i20);
                    jArrCopyOf = Arrays.copyOf(jArrCopyOf, i20);
                    iArrCopyOf = Arrays.copyOf(iArrCopyOf, i20);
                    iB = i20;
                    jArr3 = jArrCopyOf4;
                    i23 = i24;
                    break;
                }
                if (xVar != null) {
                    iT5 = i17;
                    while (iT5 == 0) {
                        iT5 = xVar.t();
                        iD = xVar.d();
                        i18--;
                    }
                    i17 = iT5 - 1;
                }
                jArr3[i20] = j14;
                iA = interfaceC0337b.a();
                iArr[i20] = iA;
                if (iA > i15) {
                    i15 = iA;
                }
                jArrCopyOf[i20] = j11 + ((long) iD);
                if (xVar2 == null) {
                    i26 = 1;
                } else {
                    i26 = 0;
                }
                iArrCopyOf[i20] = i26;
                if (i20 == iT4) {
                    iArrCopyOf[i20] = 1;
                    i13--;
                    if (i13 > 0) {
                        xVar2.getClass();
                        iT4 = xVar2.t() - 1;
                    }
                }
                j11 += (long) i12;
                i14 = i22 - 1;
                if (i14 == 0) {
                    i19 = i21;
                } else {
                    i19 = i21;
                }
                long j213 = j14 + ((long) iArr[i20]);
                i16 = i24 - 1;
                i20++;
                j12 = j213;
                iB = i25;
            }
            long j214 = j11 + ((long) iD);
            if (xVar == null) {
                z11 = true;
                break;
            }
            while (true) {
                if (i18 <= 0) {
                    z11 = true;
                    break;
                }
                if (xVar.t() != 0) {
                    z11 = false;
                    break;
                }
                xVar.d();
                i18--;
            }
            if (i13 == 0) {
                StringBuilder sb5 = new StringBuilder("Inconsistent stbl box for track ");
                sb5.append(jVar.f32510a);
                sb5.append(": remainingSynchronizationSamples ");
                sb5.append(i13);
                sb5.append(", remainingSamplesAtTimestampDelta ");
                sb5.append(i22);
                sb5.append(", remainingSamplesInChunk ");
                sb5.append(i23);
                sb5.append(", remainingTimestampDeltaChanges ");
                sb5.append(i21);
                sb5.append(", remainingSamplesAtTimestampOffset ");
                sb5.append(i17);
                if (z11) {
                    str = ", ctts invalid";
                } else {
                    str = "";
                }
                sb5.append(str);
                p.f("AtomParsers", sb5.toString());
            } else {
                StringBuilder sb6 = new StringBuilder("Inconsistent stbl box for track ");
                sb6.append(jVar.f32510a);
                sb6.append(": remainingSynchronizationSamples ");
                sb6.append(i13);
                sb6.append(", remainingSamplesAtTimestampDelta ");
                sb6.append(i22);
                sb6.append(", remainingSamplesInChunk ");
                sb6.append(i23);
                sb6.append(", remainingTimestampDeltaChanges ");
                sb6.append(i21);
                sb6.append(", remainingSamplesAtTimestampOffset ");
                sb6.append(i17);
                if (z11) {
                    str = ", ctts invalid";
                } else {
                    str = "";
                }
                sb6.append(str);
                p.f("AtomParsers", sb6.toString());
            }
            jArr4 = jArr3;
            jArr5 = jArrCopyOf;
            iArr2 = iArrCopyOf;
            iMax = i15;
            j13 = j214;
        }
        iArr3 = iArrCopyOf2;
        jK = j0.K(j13, 1000000L, jVar.f32512c);
        if (jArr2 == null) {
            j0.L(jArr5, j);
            return new m(jVar, jArr4, iArr3, iMax, jArr5, iArr2, jK);
        }
        int i512 = iMax;
        i27 = iB;
        i28 = i512;
        j15 = j13;
        iArr4 = iArr2;
        jArr6 = jArr5;
        if (jArr7.length == 1) {
            i29 = i10;
            if (i29 == 1) {
                jArr7 = jArr2;
                jArr7 = jArr2;
            } else {
                jArr7 = jArr2;
                jArr7 = jArr2;
            }
        } else {
            jArr7 = jArr2;
            i29 = i10;
        }
        i30 = 1;
        if (jArr7.length == 1) {
            if (jArr7[0] == 0) {
                jArr.getClass();
                j19 = jArr[0];
                while (i44 < jArr6.length) {
                    jArr6[i44] = j0.K(jArr6[i44] - j19, 1000000L, jVar.f32512c);
                }
                return new m(jVar, jArr4, iArr3, i28, jArr6, iArr4, j0.K(j15 - j19, 1000000L, jVar.f32512c));
            }
            i30 = 1;
        }
        if (i29 == i30) {
            z12 = true;
        } else {
            z12 = false;
        }
        iArr5 = new int[jArr7.length];
        iArr6 = new int[jArr7.length];
        jArr.getClass();
        i31 = 0;
        z13 = false;
        i32 = 0;
        i33 = 0;
        while (i31 < jArr7.length) {
            iArr11 = iArr5;
            iArr12 = iArr6;
            j18 = jArr[i31];
            if (j18 != -1) {
                i41 = i31;
                boolean z110 = z13;
                long jK7 = j0.K(jArr7[i31], jVar.f32512c, jVar.f32513d);
                iArr11[i41] = j0.f(jArr6, j18, true);
                iArr12[i41] = j0.b(jArr6, j18 + jK7, z12);
                while (true) {
                    i42 = iArr11[i41];
                    i43 = iArr12[i41];
                    if (i42 >= i43) {
                        break;
                    }
                    break;
                    break;
                    iArr11[i41] = i42 + 1;
                }
                int i63 = (i43 - i42) + i32;
                if (i33 != i42) {
                    z16 = true;
                } else {
                    z16 = false;
                }
                z13 = z110 | z16;
                i33 = i43;
                i32 = i63;
            } else {
                i41 = i31;
            }
            i31 = i41 + 1;
            iArr5 = iArr11;
            iArr6 = iArr12;
            i28 = i28;
        }
        i34 = i28;
        iArr7 = iArr5;
        iArr8 = iArr6;
        boolean z111 = z13;
        if (i32 != i27) {
            z14 = true;
        } else {
            z14 = false;
        }
        z15 = z111 | z14;
        if (z15) {
            jArr8 = new long[i32];
        } else {
            jArr8 = jArr4;
        }
        if (z15) {
            iArr9 = new int[i32];
        } else {
            iArr9 = iArr3;
        }
        if (z15) {
            i35 = 0;
        } else {
            i35 = i34;
        }
        if (z15) {
            iArr10 = new int[i32];
        } else {
            iArr10 = iArr4;
        }
        jArr9 = new long[i32];
        i36 = i35;
        j16 = 0;
        i37 = 0;
        i38 = 0;
        while (i37 < jArr7.length) {
            j17 = jArr[i37];
            i39 = iArr7[i37];
            long[] jArr19 = jArr7;
            i40 = iArr8[i37];
            int i64 = i36;
            if (z15) {
                int i65 = i40 - i39;
                System.arraycopy(jArr4, i39, jArr8, i38, i65);
                System.arraycopy(iArr3, i39, iArr9, i38, i65);
                System.arraycopy(iArr4, i39, iArr10, i38, i65);
            }
            i36 = i64;
            while (i39 < i40) {
                long[] jArr110 = jArr4;
                int[] iArr18 = iArr3;
                long jK8 = j0.K(j16, 1000000L, jVar.f32513d);
                long j215 = jArr6[i39] - j17;
                long[] jArr111 = jArr6;
                int[] iArr19 = iArr4;
                long j216 = j10;
                jArr9[i38] = jK8 + j0.K(Math.max(j216, j215), 1000000L, jVar.f32512c);
                if (!z15) {
                }
                i38++;
                i39++;
                j10 = j216;
                jArr4 = jArr110;
                iArr3 = iArr18;
                iArr4 = iArr19;
                jArr6 = jArr111;
            }
            j16 += jArr19[i37];
            i37++;
            jArr4 = jArr4;
            iArr3 = iArr3;
            iArr4 = iArr4;
            jArr6 = jArr6;
            jArr7 = jArr19;
        }
        return new m(jVar, jArr8, iArr9, i36, jArr9, iArr10, j0.K(j16, 1000000L, jVar.f32513d));
    }

    /* JADX WARN: Code duplicated, block: B:132:0x0271  */
    /* JADX WARN: Code duplicated, block: B:322:0x0585  */
    /* JADX WARN: Code duplicated, block: B:324:0x0590  */
    /* JADX WARN: Code duplicated, block: B:325:0x0592  */
    /* JADX WARN: Code duplicated, block: B:328:0x05a1  */
    /* JADX WARN: Code duplicated, block: B:330:0x05bc  */
    /* JADX WARN: Code duplicated, block: B:332:0x05c1  */
    /* JADX WARN: Code duplicated, block: B:338:0x05e2  */
    /* JADX WARN: Code duplicated, block: B:340:0x0607  */
    /* JADX WARN: Code duplicated, block: B:343:0x062d A[PHI: r26 r42 r44 r51
      0x062d: PHI (r26v13 com.google.android.exoplayer2.Format) = (r26v8 com.google.android.exoplayer2.Format), (r26v14 com.google.android.exoplayer2.Format) binds: [B:381:0x075f, B:342:0x0629] A[DONT_GENERATE, DONT_INLINE]
      0x062d: PHI (r42v10 java.lang.String) = (r42v6 java.lang.String), (r42v11 java.lang.String) binds: [B:381:0x075f, B:342:0x0629] A[DONT_GENERATE, DONT_INLINE]
      0x062d: PHI (r44v8 java.util.List<byte[]>) = (r44v7 java.util.List<byte[]>), (r44v9 java.util.List<byte[]>) binds: [B:381:0x075f, B:342:0x0629] A[DONT_GENERATE, DONT_INLINE]
      0x062d: PHI (r51v10 int) = (r51v8 int), (r51v11 int) binds: [B:381:0x075f, B:342:0x0629] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:344:0x0631  */
    /* JADX WARN: Code duplicated, block: B:346:0x063a  */
    /* JADX WARN: Code duplicated, block: B:348:0x0663  */
    /* JADX WARN: Code duplicated, block: B:360:0x0690  */
    /* JADX WARN: Code duplicated, block: B:363:0x06ad  */
    /* JADX WARN: Code duplicated, block: B:365:0x06b4  */
    /* JADX WARN: Code duplicated, block: B:367:0x06cb  */
    /* JADX WARN: Code duplicated, block: B:368:0x06cf  */
    /* JADX WARN: Code duplicated, block: B:370:0x06ed  */
    /* JADX WARN: Code duplicated, block: B:372:0x06f2  */
    /* JADX WARN: Code duplicated, block: B:373:0x070d  */
    /* JADX WARN: Code duplicated, block: B:375:0x0712  */
    /* JADX WARN: Code duplicated, block: B:377:0x072c  */
    /* JADX WARN: Code duplicated, block: B:379:0x0731  */
    /* JADX WARN: Code duplicated, block: B:380:0x075b  */
    /* JADX WARN: Code duplicated, block: B:382:0x0761  */
    /* JADX WARN: Code duplicated, block: B:385:0x07ac  */
    /* JADX WARN: Code duplicated, block: B:387:0x07bd  */
    /* JADX WARN: Code duplicated, block: B:389:0x07c1  */
    /* JADX WARN: Code duplicated, block: B:392:0x07c7  */
    /* JADX WARN: Code duplicated, block: B:394:0x07d0  */
    /* JADX WARN: Code duplicated, block: B:395:0x07d2  */
    /* JADX WARN: Code duplicated, block: B:399:0x07e0 A[LOOP:4: B:390:0x07c3->B:399:0x07e0, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:402:0x07ea  */
    /* JADX WARN: Code duplicated, block: B:404:0x07f8  */
    /* JADX WARN: Code duplicated, block: B:406:0x0800  */
    /* JADX WARN: Code duplicated, block: B:407:0x0812  */
    /* JADX WARN: Code duplicated, block: B:409:0x081d  */
    /* JADX WARN: Code duplicated, block: B:411:0x0822  */
    /* JADX WARN: Code duplicated, block: B:420:0x0884  */
    /* JADX WARN: Code duplicated, block: B:422:0x088e  */
    /* JADX WARN: Code duplicated, block: B:424:0x0898  */
    /* JADX WARN: Code duplicated, block: B:425:0x089c  */
    /* JADX WARN: Code duplicated, block: B:427:0x08af  */
    /* JADX WARN: Code duplicated, block: B:429:0x08b6  */
    /* JADX WARN: Code duplicated, block: B:432:0x08c4  */
    /* JADX WARN: Code duplicated, block: B:433:0x08c7  */
    /* JADX WARN: Code duplicated, block: B:435:0x08cc  */
    /* JADX WARN: Code duplicated, block: B:436:0x08ce  */
    /* JADX WARN: Code duplicated, block: B:440:0x08e5  */
    /* JADX WARN: Code duplicated, block: B:442:0x08f4  */
    /* JADX WARN: Code duplicated, block: B:446:0x0901  */
    /* JADX WARN: Code duplicated, block: B:447:0x0903  */
    /* JADX WARN: Code duplicated, block: B:450:0x0912 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:451:0x0914  */
    /* JADX WARN: Code duplicated, block: B:453:0x0917  */
    /* JADX WARN: Code duplicated, block: B:456:0x092b  */
    /* JADX WARN: Code duplicated, block: B:459:0x0941  */
    /* JADX WARN: Code duplicated, block: B:461:0x0946 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:462:0x0948  */
    /* JADX WARN: Code duplicated, block: B:464:0x094b  */
    /* JADX WARN: Code duplicated, block: B:466:0x0962  */
    /* JADX WARN: Code duplicated, block: B:468:0x0967  */
    /* JADX WARN: Code duplicated, block: B:470:0x096c  */
    /* JADX WARN: Code duplicated, block: B:577:0x0aff  */
    /* JADX WARN: Code duplicated, block: B:581:0x0b1a  */
    /* JADX WARN: Code duplicated, block: B:582:0x0b1d  */
    /* JADX WARN: Code duplicated, block: B:586:0x0b7f  */
    /* JADX WARN: Code duplicated, block: B:588:0x0b8a  */
    /* JADX WARN: Code duplicated, block: B:590:0x0b93  */
    /* JADX WARN: Code duplicated, block: B:591:0x0b95  */
    /* JADX WARN: Code duplicated, block: B:593:0x0baf  */
    /* JADX WARN: Code duplicated, block: B:595:0x0bb2  */
    /* JADX WARN: Code duplicated, block: B:596:0x0bb7  */
    /* JADX WARN: Code duplicated, block: B:599:0x0bbf  */
    /* JADX WARN: Code duplicated, block: B:600:0x0bc4  */
    /* JADX WARN: Code duplicated, block: B:603:0x0bd1 A[LOOP:7: B:592:0x0bad->B:603:0x0bd1, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:608:0x0be6  */
    /* JADX WARN: Code duplicated, block: B:609:0x0bf3  */
    /* JADX WARN: Code duplicated, block: B:612:0x0bfb  */
    /* JADX WARN: Code duplicated, block: B:613:0x0bff  */
    /* JADX WARN: Code duplicated, block: B:623:0x0bd8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:638:0x07e6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:639:0x07bf A[EDGE_INSN: B:639:0x07bf->B:388:0x07bf BREAK  A[LOOP:4: B:390:0x07c3->B:399:0x07e0], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:640:0x0b14 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:72:0x0133  */
    /* JADX WARN: Code duplicated, block: B:75:0x0138  */
    /* JADX WARN: Code duplicated, block: B:76:0x013b  */
    /* JADX WARN: Code duplicated, block: B:79:0x014e  */
    /* JADX WARN: Code duplicated, block: B:80:0x0151  */
    /* JADX WARN: Code duplicated, block: B:84:0x0162  */
    /* JADX WARN: Code duplicated, block: B:87:0x0196  */
    /* JADX WARN: Code duplicated, block: B:88:0x0199  */
    /* JADX WARN: Code duplicated, block: B:91:0x01a4  */
    /* JADX WARN: Code duplicated, block: B:92:0x01a6  */
    /* JADX WARN: Code duplicated, block: B:95:0x0206  */
    /* JADX WARN: Code duplicated, block: B:97:0x0210  */
    /* JADX WARN: Code duplicated, block: B:99:0x0214  */
    public static ArrayList e(s5.a.C0336a c0336a, q qVar, long j, DrmInitData drmInitData, boolean z10, boolean z11, p9.d dVar) throws c1 {
        int i10;
        long jR;
        int i11;
        int i12;
        long j10;
        x xVar;
        int i13;
        long jR2;
        int iB;
        int i14;
        int i15;
        Pair pairCreate;
        x xVar2;
        String str;
        int iD;
        k[] kVarArr;
        long j11;
        int i16;
        Format format;
        int i17;
        int i18;
        ArrayList arrayList;
        ArrayList arrayList2;
        int i19;
        int i20;
        s5.a.C0336a c0336a2;
        Pair pair;
        int i21;
        k[] kVarArr2;
        long[] jArr;
        long[] jArr2;
        j jVar;
        s5.a.C0336a c0336aC;
        s5.a.b bVarD;
        x xVar3;
        int iB2;
        int iT;
        long[] jArr3;
        long[] jArr4;
        int i22;
        Pair pairCreate2;
        long jR3;
        long jD;
        int i23;
        int iD2;
        boolean z12;
        int i24;
        String str2;
        int iD3;
        int i25;
        int i26;
        int i27;
        int iV;
        int iV2;
        int i28;
        int i29;
        int i30;
        DrmInitData drmInitDataA;
        String str3;
        int i31;
        String str4;
        float fT;
        String str5;
        byte[] bArrCopyOfRange;
        int i32;
        ColorInfo colorInfo;
        List<byte[]> listK;
        boolean z13;
        ColorInfo colorInfo2;
        int i33;
        int i34;
        int iD4;
        boolean z14;
        int iD5;
        z zVarC;
        byte[] bArr;
        int i35;
        String str6;
        boolean z15;
        int i36;
        String str7;
        String str8;
        boolean z16;
        e7.a aVarA;
        Pair<Integer, k> pairC;
        int iV3;
        int iRound;
        int iT2;
        int i37;
        int i38;
        DrmInitData drmInitDataA2;
        String str9;
        String str10;
        int i39;
        String str11;
        int iIntValue;
        String str12;
        List<byte[]> listK2;
        int i40;
        int iIntValue2;
        List<byte[]> list;
        int iD6;
        int i41;
        boolean z17;
        int iD7;
        int i42;
        int i43;
        int iD8;
        boolean z18;
        String str13;
        byte[] bArr2;
        int[] iArr;
        int[] iArr2;
        List<byte[]> list2;
        List<byte[]> listK3;
        Format format2;
        int i44;
        int iQ;
        int i45;
        String str14;
        int iQ2;
        int i46;
        long j12;
        l0 l0VarK;
        ArrayList arrayList3;
        s5.a.C0336a c0336a3 = c0336a;
        ArrayList arrayList4 = c0336a3.f32413d;
        ArrayList arrayList5 = new ArrayList();
        int i47 = 0;
        while (i47 < arrayList4.size()) {
            s5.a.C0336a c0336a4 = (s5.a.C0336a) arrayList4.get(i47);
            if (c0336a4.f32410a != 1953653099) {
                arrayList = arrayList4;
                arrayList3 = arrayList5;
                i20 = i47;
            } else {
                s5.a.b bVarD2 = c0336a3.d(1836476516);
                bVarD2.getClass();
                s5.a.C0336a c0336aC2 = c0336a4.c(1835297121);
                c0336aC2.getClass();
                s5.a.b bVarD3 = c0336aC2.d(1751411826);
                bVarD3.getClass();
                x xVar4 = bVarD3.f32414b;
                xVar4.A(16);
                int iD9 = xVar4.d();
                if (iD9 == 1936684398) {
                    i10 = 1;
                } else if (iD9 == 1986618469) {
                    i10 = 2;
                } else if (iD9 == 1952807028 || iD9 == 1935832172 || iD9 == 1937072756 || iD9 == 1668047728) {
                    i10 = 3;
                } else {
                    i10 = iD9 == 1835365473 ? 5 : -1;
                }
                char c10 = 3;
                if (i10 == -1) {
                    arrayList = arrayList4;
                    arrayList2 = arrayList5;
                    i20 = i47;
                    jVar = null;
                } else {
                    s5.a.b bVarD4 = c0336a4.d(1953196132);
                    bVarD4.getClass();
                    x xVar5 = bVarD4.f32414b;
                    xVar5.A(8);
                    int iB3 = s5.a.b(xVar5.d());
                    xVar5.B(iB3 == 0 ? 8 : 16);
                    int iD10 = xVar5.d();
                    xVar5.B(4);
                    int i48 = xVar5.f21582b;
                    int i49 = iB3 == 0 ? 4 : 8;
                    int i50 = 0;
                    while (true) {
                        if (i50 >= i49) {
                            xVar5.B(i49);
                        } else {
                            if (xVar5.f21581a[i48 + i50] != -1) {
                                jR = iB3 == 0 ? xVar5.r() : xVar5.u();
                                if (jR != 0) {
                                    break;
                                }
                                break;
                            }
                            i50++;
                        }
                        jR = -9223372036854775807L;
                        break;
                    }
                    xVar5.B(16);
                    int iD11 = xVar5.d();
                    int iD12 = xVar5.d();
                    xVar5.B(4);
                    int iD13 = xVar5.d();
                    int iD14 = xVar5.d();
                    if (iD11 == 0 && iD12 == 65536) {
                        i11 = -65536;
                        if (iD13 == -65536 && iD14 == 0) {
                            i12 = 90;
                        }
                        if (j == -9223372036854775807L) {
                            j10 = jR;
                        } else {
                            j10 = j;
                        }
                        xVar = bVarD2.f32414b;
                        xVar.A(8);
                        if (s5.a.b(xVar.d()) == 0) {
                            i13 = 8;
                        } else {
                            i13 = 16;
                        }
                        xVar.B(i13);
                        jR2 = xVar.r();
                        long jK = j10 != -9223372036854775807L ? j0.K(j10, 1000000L, jR2) : -9223372036854775807L;
                        s5.a.C0336a c0336aC3 = c0336aC2.c(1835626086);
                        c0336aC3.getClass();
                        s5.a.C0336a c0336aC4 = c0336aC3.c(1937007212);
                        c0336aC4.getClass();
                        s5.a.b bVarD5 = c0336aC2.d(1835296868);
                        bVarD5.getClass();
                        x xVar6 = bVarD5.f32414b;
                        xVar6.A(8);
                        iB = s5.a.b(xVar6.d());
                        if (iB == 0) {
                            i14 = 8;
                        } else {
                            i14 = 16;
                        }
                        xVar6.B(i14);
                        long jR4 = xVar6.r();
                        if (iB == 0) {
                            i15 = 4;
                        } else {
                            i15 = 8;
                        }
                        xVar6.B(i15);
                        int iV4 = xVar6.v();
                        pairCreate = Pair.create(Long.valueOf(jR4), "" + ((char) (((iV4 >> 10) & 31) + 96)) + ((char) (((iV4 >> 5) & 31) + 96)) + ((char) ((iV4 & 31) + 96)));
                        s5.a.b bVarD6 = c0336aC4.d(1937011556);
                        bVarD6.getClass();
                        xVar2 = bVarD6.f32414b;
                        str = (String) pairCreate.second;
                        xVar2.A(12);
                        iD = xVar2.d();
                        kVarArr = new k[iD];
                        j11 = jK;
                        i16 = 0;
                        format = null;
                        i17 = 0;
                        i18 = 0;
                        while (i16 < iD) {
                            i23 = xVar2.f21582b;
                            iD2 = xVar2.d();
                            ArrayList arrayList6 = arrayList4;
                            if (iD2 > 0) {
                                z12 = true;
                            } else {
                                z12 = false;
                            }
                            i24 = iD10;
                            str2 = "childAtomSize must be positive";
                            l5.k.a("childAtomSize must be positive", z12);
                            iD3 = xVar2.d();
                            int i51 = i47;
                            if (iD3 != 1635148593 || iD3 == 1635148595 || iD3 == 1701733238 || iD3 == 1831958048 || iD3 == 1836070006 || iD3 == 1752589105 || iD3 == 1751479857 || iD3 == 1932670515 || iD3 == 1211250227 || iD3 == 1987063864 || iD3 == 1987063865 || iD3 == 1635135537 || iD3 == 1685479798 || iD3 == 1685479729 || iD3 == 1685481573 || iD3 == 1685481521) {
                                i25 = i12;
                                arrayList5 = arrayList5;
                                c0336a4 = c0336a4;
                                pairCreate = pairCreate;
                                i26 = i10;
                                iD = iD;
                                kVarArr = kVarArr;
                                i27 = i16;
                                xVar2.A(i23 + 16);
                                xVar2.B(16);
                                iV = xVar2.v();
                                iV2 = xVar2.v();
                                xVar2.B(50);
                                i28 = xVar2.f21582b;
                                if (iD3 == 1701733238) {
                                    i29 = i23;
                                    i30 = iD2;
                                    pairC = c(xVar2, i29, i30);
                                    if (pairC != null) {
                                        iD3 = ((Integer) pairC.first).intValue();
                                        if (drmInitData == null) {
                                            drmInitDataA = null;
                                        } else {
                                            drmInitDataA = drmInitData.a(((k) pairC.second).f32521b);
                                        }
                                        kVarArr[i27] = (k) pairC.second;
                                    } else {
                                        drmInitDataA = drmInitData;
                                    }
                                    xVar2.A(i28);
                                } else {
                                    i29 = i23;
                                    i30 = iD2;
                                    drmInitDataA = drmInitData;
                                }
                                if (iD3 == 1831958048) {
                                    str3 = "video/mpeg";
                                } else if (iD3 == 1211250227) {
                                    str3 = "video/3gpp";
                                } else {
                                    str3 = null;
                                }
                                i31 = i29;
                                str = str;
                                str4 = str3;
                                fT = 1.0f;
                                str5 = null;
                                bArrCopyOfRange = null;
                                i32 = -1;
                                colorInfo = null;
                                listK = null;
                                z13 = false;
                                while (true) {
                                    if (i28 - i31 >= i30) {
                                        colorInfo2 = colorInfo;
                                        break;
                                    }
                                    xVar2.A(i28);
                                    i34 = xVar2.f21582b;
                                    int i52 = i28;
                                    iD4 = xVar2.d();
                                    colorInfo2 = colorInfo;
                                    if (iD4 != 0 && xVar2.f21582b - i31 == i30) {
                                        break;
                                    }
                                    if (iD4 > 0) {
                                        z14 = true;
                                    } else {
                                        z14 = false;
                                    }
                                    l5.k.a(str2, z14);
                                    iD5 = xVar2.d();
                                    String str15 = str2;
                                    if (iD5 == 1635148611) {
                                        if (str4 == null) {
                                            z16 = true;
                                        } else {
                                            z16 = false;
                                        }
                                        l5.k.a(null, z16);
                                        xVar2.A(i34 + 8);
                                        aVarA = e7.a.a(xVar2);
                                        listK = aVarA.f22352a;
                                        i36 = aVarA.f22353b;
                                        if (!z13) {
                                            fT = aVarA.f22356e;
                                        }
                                        str7 = aVarA.f22357f;
                                        str8 = MimeTypes.VIDEO_H264;
                                    } else {
                                        if (iD5 == 1752589123) {
                                            if (str4 == null) {
                                                z15 = true;
                                            } else {
                                                z15 = false;
                                            }
                                            l5.k.a(null, z15);
                                            xVar2.A(i34 + 8);
                                            e7.c cVarA = e7.c.a(xVar2);
                                            listK = cVarA.f22371a;
                                            i36 = cVarA.f22372b;
                                            str7 = cVarA.f22373c;
                                            str8 = MimeTypes.VIDEO_H265;
                                        } else {
                                            if (iD5 != 1685480259 || iD5 == 1685485123) {
                                                iD3 = iD3;
                                                iD4 = iD4;
                                                i30 = i30;
                                                zVarC = z.c(xVar2);
                                                if (zVarC != null) {
                                                    str5 = (String) zVarC.f10801a;
                                                    str4 = "video/dolby-vision";
                                                }
                                            } else {
                                                if (iD5 == 1987076931) {
                                                    l5.k.a(null, str4 == null);
                                                    str6 = iD3 == 1987063864 ? "video/x-vnd.on2.vp8" : "video/x-vnd.on2.vp9";
                                                    iD3 = iD3;
                                                } else {
                                                    if (iD5 == 1635135811) {
                                                        l5.k.a(null, str4 == null);
                                                        str4 = MimeTypes.VIDEO_AV1;
                                                    } else if (iD5 == 1681012275) {
                                                        l5.k.a(null, str4 == null);
                                                        str4 = "video/3gpp";
                                                    } else {
                                                        iD3 = iD3;
                                                        if (iD5 == 1702061171) {
                                                            l5.k.a(null, str4 == null);
                                                            Pair pairA = a(i34, xVar2);
                                                            str6 = (String) pairA.first;
                                                            byte[] bArr3 = (byte[]) pairA.second;
                                                            if (bArr3 != null) {
                                                                listK = r.K(bArr3);
                                                            }
                                                        } else if (iD5 == 1885434736) {
                                                            xVar2.A(i34 + 8);
                                                            fT = xVar2.t() / xVar2.t();
                                                            iD4 = iD4;
                                                            i30 = i30;
                                                            colorInfo = colorInfo2;
                                                            z13 = true;
                                                        } else {
                                                            if (iD5 == 1937126244) {
                                                                int i53 = i34 + 8;
                                                                while (true) {
                                                                    if (i53 - i34 >= iD4) {
                                                                        bArrCopyOfRange = null;
                                                                        break;
                                                                    }
                                                                    xVar2.A(i53);
                                                                    int iD15 = xVar2.d();
                                                                    if (xVar2.d() == 1886547818) {
                                                                        bArrCopyOfRange = Arrays.copyOfRange(xVar2.f21581a, i53, iD15 + i53);
                                                                        break;
                                                                    }
                                                                    i53 += iD15;
                                                                }
                                                            } else if (iD5 == 1936995172) {
                                                                int iQ3 = xVar2.q();
                                                                xVar2.B(3);
                                                                if (iQ3 == 0) {
                                                                    int iQ4 = xVar2.q();
                                                                    if (iQ4 == 0) {
                                                                        i32 = 0;
                                                                    } else if (iQ4 == 1) {
                                                                        i32 = 1;
                                                                    } else if (iQ4 == 2) {
                                                                        i32 = 2;
                                                                    } else if (iQ4 == 3) {
                                                                        i32 = 3;
                                                                    }
                                                                }
                                                            } else {
                                                                if (iD5 == 1668246642) {
                                                                    int iD16 = xVar2.d();
                                                                    boolean z19 = iD16 == 1852009592;
                                                                    if (z19 || iD16 == 1852009571) {
                                                                        int iV5 = xVar2.v();
                                                                        int iV6 = xVar2.v();
                                                                        xVar2.B(2);
                                                                        boolean z20 = z19 && (xVar2.q() & 128) != 0;
                                                                        int iA = ColorInfo.a(iV5);
                                                                        int i54 = z20 ? 1 : 2;
                                                                        iD4 = iD4;
                                                                        if (iV6 != 1) {
                                                                            if (iV6 != 16) {
                                                                                i30 = i30;
                                                                                if (iV6 == 18) {
                                                                                    bArr = null;
                                                                                    i35 = 7;
                                                                                } else if (iV6 != 6 && iV6 != 7) {
                                                                                    bArr = null;
                                                                                    i35 = -1;
                                                                                }
                                                                            } else {
                                                                                i30 = i30;
                                                                                bArr = null;
                                                                                i35 = 6;
                                                                            }
                                                                            colorInfo = new ColorInfo(iA, i54, bArr, i35);
                                                                        } else {
                                                                            i30 = i30;
                                                                        }
                                                                        bArr = null;
                                                                        i35 = 3;
                                                                        colorInfo = new ColorInfo(iA, i54, bArr, i35);
                                                                    } else {
                                                                        p.f("AtomParsers", "Unsupported color type: " + s5.a.a(iD16));
                                                                    }
                                                                }
                                                                iD4 = iD4;
                                                                i30 = i30;
                                                            }
                                                            colorInfo = colorInfo2;
                                                        }
                                                    }
                                                    colorInfo = colorInfo2;
                                                }
                                                str4 = str6;
                                                colorInfo = colorInfo2;
                                            }
                                            colorInfo = colorInfo2;
                                        }
                                        i28 = i52 + iD4;
                                        iD3 = iD3;
                                        str2 = str15;
                                        i30 = i30;
                                    }
                                    iD3 = iD3;
                                    iD4 = iD4;
                                    i18 = i36;
                                    i30 = i30;
                                    str4 = str8;
                                    colorInfo = colorInfo2;
                                    str5 = str7;
                                    i28 = i52 + iD4;
                                    iD3 = iD3;
                                    str2 = str15;
                                    i30 = i30;
                                }
                                i33 = i30;
                                if (str4 == null) {
                                    i12 = i25;
                                } else {
                                    Format.b bVar = new Format.b();
                                    bVar.f9439a = Integer.toString(i24);
                                    bVar.f9448k = str4;
                                    bVar.f9446h = str5;
                                    bVar.f9453p = iV;
                                    bVar.f9454q = iV2;
                                    bVar.f9457t = fT;
                                    i12 = i25;
                                    bVar.f9456s = i12;
                                    bVar.u = bArrCopyOfRange;
                                    bVar.f9458v = i32;
                                    bVar.f9450m = listK;
                                    bVar.f9451n = drmInitDataA;
                                    bVar.f9459w = colorInfo2;
                                    format = new Format(bVar);
                                }
                            } else {
                                i26 = i10;
                                if (iD3 == 1836069985 || iD3 == 1701733217 || iD3 == 1633889587 || iD3 == 1700998451 || iD3 == 1633889588 || iD3 == 1685353315 || iD3 == 1685353317 || iD3 == 1685353320 || iD3 == 1685353324 || iD3 == 1685353336 || iD3 == 1935764850 || iD3 == 1935767394 || iD3 == 1819304813 || iD3 == 1936684916 || iD3 == 1953984371 || iD3 == 778924082 || iD3 == 778924083 || iD3 == 1835557169 || iD3 == 1835560241 || iD3 == 1634492771 || iD3 == 1634492791 || iD3 == 1970037111 || iD3 == 1332770163 || iD3 == 1716281667) {
                                    iD = iD;
                                    kVarArr = kVarArr;
                                    xVar2.A(i23 + 16);
                                    if (z11) {
                                        iV3 = xVar2.v();
                                        xVar2.B(6);
                                    } else {
                                        xVar2.B(8);
                                        iV3 = 0;
                                    }
                                    if (iV3 == 0 || iV3 == 1) {
                                        int iV7 = xVar2.v();
                                        xVar2.B(6);
                                        byte[] bArr4 = xVar2.f21581a;
                                        int i55 = xVar2.f21582b;
                                        int i56 = i55 + 1;
                                        xVar2.f21582b = i56;
                                        int i57 = (bArr4[i55] & 255) << 8;
                                        xVar2.f21582b = i55 + 2;
                                        iRound = i57 | (bArr4[i56] & 255);
                                        xVar2.f21582b = i55 + 4;
                                        if (iV3 == 1) {
                                            xVar2.B(16);
                                        }
                                        iT2 = iV7;
                                    } else {
                                        if (iV3 == 2) {
                                            xVar2.B(16);
                                            iRound = (int) Math.round(Double.longBitsToDouble(xVar2.k()));
                                            iT2 = xVar2.t();
                                            xVar2.B(20);
                                        } else {
                                            c0336a4 = c0336a4;
                                            i38 = i12;
                                            arrayList5 = arrayList5;
                                            pairCreate = pairCreate;
                                            i27 = i16;
                                            i31 = i23;
                                            i37 = iD2;
                                        }
                                        str = str;
                                        i12 = i38;
                                        i33 = i37;
                                    }
                                    int i58 = xVar2.f21582b;
                                    if (iD3 == 1701733217) {
                                        Pair<Integer, k> pairC2 = c(xVar2, i23, iD2);
                                        if (pairC2 != null) {
                                            iD3 = ((Integer) pairC2.first).intValue();
                                            drmInitDataA2 = drmInitData == null ? null : drmInitData.a(((k) pairC2.second).f32521b);
                                            kVarArr[i16] = (k) pairC2.second;
                                        } else {
                                            drmInitDataA2 = drmInitData;
                                        }
                                        xVar2.A(i58);
                                    } else {
                                        drmInitDataA2 = drmInitData;
                                    }
                                    int i59 = iT2;
                                    String str16 = "audio/ac3";
                                    int i60 = iRound;
                                    if (iD3 == 1633889587) {
                                        str10 = "audio/ac3";
                                    } else if (iD3 == 1700998451) {
                                        str10 = "audio/eac3";
                                    } else if (iD3 == 1633889588) {
                                        str10 = "audio/ac4";
                                    } else {
                                        if (iD3 == 1685353315) {
                                            str9 = "audio/vnd.dts";
                                        } else if (iD3 == 1685353320 || iD3 == 1685353324) {
                                            str9 = "audio/vnd.dts.hd";
                                        } else if (iD3 == 1685353317) {
                                            str9 = "audio/vnd.dts.hd;profile=lbr";
                                        } else if (iD3 == 1685353336) {
                                            str9 = "audio/vnd.dts.uhd";
                                        } else if (iD3 == 1935764850) {
                                            str9 = "audio/3gpp";
                                        } else if (iD3 == 1935767394) {
                                            str9 = "audio/amr-wb";
                                        } else {
                                            str10 = "audio/raw";
                                            if (iD3 == 1819304813 || iD3 == 1936684916) {
                                                i39 = 2;
                                            } else if (iD3 == 1953984371) {
                                                i39 = 268435456;
                                            } else if (iD3 == 778924082 || iD3 == 778924083) {
                                                str9 = "audio/mpeg";
                                            } else if (iD3 == 1835557169) {
                                                str9 = "audio/mha1";
                                            } else if (iD3 == 1835560241) {
                                                str9 = "audio/mhm1";
                                            } else if (iD3 == 1634492771) {
                                                str9 = "audio/alac";
                                            } else if (iD3 == 1634492791) {
                                                str9 = "audio/g711-alaw";
                                            } else if (iD3 == 1970037111) {
                                                str9 = "audio/g711-mlaw";
                                            } else if (iD3 == 1332770163) {
                                                str9 = "audio/opus";
                                            } else if (iD3 == 1716281667) {
                                                str9 = "audio/flac";
                                            } else {
                                                i39 = -1;
                                                str10 = null;
                                            }
                                            i38 = i12;
                                            arrayList5 = arrayList5;
                                            pairCreate = pairCreate;
                                            i27 = i16;
                                            str11 = str10;
                                            iIntValue = i59;
                                            str12 = null;
                                            listK2 = null;
                                            i40 = i58;
                                            iIntValue2 = i60;
                                            while (i40 - i23 < iD2) {
                                                xVar2.A(i40);
                                                iD6 = xVar2.d();
                                                i41 = i40;
                                                if (iD6 > 0) {
                                                    z17 = true;
                                                } else {
                                                    z17 = false;
                                                }
                                                l5.k.a("childAtomSize must be positive", z17);
                                                iD7 = xVar2.d();
                                                int i61 = i23;
                                                if (iD7 == 1835557187) {
                                                    int i62 = iD6 - 13;
                                                    byte[] bArr5 = new byte[i62];
                                                    xVar2.A(i41 + 13);
                                                    xVar2.c(0, bArr5, i62);
                                                    listK2 = r.K(bArr5);
                                                    str16 = str16;
                                                    iD2 = iD2;
                                                } else {
                                                    if (iD7 != 1702061171) {
                                                        if (z11 || iD7 != 2002876005) {
                                                            iArr = e5.b.f22157d;
                                                            iArr2 = e5.b.f22155b;
                                                            if (iD7 == 1684103987) {
                                                                xVar2.A(i41 + 8);
                                                                String string = Integer.toString(i24);
                                                                int i63 = iArr2[(xVar2.q() & 192) >> 6];
                                                                iQ2 = xVar2.q();
                                                                i46 = iArr[(iQ2 & 56) >> 3];
                                                                if ((iQ2 & 4) != 0) {
                                                                    i46++;
                                                                }
                                                                list2 = listK2;
                                                                iD2 = iD2;
                                                                Format.b bVar2 = new Format.b();
                                                                bVar2.f9439a = string;
                                                                bVar2.f9448k = str16;
                                                                bVar2.f9460x = i46;
                                                                bVar2.f9461y = i63;
                                                                bVar2.f9451n = drmInitDataA2;
                                                                bVar2.f9441c = str;
                                                                str16 = str16;
                                                                format = new Format(bVar2);
                                                            } else {
                                                                list2 = listK2;
                                                                iD2 = iD2;
                                                                if (iD7 == 1684366131) {
                                                                    xVar2.A(i41 + 8);
                                                                    String string2 = Integer.toString(i24);
                                                                    xVar2.B(2);
                                                                    int i64 = iArr2[(xVar2.q() & 192) >> 6];
                                                                    iQ = xVar2.q();
                                                                    i45 = iArr[(iQ & 14) >> 1];
                                                                    if ((iQ & 1) != 0) {
                                                                        i45++;
                                                                    }
                                                                    if (((xVar2.q() & 30) >> 1) > 0 && (xVar2.q() & 2) != 0) {
                                                                        i45 += 2;
                                                                    }
                                                                    if (xVar2.a() > 0 || (xVar2.q() & 1) == 0) {
                                                                        str14 = "audio/eac3";
                                                                    } else {
                                                                        str14 = "audio/eac3-joc";
                                                                    }
                                                                    str16 = str16;
                                                                    Format.b bVar3 = new Format.b();
                                                                    bVar3.f9439a = string2;
                                                                    bVar3.f9448k = str14;
                                                                    bVar3.f9460x = i45;
                                                                    bVar3.f9461y = i64;
                                                                    bVar3.f9451n = drmInitDataA2;
                                                                    bVar3.f9441c = str;
                                                                    format2 = new Format(bVar3);
                                                                } else {
                                                                    str16 = str16;
                                                                    if (iD7 == 1684103988) {
                                                                        xVar2.A(i41 + 8);
                                                                        String string3 = Integer.toString(i24);
                                                                        xVar2.B(1);
                                                                        if (((xVar2.q() & 32) >> 5) == 1) {
                                                                            i44 = 48000;
                                                                        } else {
                                                                            i44 = 44100;
                                                                        }
                                                                        Format.b bVar4 = new Format.b();
                                                                        bVar4.f9439a = string3;
                                                                        bVar4.f9448k = "audio/ac4";
                                                                        bVar4.f9460x = 2;
                                                                        bVar4.f9461y = i44;
                                                                        bVar4.f9451n = drmInitDataA2;
                                                                        bVar4.f9441c = str;
                                                                        format = new Format(bVar4);
                                                                    } else if (iD7 == 1684305011) {
                                                                        Format.b bVar5 = new Format.b();
                                                                        bVar5.f9439a = Integer.toString(i24);
                                                                        bVar5.f9448k = str11;
                                                                        bVar5.f9460x = iIntValue;
                                                                        bVar5.f9461y = iIntValue2;
                                                                        bVar5.f9451n = drmInitDataA2;
                                                                        bVar5.f9441c = str;
                                                                        format2 = new Format(bVar5);
                                                                    } else {
                                                                        if (iD7 == 1682927731) {
                                                                            int i65 = iD6 - 8;
                                                                            byte[] bArr6 = f32415a;
                                                                            byte[] bArrCopyOf = Arrays.copyOf(bArr6, bArr6.length + i65);
                                                                            xVar2.A(i41 + 8);
                                                                            xVar2.c(bArr6.length, bArrCopyOf, i65);
                                                                            listK3 = g0.a(bArrCopyOf);
                                                                        } else if (iD7 == 1684425825) {
                                                                            byte[] bArr7 = new byte[iD6 - 8];
                                                                            bArr7[0] = 102;
                                                                            bArr7[1] = 76;
                                                                            bArr7[2] = 97;
                                                                            bArr7[c10] = 67;
                                                                            xVar2.A(i41 + 12);
                                                                            xVar2.c(4, bArr7, iD6 - 12);
                                                                            listK3 = r.K(bArr7);
                                                                        } else if (iD7 == 1634492771) {
                                                                            int i66 = iD6 - 12;
                                                                            byte[] bArr8 = new byte[i66];
                                                                            xVar2.A(i41 + 12);
                                                                            xVar2.c(0, bArr8, i66);
                                                                            x xVar7 = new x(bArr8);
                                                                            xVar7.A(9);
                                                                            int iQ5 = xVar7.q();
                                                                            xVar7.A(20);
                                                                            Pair pairCreate3 = Pair.create(Integer.valueOf(xVar7.t()), Integer.valueOf(iQ5));
                                                                            iIntValue2 = ((Integer) pairCreate3.first).intValue();
                                                                            iIntValue = ((Integer) pairCreate3.second).intValue();
                                                                            listK2 = r.K(bArr8);
                                                                        } else {
                                                                            listK2 = list2;
                                                                        }
                                                                        listK2 = listK3;
                                                                    }
                                                                }
                                                                format = format2;
                                                            }
                                                            listK2 = list2;
                                                        } else {
                                                            i42 = 1702061171;
                                                        }
                                                        i40 = i41 + iD6;
                                                        str16 = str16;
                                                        i23 = i61;
                                                        iD2 = iD2;
                                                    } else {
                                                        i42 = 1702061171;
                                                    }
                                                    if (iD7 == i42) {
                                                        i43 = xVar2.f21582b;
                                                        while (true) {
                                                            if (i43 - i41 < iD6) {
                                                                i43 = -1;
                                                                break;
                                                            }
                                                            xVar2.A(i43);
                                                            iD8 = xVar2.d();
                                                            if (iD8 > 0) {
                                                                z18 = true;
                                                            } else {
                                                                z18 = false;
                                                            }
                                                            l5.k.a("childAtomSize must be positive", z18);
                                                            if (xVar2.d() == 1702061171) {
                                                                break;
                                                            }
                                                            i43 += iD8;
                                                        }
                                                    } else {
                                                        i43 = i41;
                                                    }
                                                    if (i43 != -1) {
                                                        Pair pairA2 = a(i43, xVar2);
                                                        str13 = (String) pairA2.first;
                                                        bArr2 = (byte[]) pairA2.second;
                                                        if (bArr2 != null) {
                                                            if ("audio/mp4a-latm".equals(str13)) {
                                                                e5.a.C0217a c0217aD = e5.a.d(new w(bArr2, bArr2.length), false);
                                                                iIntValue2 = c0217aD.f22131a;
                                                                iIntValue = c0217aD.f22132b;
                                                                str12 = c0217aD.f22133c;
                                                            }
                                                            listK2 = r.K(bArr2);
                                                            str11 = str13;
                                                        } else {
                                                            str11 = str13;
                                                        }
                                                        i40 = i41 + iD6;
                                                        str16 = str16;
                                                        i23 = i61;
                                                        iD2 = iD2;
                                                    }
                                                    listK2 = listK2;
                                                    i40 = i41 + iD6;
                                                    str16 = str16;
                                                    i23 = i61;
                                                    iD2 = iD2;
                                                }
                                                i40 = i41 + iD6;
                                                str16 = str16;
                                                i23 = i61;
                                                iD2 = iD2;
                                            }
                                            list = listK2;
                                            i31 = i23;
                                            i37 = iD2;
                                            if (format == null && str11 != null) {
                                                Format.b bVar6 = new Format.b();
                                                bVar6.f9439a = Integer.toString(i24);
                                                bVar6.f9448k = str11;
                                                bVar6.f9446h = str12;
                                                bVar6.f9460x = iIntValue;
                                                bVar6.f9461y = iIntValue2;
                                                bVar6.f9462z = i39;
                                                bVar6.f9450m = list;
                                                bVar6.f9451n = drmInitDataA2;
                                                bVar6.f9441c = str;
                                                format = new Format(bVar6);
                                            }
                                            str = str;
                                            i12 = i38;
                                            i33 = i37;
                                        }
                                        str10 = str9;
                                    }
                                    i39 = -1;
                                    i38 = i12;
                                    arrayList5 = arrayList5;
                                    pairCreate = pairCreate;
                                    i27 = i16;
                                    str11 = str10;
                                    iIntValue = i59;
                                    str12 = null;
                                    listK2 = null;
                                    i40 = i58;
                                    iIntValue2 = i60;
                                    while (i40 - i23 < iD2) {
                                        xVar2.A(i40);
                                        iD6 = xVar2.d();
                                        i41 = i40;
                                        if (iD6 > 0) {
                                            z17 = true;
                                        } else {
                                            z17 = false;
                                        }
                                        l5.k.a("childAtomSize must be positive", z17);
                                        iD7 = xVar2.d();
                                        int i67 = i23;
                                        if (iD7 == 1835557187) {
                                            int i68 = iD6 - 13;
                                            byte[] bArr9 = new byte[i68];
                                            xVar2.A(i41 + 13);
                                            xVar2.c(0, bArr9, i68);
                                            listK2 = r.K(bArr9);
                                            str16 = str16;
                                            iD2 = iD2;
                                        } else {
                                            if (iD7 != 1702061171) {
                                                if (z11) {
                                                }
                                                iArr = e5.b.f22157d;
                                                iArr2 = e5.b.f22155b;
                                                if (iD7 == 1684103987) {
                                                    xVar2.A(i41 + 8);
                                                    String string4 = Integer.toString(i24);
                                                    int i69 = iArr2[(xVar2.q() & 192) >> 6];
                                                    iQ2 = xVar2.q();
                                                    i46 = iArr[(iQ2 & 56) >> 3];
                                                    if ((iQ2 & 4) != 0) {
                                                        i46++;
                                                    }
                                                    list2 = listK2;
                                                    iD2 = iD2;
                                                    Format.b bVar7 = new Format.b();
                                                    bVar7.f9439a = string4;
                                                    bVar7.f9448k = str16;
                                                    bVar7.f9460x = i46;
                                                    bVar7.f9461y = i69;
                                                    bVar7.f9451n = drmInitDataA2;
                                                    bVar7.f9441c = str;
                                                    str16 = str16;
                                                    format = new Format(bVar7);
                                                } else {
                                                    list2 = listK2;
                                                    iD2 = iD2;
                                                    if (iD7 == 1684366131) {
                                                        xVar2.A(i41 + 8);
                                                        String string5 = Integer.toString(i24);
                                                        xVar2.B(2);
                                                        int i610 = iArr2[(xVar2.q() & 192) >> 6];
                                                        iQ = xVar2.q();
                                                        i45 = iArr[(iQ & 14) >> 1];
                                                        if ((iQ & 1) != 0) {
                                                            i45++;
                                                        }
                                                        if (((xVar2.q() & 30) >> 1) > 0) {
                                                            i45 += 2;
                                                        }
                                                        if (xVar2.a() > 0) {
                                                            str14 = "audio/eac3";
                                                        } else {
                                                            str14 = "audio/eac3";
                                                        }
                                                        str16 = str16;
                                                        Format.b bVar8 = new Format.b();
                                                        bVar8.f9439a = string5;
                                                        bVar8.f9448k = str14;
                                                        bVar8.f9460x = i45;
                                                        bVar8.f9461y = i610;
                                                        bVar8.f9451n = drmInitDataA2;
                                                        bVar8.f9441c = str;
                                                        format2 = new Format(bVar8);
                                                    } else {
                                                        str16 = str16;
                                                        if (iD7 == 1684103988) {
                                                            xVar2.A(i41 + 8);
                                                            String string6 = Integer.toString(i24);
                                                            xVar2.B(1);
                                                            if (((xVar2.q() & 32) >> 5) == 1) {
                                                                i44 = 48000;
                                                            } else {
                                                                i44 = 44100;
                                                            }
                                                            Format.b bVar9 = new Format.b();
                                                            bVar9.f9439a = string6;
                                                            bVar9.f9448k = "audio/ac4";
                                                            bVar9.f9460x = 2;
                                                            bVar9.f9461y = i44;
                                                            bVar9.f9451n = drmInitDataA2;
                                                            bVar9.f9441c = str;
                                                            format = new Format(bVar9);
                                                        } else if (iD7 == 1684305011) {
                                                            Format.b bVar10 = new Format.b();
                                                            bVar10.f9439a = Integer.toString(i24);
                                                            bVar10.f9448k = str11;
                                                            bVar10.f9460x = iIntValue;
                                                            bVar10.f9461y = iIntValue2;
                                                            bVar10.f9451n = drmInitDataA2;
                                                            bVar10.f9441c = str;
                                                            format2 = new Format(bVar10);
                                                        } else {
                                                            if (iD7 == 1682927731) {
                                                                int i611 = iD6 - 8;
                                                                byte[] bArr10 = f32415a;
                                                                byte[] bArrCopyOf2 = Arrays.copyOf(bArr10, bArr10.length + i611);
                                                                xVar2.A(i41 + 8);
                                                                xVar2.c(bArr10.length, bArrCopyOf2, i611);
                                                                listK3 = g0.a(bArrCopyOf2);
                                                            } else if (iD7 == 1684425825) {
                                                                byte[] bArr11 = new byte[iD6 - 8];
                                                                bArr11[0] = 102;
                                                                bArr11[1] = 76;
                                                                bArr11[2] = 97;
                                                                bArr11[c10] = 67;
                                                                xVar2.A(i41 + 12);
                                                                xVar2.c(4, bArr11, iD6 - 12);
                                                                listK3 = r.K(bArr11);
                                                            } else if (iD7 == 1634492771) {
                                                                int i612 = iD6 - 12;
                                                                byte[] bArr12 = new byte[i612];
                                                                xVar2.A(i41 + 12);
                                                                xVar2.c(0, bArr12, i612);
                                                                x xVar8 = new x(bArr12);
                                                                xVar8.A(9);
                                                                int iQ6 = xVar8.q();
                                                                xVar8.A(20);
                                                                Pair pairCreate4 = Pair.create(Integer.valueOf(xVar8.t()), Integer.valueOf(iQ6));
                                                                iIntValue2 = ((Integer) pairCreate4.first).intValue();
                                                                iIntValue = ((Integer) pairCreate4.second).intValue();
                                                                listK2 = r.K(bArr12);
                                                            } else {
                                                                listK2 = list2;
                                                            }
                                                            listK2 = listK3;
                                                        }
                                                        i40 = i41 + iD6;
                                                        str16 = str16;
                                                        i23 = i67;
                                                        iD2 = iD2;
                                                    }
                                                    format = format2;
                                                }
                                                listK2 = list2;
                                                i40 = i41 + iD6;
                                                str16 = str16;
                                                i23 = i67;
                                                iD2 = iD2;
                                            } else {
                                                i42 = 1702061171;
                                            }
                                            if (iD7 == i42) {
                                                i43 = xVar2.f21582b;
                                                while (true) {
                                                    if (i43 - i41 < iD6) {
                                                        i43 = -1;
                                                        break;
                                                    }
                                                    xVar2.A(i43);
                                                    iD8 = xVar2.d();
                                                    if (iD8 > 0) {
                                                        z18 = true;
                                                    } else {
                                                        z18 = false;
                                                    }
                                                    l5.k.a("childAtomSize must be positive", z18);
                                                    if (xVar2.d() == 1702061171) {
                                                        break;
                                                        break;
                                                    }
                                                    i43 += iD8;
                                                }
                                            } else {
                                                i43 = i41;
                                            }
                                            if (i43 != -1) {
                                                Pair pairA3 = a(i43, xVar2);
                                                str13 = (String) pairA3.first;
                                                bArr2 = (byte[]) pairA3.second;
                                                if (bArr2 != null) {
                                                    if ("audio/mp4a-latm".equals(str13)) {
                                                        e5.a.C0217a c0217aD2 = e5.a.d(new w(bArr2, bArr2.length), false);
                                                        iIntValue2 = c0217aD2.f22131a;
                                                        iIntValue = c0217aD2.f22132b;
                                                        str12 = c0217aD2.f22133c;
                                                    }
                                                    listK2 = r.K(bArr2);
                                                    str11 = str13;
                                                } else {
                                                    str11 = str13;
                                                }
                                                i40 = i41 + iD6;
                                                str16 = str16;
                                                i23 = i67;
                                                iD2 = iD2;
                                            }
                                            listK2 = listK2;
                                            i40 = i41 + iD6;
                                            str16 = str16;
                                            i23 = i67;
                                            iD2 = iD2;
                                        }
                                        i40 = i41 + iD6;
                                        str16 = str16;
                                        i23 = i67;
                                        iD2 = iD2;
                                    }
                                    list = listK2;
                                    i31 = i23;
                                    i37 = iD2;
                                    if (format == null) {
                                        Format.b bVar11 = new Format.b();
                                        bVar11.f9439a = Integer.toString(i24);
                                        bVar11.f9448k = str11;
                                        bVar11.f9446h = str12;
                                        bVar11.f9460x = iIntValue;
                                        bVar11.f9461y = iIntValue2;
                                        bVar11.f9462z = i39;
                                        bVar11.f9450m = list;
                                        bVar11.f9451n = drmInitDataA2;
                                        bVar11.f9441c = str;
                                        format = new Format(bVar11);
                                    }
                                    str = str;
                                    i12 = i38;
                                    i33 = i37;
                                } else {
                                    if (iD3 == 1414810956 || iD3 == 1954034535 || iD3 == 2004251764 || iD3 == 1937010800 || iD3 == 1664495672) {
                                        xVar2.A(i23 + 16);
                                        String str17 = "application/ttml+xml";
                                        if (iD3 == 1414810956) {
                                            j12 = Long.MAX_VALUE;
                                            l0VarK = null;
                                        } else if (iD3 == 1954034535) {
                                            int i70 = iD2 - 16;
                                            byte[] bArr13 = new byte[i70];
                                            xVar2.c(0, bArr13, i70);
                                            l0VarK = r.K(bArr13);
                                            str17 = "application/x-quicktime-tx3g";
                                            j12 = Long.MAX_VALUE;
                                        } else if (iD3 == 2004251764) {
                                            str17 = "application/x-mp4-vtt";
                                            j12 = Long.MAX_VALUE;
                                            l0VarK = null;
                                        } else if (iD3 == 1937010800) {
                                            l0VarK = null;
                                            j12 = 0;
                                        } else {
                                            if (iD3 != 1664495672) {
                                                throw new IllegalStateException();
                                            }
                                            str17 = "application/x-mp4-cea-608";
                                            j12 = Long.MAX_VALUE;
                                            l0VarK = null;
                                            i17 = 1;
                                        }
                                        Format.b bVar12 = new Format.b();
                                        bVar12.f9439a = Integer.toString(i24);
                                        bVar12.f9448k = str17;
                                        bVar12.f9441c = str;
                                        bVar12.f9452o = j12;
                                        bVar12.f9450m = l0VarK;
                                        format = new Format(bVar12);
                                        arrayList5 = arrayList5;
                                    } else {
                                        if (iD3 == 1835365492) {
                                            xVar2.A(i23 + 16);
                                            if (iD3 == 1835365492) {
                                                xVar2.l();
                                                String strL = xVar2.l();
                                                if (strL != null) {
                                                    Format.b bVar13 = new Format.b();
                                                    bVar13.f9439a = Integer.toString(i24);
                                                    bVar13.f9448k = strL;
                                                    format = new Format(bVar13);
                                                }
                                            }
                                        } else {
                                            if (iD3 == 1667329389) {
                                                Format.b bVar14 = new Format.b();
                                                bVar14.f9439a = Integer.toString(i24);
                                                bVar14.f9448k = "application/x-camera-motion";
                                                format = new Format(bVar14);
                                            }
                                            iD = iD;
                                        }
                                        iD = iD;
                                    }
                                    i27 = i16;
                                    i31 = i23;
                                    i33 = iD2;
                                }
                            }
                            xVar2.A(i31 + i33);
                            i16 = i27 + 1;
                            drmInitData = drmInitData;
                            arrayList4 = arrayList6;
                            iD10 = i24;
                            i47 = i51;
                            iD = iD;
                            str = str;
                            arrayList5 = arrayList5;
                            pairCreate = pairCreate;
                            i10 = i26;
                            kVarArr = kVarArr;
                            c0336a4 = c0336a4;
                            c10 = 3;
                        }
                        arrayList = arrayList4;
                        arrayList2 = arrayList5;
                        i19 = iD10;
                        i20 = i47;
                        c0336a2 = c0336a4;
                        pair = pairCreate;
                        i21 = i10;
                        kVarArr2 = kVarArr;
                        if (z10) {
                            c0336a4 = c0336a2;
                        } else {
                            c0336a4 = c0336a2;
                            c0336aC = c0336a4.c(1701082227);
                            if (c0336aC == null) {
                                bVarD = c0336aC.d(1701606260);
                                if (bVarD == null) {
                                    pairCreate2 = null;
                                } else {
                                    xVar3 = bVarD.f32414b;
                                    xVar3.A(8);
                                    iB2 = s5.a.b(xVar3.d());
                                    iT = xVar3.t();
                                    jArr3 = new long[iT];
                                    jArr4 = new long[iT];
                                    for (i22 = 0; i22 < iT; i22++) {
                                        if (iB2 == 1) {
                                            jR3 = xVar3.u();
                                        } else {
                                            jR3 = xVar3.r();
                                        }
                                        jArr3[i22] = jR3;
                                        if (iB2 == 1) {
                                            jD = xVar3.k();
                                        } else {
                                            jD = xVar3.d();
                                        }
                                        jArr4[i22] = jD;
                                        if (xVar3.n() == 1) {
                                            throw new IllegalArgumentException("Unsupported media rate.");
                                        }
                                        xVar3.B(2);
                                    }
                                    pairCreate2 = Pair.create(jArr3, jArr4);
                                }
                                if (pairCreate2 != null) {
                                    long[] jArr5 = (long[]) pairCreate2.first;
                                    jArr2 = (long[]) pairCreate2.second;
                                    jArr = jArr5;
                                }
                            }
                            if (format == null) {
                                jVar = null;
                            } else {
                                jVar = new j(i19, i21, ((Long) pair.first).longValue(), jR2, j11, format, i17, kVarArr2, i18, jArr, jArr2);
                            }
                        }
                        jArr = null;
                        jArr2 = null;
                        if (format == null) {
                            jVar = null;
                        } else {
                            jVar = new j(i19, i21, ((Long) pair.first).longValue(), jR2, j11, format, i17, kVarArr2, i18, jArr, jArr2);
                        }
                    } else {
                        i11 = -65536;
                    }
                    if (iD11 == 0 && iD12 == i11) {
                        if (iD13 == 65536 && iD14 == 0) {
                            i12 = 270;
                        } else {
                            i11 = -65536;
                            if (iD11 != i11) {
                                i12 = 0;
                            } else {
                                i12 = 0;
                            }
                        }
                    } else if (iD11 != i11 && iD12 == 0 && iD13 == 0 && iD14 == i11) {
                        i12 = 180;
                    } else {
                        i12 = 0;
                    }
                    if (j == -9223372036854775807L) {
                        j10 = jR;
                    } else {
                        j10 = j;
                    }
                    xVar = bVarD2.f32414b;
                    xVar.A(8);
                    if (s5.a.b(xVar.d()) == 0) {
                        i13 = 8;
                    } else {
                        i13 = 16;
                    }
                    xVar.B(i13);
                    jR2 = xVar.r();
                    if (j10 != -9223372036854775807L) {
                    }
                    s5.a.C0336a c0336aC5 = c0336aC2.c(1835626086);
                    c0336aC5.getClass();
                    s5.a.C0336a c0336aC6 = c0336aC5.c(1937007212);
                    c0336aC6.getClass();
                    s5.a.b bVarD7 = c0336aC2.d(1835296868);
                    bVarD7.getClass();
                    x xVar9 = bVarD7.f32414b;
                    xVar9.A(8);
                    iB = s5.a.b(xVar9.d());
                    if (iB == 0) {
                        i14 = 8;
                    } else {
                        i14 = 16;
                    }
                    xVar9.B(i14);
                    long jR5 = xVar9.r();
                    if (iB == 0) {
                        i15 = 4;
                    } else {
                        i15 = 8;
                    }
                    xVar9.B(i15);
                    int iV8 = xVar9.v();
                    pairCreate = Pair.create(Long.valueOf(jR5), "" + ((char) (((iV8 >> 10) & 31) + 96)) + ((char) (((iV8 >> 5) & 31) + 96)) + ((char) ((iV8 & 31) + 96)));
                    s5.a.b bVarD8 = c0336aC6.d(1937011556);
                    bVarD8.getClass();
                    xVar2 = bVarD8.f32414b;
                    str = (String) pairCreate.second;
                    xVar2.A(12);
                    iD = xVar2.d();
                    kVarArr = new k[iD];
                    j11 = jK;
                    i16 = 0;
                    format = null;
                    i17 = 0;
                    i18 = 0;
                    while (i16 < iD) {
                        i23 = xVar2.f21582b;
                        iD2 = xVar2.d();
                        ArrayList arrayList7 = arrayList4;
                        if (iD2 > 0) {
                            z12 = true;
                        } else {
                            z12 = false;
                        }
                        i24 = iD10;
                        str2 = "childAtomSize must be positive";
                        l5.k.a("childAtomSize must be positive", z12);
                        iD3 = xVar2.d();
                        int i510 = i47;
                        if (iD3 != 1635148593) {
                            i25 = i12;
                            arrayList5 = arrayList5;
                            c0336a4 = c0336a4;
                            pairCreate = pairCreate;
                            i26 = i10;
                            iD = iD;
                            kVarArr = kVarArr;
                            i27 = i16;
                            xVar2.A(i23 + 16);
                            xVar2.B(16);
                            iV = xVar2.v();
                            iV2 = xVar2.v();
                            xVar2.B(50);
                            i28 = xVar2.f21582b;
                            if (iD3 == 1701733238) {
                                i29 = i23;
                                i30 = iD2;
                                pairC = c(xVar2, i29, i30);
                                if (pairC != null) {
                                    iD3 = ((Integer) pairC.first).intValue();
                                    if (drmInitData == null) {
                                        drmInitDataA = null;
                                    } else {
                                        drmInitDataA = drmInitData.a(((k) pairC.second).f32521b);
                                    }
                                    kVarArr[i27] = (k) pairC.second;
                                } else {
                                    drmInitDataA = drmInitData;
                                }
                                xVar2.A(i28);
                            } else {
                                i29 = i23;
                                i30 = iD2;
                                drmInitDataA = drmInitData;
                            }
                            if (iD3 == 1831958048) {
                                str3 = "video/mpeg";
                            } else if (iD3 == 1211250227) {
                                str3 = "video/3gpp";
                            } else {
                                str3 = null;
                            }
                            i31 = i29;
                            str = str;
                            str4 = str3;
                            fT = 1.0f;
                            str5 = null;
                            bArrCopyOfRange = null;
                            i32 = -1;
                            colorInfo = null;
                            listK = null;
                            z13 = false;
                            while (true) {
                                if (i28 - i31 >= i30) {
                                    colorInfo2 = colorInfo;
                                    break;
                                }
                                xVar2.A(i28);
                                i34 = xVar2.f21582b;
                                int i511 = i28;
                                iD4 = xVar2.d();
                                colorInfo2 = colorInfo;
                                if (iD4 != 0) {
                                }
                                if (iD4 > 0) {
                                    z14 = true;
                                } else {
                                    z14 = false;
                                }
                                l5.k.a(str2, z14);
                                iD5 = xVar2.d();
                                String str18 = str2;
                                if (iD5 == 1635148611) {
                                    if (str4 == null) {
                                        z16 = true;
                                    } else {
                                        z16 = false;
                                    }
                                    l5.k.a(null, z16);
                                    xVar2.A(i34 + 8);
                                    aVarA = e7.a.a(xVar2);
                                    listK = aVarA.f22352a;
                                    i36 = aVarA.f22353b;
                                    if (!z13) {
                                        fT = aVarA.f22356e;
                                    }
                                    str7 = aVarA.f22357f;
                                    str8 = MimeTypes.VIDEO_H264;
                                } else {
                                    if (iD5 == 1752589123) {
                                        if (str4 == null) {
                                            z15 = true;
                                        } else {
                                            z15 = false;
                                        }
                                        l5.k.a(null, z15);
                                        xVar2.A(i34 + 8);
                                        e7.c cVarA2 = e7.c.a(xVar2);
                                        listK = cVarA2.f22371a;
                                        i36 = cVarA2.f22372b;
                                        str7 = cVarA2.f22373c;
                                        str8 = MimeTypes.VIDEO_H265;
                                    } else if (iD5 != 1685480259) {
                                        iD3 = iD3;
                                        iD4 = iD4;
                                        i30 = i30;
                                        zVarC = z.c(xVar2);
                                        if (zVarC != null) {
                                            str5 = (String) zVarC.f10801a;
                                            str4 = "video/dolby-vision";
                                        }
                                        colorInfo = colorInfo2;
                                    } else {
                                        iD3 = iD3;
                                        iD4 = iD4;
                                        i30 = i30;
                                        zVarC = z.c(xVar2);
                                        if (zVarC != null) {
                                            str5 = (String) zVarC.f10801a;
                                            str4 = "video/dolby-vision";
                                        }
                                        colorInfo = colorInfo2;
                                    }
                                    i28 = i511 + iD4;
                                    iD3 = iD3;
                                    str2 = str18;
                                    i30 = i30;
                                }
                                iD3 = iD3;
                                iD4 = iD4;
                                i18 = i36;
                                i30 = i30;
                                str4 = str8;
                                colorInfo = colorInfo2;
                                str5 = str7;
                                i28 = i511 + iD4;
                                iD3 = iD3;
                                str2 = str18;
                                i30 = i30;
                            }
                            i33 = i30;
                            if (str4 == null) {
                                i12 = i25;
                            } else {
                                Format.b bVar15 = new Format.b();
                                bVar15.f9439a = Integer.toString(i24);
                                bVar15.f9448k = str4;
                                bVar15.f9446h = str5;
                                bVar15.f9453p = iV;
                                bVar15.f9454q = iV2;
                                bVar15.f9457t = fT;
                                i12 = i25;
                                bVar15.f9456s = i12;
                                bVar15.u = bArrCopyOfRange;
                                bVar15.f9458v = i32;
                                bVar15.f9450m = listK;
                                bVar15.f9451n = drmInitDataA;
                                bVar15.f9459w = colorInfo2;
                                format = new Format(bVar15);
                            }
                        } else {
                            i25 = i12;
                            arrayList5 = arrayList5;
                            c0336a4 = c0336a4;
                            pairCreate = pairCreate;
                            i26 = i10;
                            iD = iD;
                            kVarArr = kVarArr;
                            i27 = i16;
                            xVar2.A(i23 + 16);
                            xVar2.B(16);
                            iV = xVar2.v();
                            iV2 = xVar2.v();
                            xVar2.B(50);
                            i28 = xVar2.f21582b;
                            if (iD3 == 1701733238) {
                                i29 = i23;
                                i30 = iD2;
                                pairC = c(xVar2, i29, i30);
                                if (pairC != null) {
                                    iD3 = ((Integer) pairC.first).intValue();
                                    if (drmInitData == null) {
                                        drmInitDataA = null;
                                    } else {
                                        drmInitDataA = drmInitData.a(((k) pairC.second).f32521b);
                                    }
                                    kVarArr[i27] = (k) pairC.second;
                                } else {
                                    drmInitDataA = drmInitData;
                                }
                                xVar2.A(i28);
                            } else {
                                i29 = i23;
                                i30 = iD2;
                                drmInitDataA = drmInitData;
                            }
                            if (iD3 == 1831958048) {
                                str3 = "video/mpeg";
                            } else if (iD3 == 1211250227) {
                                str3 = "video/3gpp";
                            } else {
                                str3 = null;
                            }
                            i31 = i29;
                            str = str;
                            str4 = str3;
                            fT = 1.0f;
                            str5 = null;
                            bArrCopyOfRange = null;
                            i32 = -1;
                            colorInfo = null;
                            listK = null;
                            z13 = false;
                            while (true) {
                                if (i28 - i31 >= i30) {
                                    colorInfo2 = colorInfo;
                                    break;
                                }
                                xVar2.A(i28);
                                i34 = xVar2.f21582b;
                                int i512 = i28;
                                iD4 = xVar2.d();
                                colorInfo2 = colorInfo;
                                if (iD4 != 0) {
                                }
                                if (iD4 > 0) {
                                    z14 = true;
                                } else {
                                    z14 = false;
                                }
                                l5.k.a(str2, z14);
                                iD5 = xVar2.d();
                                String str19 = str2;
                                if (iD5 == 1635148611) {
                                    if (str4 == null) {
                                        z16 = true;
                                    } else {
                                        z16 = false;
                                    }
                                    l5.k.a(null, z16);
                                    xVar2.A(i34 + 8);
                                    aVarA = e7.a.a(xVar2);
                                    listK = aVarA.f22352a;
                                    i36 = aVarA.f22353b;
                                    if (!z13) {
                                        fT = aVarA.f22356e;
                                    }
                                    str7 = aVarA.f22357f;
                                    str8 = MimeTypes.VIDEO_H264;
                                } else {
                                    if (iD5 == 1752589123) {
                                        if (str4 == null) {
                                            z15 = true;
                                        } else {
                                            z15 = false;
                                        }
                                        l5.k.a(null, z15);
                                        xVar2.A(i34 + 8);
                                        e7.c cVarA3 = e7.c.a(xVar2);
                                        listK = cVarA3.f22371a;
                                        i36 = cVarA3.f22372b;
                                        str7 = cVarA3.f22373c;
                                        str8 = MimeTypes.VIDEO_H265;
                                    } else if (iD5 != 1685480259) {
                                        iD3 = iD3;
                                        iD4 = iD4;
                                        i30 = i30;
                                        zVarC = z.c(xVar2);
                                        if (zVarC != null) {
                                            str5 = (String) zVarC.f10801a;
                                            str4 = "video/dolby-vision";
                                        }
                                        colorInfo = colorInfo2;
                                    } else {
                                        iD3 = iD3;
                                        iD4 = iD4;
                                        i30 = i30;
                                        zVarC = z.c(xVar2);
                                        if (zVarC != null) {
                                            str5 = (String) zVarC.f10801a;
                                            str4 = "video/dolby-vision";
                                        }
                                        colorInfo = colorInfo2;
                                    }
                                    i28 = i512 + iD4;
                                    iD3 = iD3;
                                    str2 = str19;
                                    i30 = i30;
                                }
                                iD3 = iD3;
                                iD4 = iD4;
                                i18 = i36;
                                i30 = i30;
                                str4 = str8;
                                colorInfo = colorInfo2;
                                str5 = str7;
                                i28 = i512 + iD4;
                                iD3 = iD3;
                                str2 = str19;
                                i30 = i30;
                            }
                            i33 = i30;
                            if (str4 == null) {
                                i12 = i25;
                            } else {
                                Format.b bVar16 = new Format.b();
                                bVar16.f9439a = Integer.toString(i24);
                                bVar16.f9448k = str4;
                                bVar16.f9446h = str5;
                                bVar16.f9453p = iV;
                                bVar16.f9454q = iV2;
                                bVar16.f9457t = fT;
                                i12 = i25;
                                bVar16.f9456s = i12;
                                bVar16.u = bArrCopyOfRange;
                                bVar16.f9458v = i32;
                                bVar16.f9450m = listK;
                                bVar16.f9451n = drmInitDataA;
                                bVar16.f9459w = colorInfo2;
                                format = new Format(bVar16);
                            }
                        }
                        xVar2.A(i31 + i33);
                        i16 = i27 + 1;
                        drmInitData = drmInitData;
                        arrayList4 = arrayList7;
                        iD10 = i24;
                        i47 = i510;
                        iD = iD;
                        str = str;
                        arrayList5 = arrayList5;
                        pairCreate = pairCreate;
                        i10 = i26;
                        kVarArr = kVarArr;
                        c0336a4 = c0336a4;
                        c10 = 3;
                    }
                    arrayList = arrayList4;
                    arrayList2 = arrayList5;
                    i19 = iD10;
                    i20 = i47;
                    c0336a2 = c0336a4;
                    pair = pairCreate;
                    i21 = i10;
                    kVarArr2 = kVarArr;
                    if (z10) {
                        c0336a4 = c0336a2;
                        c0336aC = c0336a4.c(1701082227);
                        if (c0336aC == null) {
                            bVarD = c0336aC.d(1701606260);
                            if (bVarD == null) {
                                pairCreate2 = null;
                            } else {
                                xVar3 = bVarD.f32414b;
                                xVar3.A(8);
                                iB2 = s5.a.b(xVar3.d());
                                iT = xVar3.t();
                                jArr3 = new long[iT];
                                jArr4 = new long[iT];
                                while (i22 < iT) {
                                    if (iB2 == 1) {
                                        jR3 = xVar3.u();
                                    } else {
                                        jR3 = xVar3.r();
                                    }
                                    jArr3[i22] = jR3;
                                    if (iB2 == 1) {
                                        jD = xVar3.k();
                                    } else {
                                        jD = xVar3.d();
                                    }
                                    jArr4[i22] = jD;
                                    if (xVar3.n() == 1) {
                                        throw new IllegalArgumentException("Unsupported media rate.");
                                    }
                                    xVar3.B(2);
                                }
                                pairCreate2 = Pair.create(jArr3, jArr4);
                            }
                            if (pairCreate2 != null) {
                                long[] jArr6 = (long[]) pairCreate2.first;
                                jArr2 = (long[]) pairCreate2.second;
                                jArr = jArr6;
                            }
                        }
                        if (format == null) {
                            jVar = null;
                        } else {
                            jVar = new j(i19, i21, ((Long) pair.first).longValue(), jR2, j11, format, i17, kVarArr2, i18, jArr, jArr2);
                        }
                    } else {
                        c0336a4 = c0336a2;
                    }
                    jArr = null;
                    jArr2 = null;
                    if (format == null) {
                        jVar = null;
                    } else {
                        jVar = new j(i19, i21, ((Long) pair.first).longValue(), jR2, j11, format, i17, kVarArr2, i18, jArr, jArr2);
                    }
                }
                j jVar2 = (j) dVar.apply(jVar);
                if (jVar2 == null) {
                    arrayList3 = arrayList2;
                } else {
                    s5.a.C0336a c0336aC7 = c0336a4.c(1835297121);
                    c0336aC7.getClass();
                    s5.a.C0336a c0336aC8 = c0336aC7.c(1835626086);
                    c0336aC8.getClass();
                    s5.a.C0336a c0336aC9 = c0336aC8.c(1937007212);
                    c0336aC9.getClass();
                    m mVarD = d(jVar2, c0336aC9, qVar);
                    arrayList3 = arrayList2;
                    arrayList3.add(mVarD);
                }
            }
            i47 = i20 + 1;
            c0336a3 = c0336a;
            arrayList5 = arrayList3;
            arrayList4 = arrayList;
        }
        return arrayList5;
    }
}
