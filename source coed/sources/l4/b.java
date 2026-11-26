package l4;

import android.util.Pair;
import b5.k;
import b5.l;
import b5.m;
import b5.r;
import com.google.android.exoplayer.MediaFormat;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import com.unity3d.services.core.device.MimeTypes;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f27186a = r.g("cenc");

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f27187a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f27188b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f27189c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f27190d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final boolean f27191e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final m f27192f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final m f27193g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f27194h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f27195i;

        public a(m mVar, m mVar2, boolean z10) {
            this.f27193g = mVar;
            this.f27192f = mVar2;
            this.f27191e = z10;
            mVar2.w(12);
            this.f27187a = mVar2.q();
            mVar.w(12);
            this.f27195i = mVar.q();
            if (!(mVar.e() == 1)) {
                throw new IllegalStateException("first_chunk must be 1");
            }
            this.f27188b = -1;
        }

        public final boolean a() {
            int i10 = this.f27188b + 1;
            this.f27188b = i10;
            if (i10 == this.f27187a) {
                return false;
            }
            boolean z10 = this.f27191e;
            m mVar = this.f27192f;
            this.f27190d = z10 ? mVar.r() : mVar.o();
            if (this.f27188b == this.f27194h) {
                m mVar2 = this.f27193g;
                this.f27189c = mVar2.q();
                mVar2.x(4);
                int i11 = this.f27195i - 1;
                this.f27195i = i11;
                this.f27194h = i11 > 0 ? mVar2.q() - 1 : -1;
            }
            return true;
        }
    }

    /* JADX INFO: renamed from: l4.b$b, reason: collision with other inner class name */
    public interface InterfaceC0269b {
        int a();

        int b();

        boolean c();
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final h[] f27196a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public MediaFormat f27197b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f27198c = -1;

        public c(int i10) {
            this.f27196a = new h[i10];
        }
    }

    public static final class d implements InterfaceC0269b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f27199a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f27200b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final m f27201c;

        public d(l4.a.b bVar) {
            m mVar = bVar.O0;
            this.f27201c = mVar;
            mVar.w(12);
            this.f27199a = mVar.q();
            this.f27200b = mVar.q();
        }

        @Override // l4.b.InterfaceC0269b
        public final int a() {
            int i10 = this.f27199a;
            return i10 == 0 ? this.f27201c.q() : i10;
        }

        @Override // l4.b.InterfaceC0269b
        public final int b() {
            return this.f27200b;
        }

        @Override // l4.b.InterfaceC0269b
        public final boolean c() {
            return this.f27199a != 0;
        }
    }

    public static final class e implements InterfaceC0269b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final m f27202a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f27203b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f27204c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f27205d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f27206e;

        public e(l4.a.b bVar) {
            m mVar = bVar.O0;
            this.f27202a = mVar;
            mVar.w(12);
            this.f27204c = mVar.q() & SnappyFramed.STREAM_IDENTIFIER_FLAG;
            this.f27203b = mVar.q();
        }

        @Override // l4.b.InterfaceC0269b
        public final int a() {
            m mVar = this.f27202a;
            int i10 = this.f27204c;
            if (i10 == 8) {
                return mVar.n();
            }
            if (i10 == 16) {
                return mVar.s();
            }
            int i11 = this.f27205d;
            this.f27205d = i11 + 1;
            if (i11 % 2 != 0) {
                return this.f27206e & 15;
            }
            int iN = mVar.n();
            this.f27206e = iN;
            return (iN & ct.f14579i) >> 4;
        }

        @Override // l4.b.InterfaceC0269b
        public final int b() {
            return this.f27203b;
        }

        @Override // l4.b.InterfaceC0269b
        public final boolean c() {
            return false;
        }
    }

    /* JADX WARN: Code duplicated, block: B:36:0x0076  */
    public static Pair a(int i10, m mVar) {
        String str;
        mVar.w(i10 + 12);
        mVar.x(1);
        b(mVar);
        mVar.x(2);
        int iN = mVar.n();
        if ((iN & 128) != 0) {
            mVar.x(2);
        }
        if ((iN & 64) != 0) {
            mVar.x(mVar.s());
        }
        if ((iN & 32) != 0) {
            mVar.x(2);
        }
        mVar.x(1);
        b(mVar);
        int iN2 = mVar.n();
        if (iN2 == 32) {
            str = "video/mp4v-es";
        } else if (iN2 == 33) {
            str = MimeTypes.VIDEO_H264;
        } else if (iN2 == 35) {
            str = MimeTypes.VIDEO_H265;
        } else if (iN2 != 64) {
            str = null;
            if (iN2 == 107) {
                return Pair.create("audio/mpeg", null);
            }
            if (iN2 == 165) {
                str = "audio/ac3";
            } else if (iN2 != 166) {
                switch (iN2) {
                    case 102:
                    case 103:
                    case 104:
                        str = "audio/mp4a-latm";
                        break;
                    default:
                        switch (iN2) {
                            case 169:
                            case 172:
                                return Pair.create("audio/vnd.dts", null);
                            case 170:
                            case 171:
                                return Pair.create("audio/vnd.dts.hd", null);
                        }
                }
            } else {
                str = "audio/eac3";
            }
        } else {
            str = "audio/mp4a-latm";
        }
        mVar.x(12);
        mVar.x(1);
        int iB = b(mVar);
        byte[] bArr = new byte[iB];
        mVar.c(0, bArr, iB);
        return Pair.create(str, bArr);
    }

    public static int b(m mVar) {
        int iN = mVar.n();
        int i10 = iN & 127;
        while ((iN & 128) == 128) {
            iN = mVar.n();
            i10 = (i10 << 7) | (iN & 127);
        }
        return i10;
    }

    public static int c(m mVar, int i10, int i11, c cVar, int i12) {
        int i13 = mVar.f4524b;
        while (true) {
            if (i13 - i10 >= i11) {
                return 0;
            }
            mVar.w(i13);
            int iE = mVar.e();
            a1.h.c("childAtomSize should be positive", iE > 0);
            if (mVar.e() == l4.a.W) {
                int i14 = i13 + 8;
                Pair pairCreate = null;
                Integer numValueOf = null;
                h hVar = null;
                boolean z10 = false;
                while (i14 - i13 < iE) {
                    mVar.w(i14);
                    int iE2 = mVar.e();
                    int iE3 = mVar.e();
                    if (iE3 == l4.a.f27141c0) {
                        numValueOf = Integer.valueOf(mVar.e());
                    } else if (iE3 == l4.a.X) {
                        mVar.x(4);
                        z10 = mVar.e() == f27186a;
                    } else if (iE3 == l4.a.Y) {
                        int i15 = i14 + 8;
                        while (true) {
                            if (i15 - i14 >= iE2) {
                                hVar = null;
                                break;
                            }
                            mVar.w(i15);
                            int iE4 = mVar.e();
                            if (mVar.e() == l4.a.Z) {
                                mVar.x(6);
                                mVar.n();
                                int iN = mVar.n();
                                byte[] bArr = new byte[16];
                                mVar.c(0, bArr, 16);
                                hVar = new h(iN, bArr);
                                break;
                            }
                            i15 += iE4;
                        }
                    }
                    i14 += iE2;
                }
                if (z10) {
                    a1.h.c("frma atom is mandatory", numValueOf != null);
                    a1.h.c("schi->tenc atom is mandatory", hVar != null);
                    pairCreate = Pair.create(numValueOf, hVar);
                }
                if (pairCreate != null) {
                    cVar.f27196a[i12] = (h) pairCreate.second;
                    return ((Integer) pairCreate.first).intValue();
                }
            }
            i13 += iE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:248:0x04e4 A[PHI: r10 r12
      0x04e4: PHI (r10v59 java.lang.String) = (r10v58 java.lang.String), (r10v61 java.lang.String) binds: [B:244:0x04b4, B:246:0x04ca] A[DONT_GENERATE, DONT_INLINE]
      0x04e4: PHI (r12v10 byte[]) = (r12v9 byte[]), (r12v12 byte[]) binds: [B:244:0x04b4, B:246:0x04ca] A[DONT_GENERATE, DONT_INLINE]] */
    public static g d(l4.a.C0268a c0268a, l4.a.b bVar, long j, boolean z10) {
        long j10;
        long jO;
        int i10;
        g gVar;
        Pair pairCreate;
        l4.a.b bVarD;
        int i11;
        String str;
        int i12;
        int i13;
        int i14;
        int i15;
        float f10;
        int i16;
        int iRound;
        int iQ;
        String str2;
        int iIntValue;
        int i17;
        int i18;
        int i19;
        l4.a.C0268a c0268aC = c0268a.c(l4.a.F);
        m mVar = c0268aC.d(l4.a.T).O0;
        int i20 = 16;
        mVar.w(16);
        int iE = mVar.e();
        if (iE != g.f27257k && iE != g.j && iE != g.f27258l && iE != g.f27259m && iE != g.f27260n && iE != g.f27261o) {
            return null;
        }
        m mVar2 = c0268a.d(l4.a.P).O0;
        int i21 = 8;
        mVar2.w(8);
        int iB = l4.a.b(mVar2.e());
        mVar2.x(iB == 0 ? 8 : 16);
        int iE2 = mVar2.e();
        mVar2.x(4);
        int i22 = mVar2.f4524b;
        int i23 = iB == 0 ? 4 : 8;
        int i24 = 0;
        while (true) {
            if (i24 < i23) {
                j10 = -1;
                if (mVar2.f4523a[i22 + i24] != -1) {
                    jO = iB == 0 ? mVar2.o() : mVar2.r();
                    if (jO != 0) {
                        break;
                    }
                    break;
                }
                i24++;
            } else {
                j10 = -1;
                mVar2.x(i23);
            }
            jO = j10;
            break;
        }
        mVar2.x(16);
        int iE3 = mVar2.e();
        int iE4 = mVar2.e();
        mVar2.x(4);
        int iE5 = mVar2.e();
        int iE6 = mVar2.e();
        if (iE3 == 0 && iE4 == 65536 && iE5 == -65536 && iE6 == 0) {
            i10 = 90;
        } else if (iE3 == 0 && iE4 == -65536 && iE5 == 65536 && iE6 == 0) {
            i10 = 270;
        } else {
            i10 = (iE3 == -65536 && iE4 == 0 && iE5 == 0 && iE6 == -65536) ? 180 : 0;
        }
        long j11 = j == j10 ? jO : j;
        m mVar3 = bVar.O0;
        mVar3.w(8);
        mVar3.x(l4.a.b(mVar3.e()) == 0 ? 8 : 16);
        long jO2 = mVar3.o();
        long jM = j11 == j10 ? j10 : r.m(j11, 1000000L, jO2);
        l4.a.C0268a c0268aC2 = c0268aC.c(l4.a.G).c(l4.a.H);
        m mVar4 = c0268aC.d(l4.a.S).O0;
        mVar4.w(8);
        int iB2 = l4.a.b(mVar4.e());
        mVar4.x(iB2 == 0 ? 8 : 16);
        long jO3 = mVar4.o();
        mVar4.x(iB2 == 0 ? 4 : 8);
        int iS = mVar4.s();
        Pair pairCreate2 = Pair.create(Long.valueOf(jO3), "" + ((char) (((iS >> 10) & 31) + 96)) + ((char) (((iS >> 5) & 31) + 96)) + ((char) ((iS & 31) + 96)));
        m mVar5 = c0268aC2.d(l4.a.U).O0;
        String str3 = (String) pairCreate2.second;
        mVar5.w(12);
        int iE7 = mVar5.e();
        c cVar = new c(iE7);
        int i25 = 0;
        while (i25 < iE7) {
            int i26 = mVar5.f4524b;
            int iE8 = mVar5.e();
            a1.h.c("childAtomSize should be positive", iE8 > 0);
            int iE9 = mVar5.e();
            if (iE9 == l4.a.f27140c || iE9 == l4.a.f27142d || iE9 == l4.a.f27137a0 || iE9 == l4.a.f27158l0 || iE9 == l4.a.f27144e || iE9 == l4.a.f27146f || iE9 == l4.a.f27148g || iE9 == l4.a.J0 || iE9 == l4.a.K0) {
                iE7 = iE7;
                i11 = iE;
                str = str3;
                mVar5.w(i26 + 8);
                mVar5.x(24);
                int iS2 = mVar5.s();
                int iS3 = mVar5.s();
                mVar5.x(50);
                int i27 = mVar5.f4524b;
                if (iE9 == l4.a.f27137a0) {
                    c(mVar5, i26, iE8, cVar, i25);
                    mVar5.w(i27);
                }
                int i28 = i27;
                boolean z11 = false;
                String str4 = null;
                List listSingletonList = null;
                float fQ = 1.0f;
                byte[] bArrCopyOfRange = null;
                int i29 = -1;
                while (i28 - i26 < iE8) {
                    mVar5.w(i28);
                    int i30 = mVar5.f4524b;
                    int iE10 = mVar5.e();
                    if (iE10 == 0 && mVar5.f4524b - i26 == iE8) {
                        break;
                    }
                    a1.h.c("childAtomSize should be positive", iE10 > 0);
                    int iE11 = mVar5.e();
                    if (iE11 == l4.a.I) {
                        a1.h.f(str4 == null);
                        mVar5.w(i30 + 12);
                        int iN = mVar5.n() & 3;
                        int i31 = iN + 1;
                        if (i31 == 3) {
                            throw new IllegalStateException();
                        }
                        ArrayList arrayList = new ArrayList();
                        int iN2 = mVar5.n() & 31;
                        boolean z12 = z11;
                        int i32 = 0;
                        while (i32 < iN2) {
                            arrayList.add(k.c(mVar5));
                            i32++;
                            iN2 = iN2;
                        }
                        int i33 = iN2;
                        int i34 = 0;
                        for (int iN3 = mVar5.n(); i34 < iN3; iN3 = iN3) {
                            arrayList.add(k.c(mVar5));
                            i34++;
                        }
                        if (i33 > 0) {
                            byte[] bArr = (byte[]) arrayList.get(0);
                            l lVar = new l(bArr, bArr.length);
                            lVar.i((iN + 2) * 8);
                            f10 = k.d(lVar).f4512d;
                        } else {
                            f10 = 1.0f;
                        }
                        cVar.f27198c = i31;
                        if (!z12) {
                            fQ = f10;
                        }
                        str4 = MimeTypes.VIDEO_H264;
                        i14 = iE2;
                        i15 = i25;
                        listSingletonList = arrayList;
                        z11 = z12;
                    } else {
                        boolean z13 = z11;
                        i28 = i28;
                        if (iE11 == l4.a.J) {
                            a1.h.f(str4 == null);
                            mVar5.w(i30 + 29);
                            int iN4 = mVar5.n() & 3;
                            int iN5 = mVar5.n();
                            int i35 = mVar5.f4524b;
                            int i36 = 0;
                            int i37 = 0;
                            while (i36 < iN5) {
                                int i38 = iN4;
                                mVar5.x(1);
                                int iS4 = mVar5.s();
                                int i39 = i37;
                                int i40 = 0;
                                while (i40 < iS4) {
                                    int i41 = iS4;
                                    int iS5 = mVar5.s();
                                    i39 = iS5 + 4 + i39;
                                    mVar5.x(iS5);
                                    i40++;
                                    iS4 = i41;
                                }
                                i36++;
                                iN4 = i38;
                                i37 = i39;
                            }
                            int i42 = iN4;
                            mVar5.w(i35);
                            byte[] bArr2 = new byte[i37];
                            int i43 = 0;
                            int i44 = 0;
                            while (i43 < iN5) {
                                int i45 = iN5;
                                mVar5.x(1);
                                int iS6 = mVar5.s();
                                int i46 = i43;
                                int i47 = i44;
                                int i48 = 0;
                                while (i48 < iS6) {
                                    int i49 = iS6;
                                    int iS7 = mVar5.s();
                                    System.arraycopy(k.f4503a, 0, bArr2, i47, 4);
                                    int i50 = i47 + 4;
                                    System.arraycopy(mVar5.f4523a, mVar5.f4524b, bArr2, i50, iS7);
                                    i47 = i50 + iS7;
                                    mVar5.x(iS7);
                                    i48++;
                                    i25 = i25;
                                    iS6 = i49;
                                    iE2 = iE2;
                                }
                                i44 = i47;
                                i25 = i25;
                                i43 = i46 + 1;
                                iN5 = i45;
                            }
                            i14 = iE2;
                            i15 = i25;
                            Pair pairCreate3 = Pair.create(i37 == 0 ? null : Collections.singletonList(bArr2), Integer.valueOf(i42 + 1));
                            listSingletonList = (List) pairCreate3.first;
                            cVar.f27198c = ((Integer) pairCreate3.second).intValue();
                            str4 = MimeTypes.VIDEO_H265;
                        } else {
                            i14 = iE2;
                            i15 = i25;
                            if (iE11 == l4.a.f27150h) {
                                a1.h.f(str4 == null);
                                str4 = "video/3gpp";
                            } else if (iE11 == l4.a.K) {
                                a1.h.f(str4 == null);
                                Pair pairA = a(i30, mVar5);
                                str4 = (String) pairA.first;
                                listSingletonList = Collections.singletonList(pairA.second);
                            } else {
                                if (iE11 == l4.a.f27154j0) {
                                    mVar5.w(i30 + 8);
                                    fQ = mVar5.q() / mVar5.q();
                                    z11 = true;
                                } else if (iE11 == l4.a.L0) {
                                    a1.h.f(str4 == null);
                                    str4 = iE9 == l4.a.J0 ? "video/x-vnd.on2.vp8" : "video/x-vnd.on2.vp9";
                                } else if (iE11 == l4.a.H0) {
                                    int i51 = i30 + 8;
                                    while (true) {
                                        if (i51 - i30 >= iE10) {
                                            bArrCopyOfRange = null;
                                            break;
                                        }
                                        mVar5.w(i51);
                                        int iE12 = mVar5.e();
                                        if (mVar5.e() == l4.a.I0) {
                                            bArrCopyOfRange = Arrays.copyOfRange(mVar5.f4523a, i51, iE12 + i51);
                                            break;
                                        }
                                        i51 += iE12;
                                    }
                                } else {
                                    if (iE11 == l4.a.G0) {
                                        int iN6 = mVar5.n();
                                        mVar5.x(3);
                                        if (iN6 == 0) {
                                            int iN7 = mVar5.n();
                                            if (iN7 == 0) {
                                                z11 = z13;
                                                i29 = 0;
                                            } else if (iN7 == 1) {
                                                z11 = z13;
                                                i29 = 1;
                                            } else if (iN7 == 2) {
                                                z11 = z13;
                                                i29 = 2;
                                            } else if (iN7 == 3) {
                                                z11 = z13;
                                                i29 = 3;
                                            }
                                        }
                                    }
                                    z11 = z13;
                                }
                                i28 += iE10;
                                i25 = i15;
                                iE2 = i14;
                            }
                        }
                        z11 = z13;
                    }
                    i28 += iE10;
                    i25 = i15;
                    iE2 = i14;
                }
                i12 = iE2;
                i13 = i25;
                if (str4 != null) {
                    cVar.f27197b = MediaFormat.i(Integer.toString(i12), str4, -1, -1, jM, iS2, iS3, listSingletonList, i10, fQ, bArrCopyOfRange, i29, null);
                }
            } else if (iE9 == l4.a.j || iE9 == l4.a.f27139b0 || iE9 == l4.a.f27163o || iE9 == l4.a.f27166q || iE9 == l4.a.f27170s || iE9 == l4.a.f27175v || iE9 == l4.a.f27172t || iE9 == l4.a.u || iE9 == l4.a.f27180x0 || iE9 == l4.a.f27182y0 || iE9 == l4.a.f27159m || iE9 == l4.a.f27161n || iE9 == l4.a.f27155k) {
                mVar5.w(i26 + 8);
                if (z10) {
                    mVar5.x(i21);
                    int iS8 = mVar5.s();
                    mVar5.x(6);
                    i16 = iS8;
                } else {
                    mVar5.x(i20);
                    i16 = 0;
                }
                if (i16 == 0 || i16 == 1) {
                    int iS9 = mVar5.s();
                    mVar5.x(6);
                    byte[] bArr3 = mVar5.f4523a;
                    int i52 = mVar5.f4524b;
                    int i53 = i52 + 1;
                    mVar5.f4524b = i53;
                    int i54 = (bArr3[i52] & 255) << 8;
                    mVar5.f4524b = i52 + 2;
                    iRound = i54 | (bArr3[i53] & 255);
                    mVar5.f4524b = i52 + 4;
                    if (i16 == 1) {
                        mVar5.x(16);
                    }
                    iQ = iS9;
                } else {
                    if (i16 == 2) {
                        mVar5.x(i20);
                        iRound = (int) Math.round(Double.longBitsToDouble(mVar5.j()));
                        iQ = mVar5.q();
                        mVar5.x(20);
                    } else {
                        iE7 = iE7;
                        i11 = iE;
                        str = str3;
                    }
                    i12 = iE2;
                    i13 = i25;
                }
                int i55 = mVar5.f4524b;
                if (iE9 == l4.a.f27139b0) {
                    iE9 = c(mVar5, i26, iE8, cVar, i25);
                    mVar5.w(i55);
                }
                if (iE9 == l4.a.f27163o) {
                    str2 = "audio/ac3";
                } else if (iE9 == l4.a.f27166q) {
                    str2 = "audio/eac3";
                } else if (iE9 == l4.a.f27170s) {
                    str2 = "audio/vnd.dts";
                } else if (iE9 == l4.a.f27172t || iE9 == l4.a.u) {
                    str2 = "audio/vnd.dts.hd";
                } else if (iE9 == l4.a.f27175v) {
                    str2 = "audio/vnd.dts.hd;profile=lbr";
                } else if (iE9 == l4.a.f27180x0) {
                    str2 = "audio/3gpp";
                } else if (iE9 == l4.a.f27182y0) {
                    str2 = "audio/amr-wb";
                } else if (iE9 == l4.a.f27159m || iE9 == l4.a.f27161n) {
                    str2 = "audio/raw";
                } else {
                    str2 = iE9 == l4.a.f27155k ? "audio/mpeg" : null;
                }
                int i56 = iQ;
                byte[] bArr4 = null;
                while (i55 - i26 < iE8) {
                    mVar5.w(i55);
                    int iE13 = mVar5.e();
                    int i57 = iRound;
                    a1.h.c("childAtomSize should be positive", iE13 > 0);
                    int iE14 = mVar5.e();
                    int i58 = i55;
                    int i59 = l4.a.K;
                    int i60 = iE;
                    if (iE14 == i59 || (z10 && iE14 == l4.a.f27157l)) {
                        iIntValue = i56;
                        if (iE14 != i59) {
                            i17 = mVar5.f4524b;
                            while (true) {
                                if (i17 - i58 >= iE13) {
                                    i18 = iE13;
                                    i17 = -1;
                                    break;
                                }
                                mVar5.w(i17);
                                int iE15 = mVar5.e();
                                a1.h.c("childAtomSize should be positive", iE15 > 0);
                                i18 = iE13;
                                if (mVar5.e() == l4.a.K) {
                                    break;
                                }
                                i17 += iE15;
                                iE13 = i18;
                            }
                        } else {
                            i18 = iE13;
                            i17 = i58;
                        }
                        if (i17 != -1) {
                            Pair pairA2 = a(i17, mVar5);
                            str2 = (String) pairA2.first;
                            bArr4 = (byte[]) pairA2.second;
                            if ("audio/mp4a-latm".equals(str2)) {
                                Pair<Integer, Integer> pairA3 = b5.b.a(bArr4);
                                int iIntValue2 = ((Integer) pairA3.first).intValue();
                                iIntValue = ((Integer) pairA3.second).intValue();
                                iRound = iIntValue2;
                            } else {
                                iRound = i57;
                            }
                        } else {
                            iRound = i57;
                        }
                    } else {
                        int i61 = l4.a.f27164p;
                        int[] iArr = b5.a.f4447d;
                        int[] iArr2 = b5.a.f4445b;
                        if (iE14 == i61) {
                            mVar5.w(i58 + 8);
                            String string = Integer.toString(iE2);
                            int i62 = iArr2[(mVar5.n() & 192) >> 6];
                            int iN8 = mVar5.n();
                            int i63 = iArr[(iN8 & 56) >> 3];
                            if ((iN8 & 4) != 0) {
                                i63++;
                            }
                            cVar.f27197b = MediaFormat.f(string, "audio/ac3", -1, -1, jM, i63, i62, null, str3, -1);
                        } else if (iE14 == l4.a.f27168r) {
                            mVar5.w(i58 + 8);
                            String string2 = Integer.toString(iE2);
                            mVar5.x(2);
                            int i64 = iArr2[(mVar5.n() & 192) >> 6];
                            int iN9 = mVar5.n();
                            int i65 = iArr[(iN9 & 14) >> 1];
                            if ((iN9 & 1) != 0) {
                                i65++;
                            }
                            cVar.f27197b = MediaFormat.f(string2, "audio/eac3", -1, -1, jM, i65, i64, null, str3, -1);
                        } else {
                            if (iE14 == l4.a.f27177w) {
                                iIntValue = i56;
                                i19 = i57;
                                cVar.f27197b = MediaFormat.f(Integer.toString(iE2), str2, -1, -1, jM, iIntValue, i19, null, str3, -1);
                            }
                            i18 = iE13;
                            iRound = i19;
                        }
                        iIntValue = i56;
                        i19 = i57;
                        i18 = iE13;
                        iRound = i19;
                    }
                    i55 = i58 + i18;
                    i56 = iIntValue;
                    iE = i60;
                }
                int i66 = iRound;
                i11 = iE;
                int i67 = i56;
                if (cVar.f27197b != null || str2 == null) {
                    str = str3;
                } else {
                    str = str3;
                    cVar.f27197b = MediaFormat.f(Integer.toString(iE2), str2, -1, -1, jM, i67, i66, bArr4 == null ? null : Collections.singletonList(bArr4), str, "audio/raw".equals(str2) ? 2 : -1);
                }
                i12 = iE2;
                i13 = i25;
            } else {
                if (iE9 == l4.a.f27156k0) {
                    cVar.f27197b = MediaFormat.g(-1, jM, Long.MAX_VALUE, Integer.toString(iE2), "application/ttml+xml", str3);
                } else if (iE9 == l4.a.f27174u0) {
                    cVar.f27197b = MediaFormat.g(-1, jM, Long.MAX_VALUE, Integer.toString(iE2), "application/x-quicktime-tx3g", str3);
                } else if (iE9 == l4.a.f27176v0) {
                    cVar.f27197b = MediaFormat.g(-1, jM, Long.MAX_VALUE, Integer.toString(iE2), "application/x-mp4vtt", str3);
                } else if (iE9 == l4.a.f27178w0) {
                    cVar.f27197b = MediaFormat.g(-1, jM, 0L, Integer.toString(iE2), "application/ttml+xml", str3);
                } else if (iE9 == l4.a.M0) {
                    long j12 = jM;
                    jM = j12;
                    cVar.f27197b = new MediaFormat(Integer.toString(iE2), "application/x-camera-motion", -1, -1, j12, -1, -1, -1, -1.0f, -1, -1, null, Long.MAX_VALUE, null, false, -1, -1, -1, -1, -1, null, -1, null);
                }
                iE7 = iE7;
                i11 = iE;
                i12 = iE2;
                i13 = i25;
                str = str3;
            }
            mVar5.w(i26 + iE8);
            i25 = i13 + 1;
            iE2 = i12;
            str3 = str;
            iE7 = iE7;
            iE = i11;
            i20 = 16;
            i21 = 8;
        }
        int i68 = iE;
        int i69 = iE2;
        l4.a.C0268a c0268aC3 = c0268a.c(l4.a.Q);
        if (c0268aC3 == null || (bVarD = c0268aC3.d(l4.a.R)) == null) {
            gVar = null;
            pairCreate = Pair.create(null, null);
        } else {
            m mVar6 = bVarD.O0;
            mVar6.w(8);
            int iB3 = l4.a.b(mVar6.e());
            int iQ2 = mVar6.q();
            long[] jArr = new long[iQ2];
            long[] jArr2 = new long[iQ2];
            for (int i70 = 0; i70 < iQ2; i70++) {
                jArr[i70] = iB3 == 1 ? mVar6.r() : mVar6.o();
                jArr2[i70] = iB3 == 1 ? mVar6.j() : mVar6.e();
                byte[] bArr5 = mVar6.f4523a;
                int i71 = mVar6.f4524b;
                int i72 = i71 + 1;
                mVar6.f4524b = i72;
                int i73 = (bArr5[i71] & 255) << 8;
                mVar6.f4524b = i71 + 2;
                if (((short) ((bArr5[i72] & 255) | i73)) != 1) {
                    throw new IllegalArgumentException("Unsupported media rate.");
                }
                mVar6.x(2);
            }
            pairCreate = Pair.create(jArr, jArr2);
            gVar = null;
        }
        return cVar.f27197b == null ? gVar : new g(i69, i68, ((Long) pairCreate2.first).longValue(), jO2, cVar.f27197b, cVar.f27196a, cVar.f27198c, (long[]) pairCreate.first, (long[]) pairCreate.second);
    }
}
