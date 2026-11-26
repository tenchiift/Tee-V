package l4;

import android.util.Log;
import b5.k;
import b5.m;
import b5.r;
import c4.b0;
import com.google.android.exoplayer.MediaFormat;
import i4.l;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Stack;

/* JADX INFO: loaded from: classes.dex */
public final class e implements i4.e, l {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final int f27237q = r.g("qt  ");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f27243g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f27244h;
    public m j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f27246k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f27247l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f27248m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public i4.f f27249n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public a[] f27250o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f27251p;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final m f27240d = new m(16);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Stack<l4.a.C0268a> f27241e = new Stack<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m f27238b = new m(k.f4503a);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final m f27239c = new m(4);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f27242f = 1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f27245i = 0;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final g f27252a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final j f27253b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final i4.m f27254c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f27255d;

        public a(g gVar, j jVar, i4.m mVar) {
            this.f27252a = gVar;
            this.f27253b = jVar;
            this.f27254c = mVar;
        }
    }

    @Override // i4.e
    public final void b() {
        this.f27241e.clear();
        this.f27245i = 0;
        this.f27247l = 0;
        this.f27248m = 0;
        this.f27242f = 0;
    }

    @Override // i4.l
    public final boolean c() {
        return true;
    }

    @Override // i4.e
    public final boolean e(i4.b bVar) throws InterruptedException, IOException {
        return f.a(bVar, false);
    }

    @Override // i4.e
    public final void f(i4.f fVar) {
        this.f27249n = fVar;
    }

    @Override // i4.e
    public final int g(i4.b bVar, i4.j jVar) throws InterruptedException, IOException {
        a[] aVarArr;
        boolean z10;
        while (true) {
            int i10 = this.f27242f;
            boolean z11 = false;
            if (i10 != 0) {
                Stack<l4.a.C0268a> stack = this.f27241e;
                if (i10 == 1) {
                    int i11 = this.f27245i;
                    m mVar = this.f27240d;
                    if (i11 == 0) {
                        if (!bVar.e(mVar.f4523a, 0, 8, true)) {
                            break;
                        }
                        this.f27245i = 8;
                        mVar.w(0);
                        this.f27244h = mVar.o();
                        this.f27243g = mVar.e();
                    }
                    if (this.f27244h == 1) {
                        bVar.e(mVar.f4523a, 8, 8, false);
                        this.f27245i += 8;
                        this.f27244h = mVar.r();
                    }
                    int i12 = this.f27243g;
                    if (i12 == l4.a.C || i12 == l4.a.E || i12 == l4.a.F || i12 == l4.a.G || i12 == l4.a.H || i12 == l4.a.Q) {
                        long j = (bVar.f24215c + this.f27244h) - ((long) this.f27245i);
                        stack.add(new l4.a.C0268a(this.f27243g, j));
                        if (this.f27244h == this.f27245i) {
                            i(j);
                        } else {
                            this.f27242f = 1;
                            this.f27245i = 0;
                        }
                    } else if (i12 == l4.a.S || i12 == l4.a.D || i12 == l4.a.T || i12 == l4.a.U || i12 == l4.a.f27160m0 || i12 == l4.a.f27162n0 || i12 == l4.a.o0 || i12 == l4.a.R || i12 == l4.a.f27165p0 || i12 == l4.a.f27167q0 || i12 == l4.a.f27169r0 || i12 == l4.a.f27171s0 || i12 == l4.a.f27173t0 || i12 == l4.a.P || i12 == l4.a.f27138b || i12 == l4.a.f27184z0) {
                        a1.h.f(this.f27245i == 8);
                        a1.h.f(this.f27244h <= 2147483647L);
                        m mVar2 = new m((int) this.f27244h);
                        this.j = mVar2;
                        System.arraycopy(mVar.f4523a, 0, mVar2.f4523a, 0, 8);
                        this.f27242f = 2;
                    } else {
                        this.j = null;
                        this.f27242f = 2;
                    }
                } else {
                    if (i10 != 2) {
                        long j10 = Long.MAX_VALUE;
                        int i13 = 0;
                        int i14 = -1;
                        while (true) {
                            aVarArr = this.f27250o;
                            if (i13 >= aVarArr.length) {
                                break;
                            }
                            a aVar = aVarArr[i13];
                            int i15 = aVar.f27255d;
                            j jVar2 = aVar.f27253b;
                            if (i15 != jVar2.f27287a) {
                                long j11 = jVar2.f27288b[i15];
                                if (j11 < j10) {
                                    i14 = i13;
                                    j10 = j11;
                                }
                            }
                            i13++;
                        }
                        if (i14 == -1) {
                            break;
                        }
                        a aVar2 = aVarArr[i14];
                        i4.m mVar3 = aVar2.f27254c;
                        j jVar3 = aVar2.f27253b;
                        int i16 = aVar2.f27255d;
                        long j12 = jVar3.f27288b[i16];
                        long j13 = (j12 - bVar.f24215c) + ((long) this.f27247l);
                        if (j13 < 0 || j13 >= 262144) {
                            jVar.f24265a = j12;
                            return 1;
                        }
                        bVar.f((int) j13);
                        this.f27246k = jVar3.f27289c[i16];
                        int i17 = aVar2.f27252a.f27270i;
                        if (i17 == -1) {
                            while (true) {
                                int i18 = this.f27247l;
                                int i19 = this.f27246k;
                                if (i18 >= i19) {
                                    break;
                                }
                                int iJ = mVar3.j(bVar, i19 - i18, false);
                                this.f27247l += iJ;
                                this.f27248m -= iJ;
                            }
                        } else {
                            m mVar4 = this.f27239c;
                            byte[] bArr = mVar4.f4523a;
                            bArr[0] = 0;
                            bArr[1] = 0;
                            bArr[2] = 0;
                            int i20 = 4 - i17;
                            while (this.f27247l < this.f27246k) {
                                int i21 = this.f27248m;
                                if (i21 == 0) {
                                    bVar.e(mVar4.f4523a, i20, i17, false);
                                    mVar4.w(0);
                                    this.f27248m = mVar4.q();
                                    m mVar5 = this.f27238b;
                                    mVar5.w(0);
                                    mVar3.i(4, mVar5);
                                    this.f27247l += 4;
                                    this.f27246k += i20;
                                } else {
                                    int iJ2 = mVar3.j(bVar, i21, false);
                                    this.f27247l += iJ2;
                                    this.f27248m -= iJ2;
                                }
                            }
                        }
                        mVar3.g(jVar3.f27291e[i16], jVar3.f27292f[i16], this.f27246k, 0, null);
                        aVar2.f27255d++;
                        this.f27247l = 0;
                        this.f27248m = 0;
                        return 0;
                    }
                    long j14 = this.f27244h;
                    int i22 = this.f27245i;
                    long j15 = j14 - ((long) i22);
                    long j16 = bVar.f24215c + j15;
                    m mVar6 = this.j;
                    if (mVar6 != null) {
                        bVar.e(mVar6.f4523a, i22, (int) j15, false);
                        if (this.f27243g == l4.a.f27138b) {
                            m mVar7 = this.j;
                            mVar7.w(8);
                            int iE = mVar7.e();
                            int i23 = f27237q;
                            if (iE != i23) {
                                mVar7.x(4);
                                while (true) {
                                    if (mVar7.a() <= 0) {
                                        z10 = false;
                                        break;
                                    }
                                    if (mVar7.e() == i23) {
                                        z10 = true;
                                        break;
                                    }
                                }
                            } else {
                                z10 = true;
                                break;
                            }
                            this.f27251p = z10;
                        } else if (!stack.isEmpty()) {
                            stack.peek().P0.add(new l4.a.b(this.f27243g, this.j));
                        }
                    } else if (j15 < 262144) {
                        bVar.f((int) j15);
                    } else {
                        jVar.f24265a = j16;
                        z11 = true;
                    }
                    i(j16);
                    if (z11 && this.f27242f != 3) {
                        return 1;
                    }
                }
            } else if (bVar.f24215c == 0) {
                this.f27242f = 1;
                this.f27245i = 0;
            } else {
                this.f27242f = 3;
            }
        }
        return -1;
    }

    @Override // i4.l
    public final long h(long j) {
        int i10;
        long j10 = Long.MAX_VALUE;
        int i11 = 0;
        while (true) {
            a[] aVarArr = this.f27250o;
            if (i11 >= aVarArr.length) {
                return j10;
            }
            j jVar = aVarArr[i11].f27253b;
            long[] jArr = jVar.f27291e;
            int[] iArr = jVar.f27292f;
            int iC = r.c(jArr, j, false);
            while (true) {
                i10 = -1;
                if (iC < 0) {
                    iC = -1;
                    break;
                }
                if ((iArr[iC] & 1) != 0) {
                    break;
                }
                iC--;
            }
            if (iC == -1) {
                for (int iB = r.b(jArr, j, true, false); iB < jArr.length; iB++) {
                    if ((iArr[iB] & 1) != 0) {
                        i10 = iB;
                        break;
                    }
                }
                iC = i10;
            }
            this.f27250o[i11].f27255d = iC;
            long j11 = jVar.f27288b[iC];
            if (j11 < j10) {
                j10 = j11;
            }
            i11++;
        }
    }

    /* JADX WARN: Code duplicated, block: B:169:0x0413  */
    /* JADX WARN: Code duplicated, block: B:177:0x042f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:178:0x0431  */
    /* JADX WARN: Code duplicated, block: B:184:0x0445  */
    /* JADX WARN: Code duplicated, block: B:187:0x044c A[LOOP:8: B:185:0x0449->B:187:0x044c, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:190:0x0468  */
    /* JADX WARN: Code duplicated, block: B:192:0x046d  */
    /* JADX WARN: Code duplicated, block: B:194:0x0475  */
    /* JADX WARN: Code duplicated, block: B:197:0x0479 A[LOOP:9: B:195:0x0476->B:197:0x0479, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:202:0x04a9  */
    /* JADX WARN: Code duplicated, block: B:204:0x04b2  */
    /* JADX WARN: Code duplicated, block: B:206:0x04d9  */
    /* JADX WARN: Code duplicated, block: B:207:0x04db  */
    /* JADX WARN: Code duplicated, block: B:209:0x04e2  */
    /* JADX WARN: Code duplicated, block: B:213:0x04f9  */
    /* JADX WARN: Code duplicated, block: B:214:0x04fb  */
    /* JADX WARN: Code duplicated, block: B:217:0x0500  */
    /* JADX WARN: Code duplicated, block: B:218:0x0503  */
    /* JADX WARN: Code duplicated, block: B:220:0x0506  */
    /* JADX WARN: Code duplicated, block: B:221:0x0509  */
    /* JADX WARN: Code duplicated, block: B:223:0x050c  */
    /* JADX WARN: Code duplicated, block: B:225:0x0510  */
    /* JADX WARN: Code duplicated, block: B:226:0x0513  */
    /* JADX WARN: Code duplicated, block: B:230:0x051f  */
    /* JADX WARN: Code duplicated, block: B:232:0x052a  */
    /* JADX WARN: Code duplicated, block: B:234:0x054d  */
    /* JADX WARN: Code duplicated, block: B:237:0x055c  */
    /* JADX WARN: Code duplicated, block: B:245:0x0590  */
    /* JADX WARN: Code duplicated, block: B:253:0x05bc  */
    /* JADX WARN: Code duplicated, block: B:254:0x05be  */
    /* JADX WARN: Code duplicated, block: B:257:0x05c5  */
    /* JADX WARN: Code duplicated, block: B:285:0x0686 A[SYNTHETIC] */
    public final void i(long j) throws b0 {
        int i10;
        i4.i iVarA;
        g gVarD;
        b.InterfaceC0269b eVar;
        boolean z10;
        Stack<l4.a.C0268a> stack;
        long j10;
        ArrayList arrayList;
        int iQ;
        int iQ2;
        m mVar;
        ArrayList arrayList2;
        int i11;
        int[] iArr;
        int[] iArr2;
        long[] jArr;
        long[] jArr2;
        long[] jArr3;
        long[] jArr4;
        long[] jArr5;
        long[] jArr6;
        int[] iArr3;
        int[] iArr4;
        int i12;
        boolean z11;
        int i13;
        int i14;
        i4.i iVar;
        MediaFormat mediaFormat;
        boolean z12;
        boolean z13;
        long[] jArr7;
        int[] iArr5;
        int[] iArr6;
        long[] jArr8;
        long j11;
        int i15;
        int i16;
        int i17;
        long[] jArr9;
        int i18;
        long[] jArr10;
        int i19;
        boolean z14;
        j jVar;
        boolean z15;
        boolean z16;
        long j12;
        long j13;
        long[] jArr11;
        int iB;
        int iB2;
        int i20;
        boolean z17;
        long j14;
        int iB3;
        boolean z18;
        char c10;
        int i21;
        j jVar2;
        long j15;
        double d10;
        int i22;
        i4.i iVar2;
        ArrayList arrayList3;
        long j16;
        while (true) {
            Stack<l4.a.C0268a> stack2 = this.f27241e;
            if (stack2.isEmpty() || stack2.peek().O0 != j) {
                break;
            }
            l4.a.C0268a c0268aPop = stack2.pop();
            if (c0268aPop.f27185a == l4.a.C) {
                ArrayList arrayList4 = new ArrayList();
                l4.a.b bVarD = c0268aPop.d(l4.a.f27184z0);
                ArrayList arrayList5 = c0268aPop.Q0;
                int i23 = 12;
                if (bVarD == null) {
                    i10 = 1;
                    iVarA = null;
                    break;
                }
                boolean z19 = this.f27251p;
                int i24 = b.f27186a;
                if (!z19) {
                    m mVar2 = bVarD.O0;
                    int i25 = 8;
                    mVar2.w(8);
                    while (true) {
                        if (mVar2.a() >= i25) {
                            int iE = mVar2.e();
                            if (mVar2.e() == l4.a.A0) {
                                mVar2.w(mVar2.f4524b - i25);
                                mVar2.v(mVar2.f4524b + iE);
                                mVar2.x(i23);
                                m mVar3 = new m();
                                while (true) {
                                    if (mVar2.a() >= i25) {
                                        int iE2 = mVar2.e() - i25;
                                        if (mVar2.e() == l4.a.B0) {
                                            mVar3.u(mVar2.f4524b + iE2, mVar2.f4523a);
                                            mVar3.w(mVar2.f4524b);
                                            while (true) {
                                                if (mVar3.a() <= 0) {
                                                    i10 = 1;
                                                    iVarA = null;
                                                    break;
                                                }
                                                int iE3 = mVar3.e() + mVar3.f4524b;
                                                if (mVar3.e() == l4.a.N0) {
                                                    String strK = null;
                                                    String strK2 = null;
                                                    String strK3 = null;
                                                    while (mVar3.f4524b < iE3) {
                                                        int iE4 = mVar3.e();
                                                        int i26 = iE4 - 12;
                                                        int iE5 = mVar3.e();
                                                        mVar3.x(4);
                                                        if (iE5 == l4.a.C0) {
                                                            strK2 = mVar3.k(i26);
                                                        } else if (iE5 == l4.a.D0) {
                                                            strK = mVar3.k(i26);
                                                        } else if (iE5 == l4.a.E0) {
                                                            mVar3.x(4);
                                                            strK3 = mVar3.k(iE4 - 16);
                                                        } else {
                                                            mVar3.x(i26);
                                                        }
                                                    }
                                                    i10 = 1;
                                                    if (strK != null && strK3 != null && "com.apple.iTunes".equals(strK2)) {
                                                        iVarA = i4.i.a(strK, strK3);
                                                        break;
                                                    }
                                                } else {
                                                    mVar3.w(iE3);
                                                }
                                            }
                                            if (iVarA != null) {
                                                break;
                                            }
                                        }
                                        mVar2.x(iE2);
                                        i25 = 8;
                                    }
                                }
                            } else {
                                mVar2.x(iE - 8);
                                i23 = 12;
                                i25 = 8;
                            }
                        }
                        i10 = 1;
                        iVarA = null;
                        break;
                    }
                }
                iVarA = null;
                i10 = 1;
                long j17 = Long.MAX_VALUE;
                int i27 = 0;
                while (i27 < arrayList5.size()) {
                    l4.a.C0268a c0268a = (l4.a.C0268a) arrayList5.get(i27);
                    if (c0268a.f27185a == l4.a.E && (gVarD = b.d(c0268a, c0268aPop.d(l4.a.D), -1L, this.f27251p)) != null) {
                        MediaFormat mediaFormat2 = gVarD.f27266e;
                        l4.a.C0268a c0268aC = c0268a.c(l4.a.F).c(l4.a.G).c(l4.a.H);
                        l4.a.b bVarD2 = c0268aC.d(l4.a.f27167q0);
                        if (bVarD2 != null) {
                            eVar = new b.d(bVarD2);
                        } else {
                            l4.a.b bVarD3 = c0268aC.d(l4.a.f27169r0);
                            if (bVarD3 == null) {
                                throw new b0("Track has no sample table size information");
                            }
                            eVar = new b.e(bVarD3);
                        }
                        int iB4 = eVar.b();
                        if (iB4 == 0) {
                            stack = stack2;
                            c0268aPop = c0268aPop;
                            iVar = iVarA;
                            j10 = j17;
                            arrayList2 = arrayList4;
                            i18 = i27;
                            arrayList = arrayList5;
                            mediaFormat = mediaFormat2;
                            jVar = new j(new long[0], new int[0], 0, new long[0], new int[0]);
                        } else {
                            l4.a.b bVarD4 = c0268aC.d(l4.a.f27171s0);
                            if (bVarD4 == null) {
                                bVarD4 = c0268aC.d(l4.a.f27173t0);
                                z10 = true;
                            } else {
                                z10 = false;
                            }
                            m mVar4 = bVarD4.O0;
                            stack = stack2;
                            m mVar5 = c0268aC.d(l4.a.f27165p0).O0;
                            j10 = j17;
                            m mVar6 = c0268aC.d(l4.a.f27160m0).O0;
                            l4.a.b bVarD5 = c0268aC.d(l4.a.f27162n0);
                            m mVar7 = bVarD5 != null ? bVarD5.O0 : null;
                            arrayList = arrayList5;
                            l4.a.b bVarD6 = c0268aC.d(l4.a.o0);
                            m mVar8 = bVarD6 != null ? bVarD6.O0 : null;
                            b.a aVar = new b.a(mVar5, mVar4, z10);
                            mVar6.w(12);
                            int iQ3 = mVar6.q() - 1;
                            int iQ4 = mVar6.q();
                            int iQ5 = mVar6.q();
                            if (mVar8 != null) {
                                mVar8.w(12);
                                iQ = mVar8.q();
                            } else {
                                iQ = 0;
                            }
                            int iQ6 = -1;
                            if (mVar7 != null) {
                                mVar7.w(12);
                                iQ2 = mVar7.q();
                                if (iQ2 > 0) {
                                    iQ6 = mVar7.q() - 1;
                                } else {
                                    mVar7 = null;
                                }
                            } else {
                                iQ2 = 0;
                            }
                            if (eVar.c()) {
                                mVar = mVar7;
                                if ("audio/raw".equals(mediaFormat2.f9386b) && iQ3 == 0 && iQ == 0 && iQ2 == 0) {
                                    int i28 = aVar.f27187a;
                                    long[] jArr12 = new long[i28];
                                    int[] iArr7 = new int[i28];
                                    while (aVar.a()) {
                                        int i29 = aVar.f27188b;
                                        jArr12[i29] = aVar.f27190d;
                                        iArr7[i29] = aVar.f27189c;
                                    }
                                    int iA = eVar.a();
                                    long j18 = iQ5;
                                    int i30 = 8192 / iA;
                                    int i31 = 0;
                                    for (int i32 = 0; i32 < i28; i32++) {
                                        i31 = (((iArr7[i32] + i30) - 1) / i30) + i31;
                                    }
                                    long[] jArr13 = new long[i31];
                                    int[] iArr8 = new int[i31];
                                    jArr2 = new long[i31];
                                    int[] iArr9 = new int[i31];
                                    int i33 = 0;
                                    int i34 = 0;
                                    int i35 = 0;
                                    int i36 = 0;
                                    while (i33 < i28) {
                                        int i37 = iArr7[i33];
                                        long j19 = jArr12[i33];
                                        int i38 = i35;
                                        int i39 = i33;
                                        int i40 = i38;
                                        long[] jArr14 = jArr2;
                                        int i41 = i37;
                                        int i42 = i28;
                                        int iMax = i34;
                                        while (i41 > 0) {
                                            int iMin = Math.min(i30, i41);
                                            jArr13[i36] = j19;
                                            int i43 = i30;
                                            int i44 = iA * iMin;
                                            iArr8[i36] = i44;
                                            iMax = Math.max(iMax, i44);
                                            jArr14[i36] = ((long) i40) * j18;
                                            iArr9[i36] = i10;
                                            j19 += (long) iArr8[i36];
                                            i40 += iMin;
                                            i41 -= iMin;
                                            i36++;
                                            i30 = i43;
                                            iA = iA;
                                        }
                                        int i45 = i30;
                                        int i46 = i39 + 1;
                                        i34 = iMax;
                                        i35 = i40;
                                        jArr2 = jArr14;
                                        i28 = i42;
                                        i33 = i46;
                                        i30 = i45;
                                    }
                                    arrayList2 = arrayList4;
                                    jArr = jArr13;
                                    iArr2 = iArr8;
                                    iArr = iArr9;
                                    i11 = i34;
                                }
                                jArr3 = gVarD.f27268g;
                                jArr4 = gVarD.f27269h;
                                if (jArr3 == null) {
                                    j15 = gVarD.f27264c;
                                    if (j15 < 1000000 && j15 % 1000000 == 0) {
                                        long j20 = j15 / 1000000;
                                        for (int i47 = 0; i47 < jArr2.length; i47++) {
                                            jArr2[i47] = jArr2[i47] / j20;
                                        }
                                    } else if (j15 < 1000000 || 1000000 % j15 != 0) {
                                        d10 = 1000000 / j15;
                                        for (i22 = 0; i22 < jArr2.length; i22++) {
                                            jArr2[i22] = (long) (jArr2[i22] * d10);
                                        }
                                    } else {
                                        long j21 = 1000000 / j15;
                                        for (int i48 = 0; i48 < jArr2.length; i48++) {
                                            jArr2[i48] = jArr2[i48] * j21;
                                        }
                                    }
                                    jVar2 = new j(jArr, iArr2, i11, jArr2, iArr);
                                } else {
                                    jArr5 = jArr2;
                                    if (jArr3.length == 1) {
                                        c10 = 0;
                                        if (jArr3[0] == 0) {
                                            i21 = 0;
                                            while (i21 < jArr5.length) {
                                                jArr5[i21] = r.m(jArr5[i21] - jArr4[c10], 1000000L, gVarD.f27264c);
                                                i21++;
                                                c10 = 0;
                                            }
                                            jVar2 = new j(jArr, iArr2, i11, jArr5, iArr);
                                        }
                                    }
                                    jArr6 = jArr;
                                    iArr3 = iArr2;
                                    iArr4 = iArr;
                                    i12 = 0;
                                    z11 = false;
                                    i13 = 0;
                                    i14 = 0;
                                    while (i12 < jArr3.length) {
                                        i20 = i12;
                                        z17 = z11;
                                        j14 = jArr4[i20];
                                        if (j14 != -1) {
                                            long jM = r.m(jArr3[i20], gVarD.f27264c, gVarD.f27265d);
                                            iB3 = r.b(jArr5, j14, true, true);
                                            int iB5 = r.b(jArr5, j14 + jM, true, false);
                                            int i49 = (iB5 - iB3) + i13;
                                            if (i14 != iB3) {
                                                z18 = true;
                                            } else {
                                                z18 = false;
                                            }
                                            i13 = i49;
                                            z11 = z17 | z18;
                                            i14 = iB5;
                                        } else {
                                            z11 = z17;
                                        }
                                        i12 = i20 + 1;
                                        iVarA = iVarA;
                                        mediaFormat2 = mediaFormat2;
                                    }
                                    iVar = iVarA;
                                    boolean z20 = z11;
                                    mediaFormat = mediaFormat2;
                                    if (i13 != iB4) {
                                        z12 = true;
                                    } else {
                                        z12 = false;
                                    }
                                    z13 = z20 | z12;
                                    if (z13) {
                                        jArr7 = new long[i13];
                                    } else {
                                        jArr7 = jArr6;
                                    }
                                    if (z13) {
                                        iArr5 = new int[i13];
                                    } else {
                                        iArr5 = iArr3;
                                    }
                                    if (z13) {
                                        i11 = 0;
                                    }
                                    if (z13) {
                                        iArr6 = new int[i13];
                                    } else {
                                        iArr6 = iArr4;
                                    }
                                    jArr8 = new long[i13];
                                    j11 = 0;
                                    i15 = i11;
                                    i16 = 0;
                                    i17 = 0;
                                    while (i16 < jArr3.length) {
                                        long[] jArr15 = jArr3;
                                        z16 = z13;
                                        j12 = jArr4[i16];
                                        j13 = jArr15[i16];
                                        if (j12 != -1) {
                                            jArr11 = jArr8;
                                            long jM2 = r.m(j13, gVarD.f27264c, gVarD.f27265d) + j12;
                                            iB = r.b(jArr5, j12, true, true);
                                            iB2 = r.b(jArr5, jM2, true, false);
                                            if (z16) {
                                                int i50 = iB2 - iB;
                                                System.arraycopy(jArr6, iB, jArr7, i17, i50);
                                                System.arraycopy(iArr3, iB, iArr5, i17, i50);
                                                System.arraycopy(iArr4, iB, iArr6, i17, i50);
                                            }
                                            int i51 = i15;
                                            while (iB < iB2) {
                                                int i52 = iB2;
                                                long[] jArr16 = jArr7;
                                                jArr11[i17] = r.m(j11, 1000000L, gVarD.f27265d) + r.m(jArr5[iB] - j12, 1000000L, gVarD.f27264c);
                                                if (!z16 && iArr5[i17] > i51) {
                                                    i51 = iArr3[iB];
                                                }
                                                i17++;
                                                iB++;
                                                jArr7 = jArr16;
                                                iB2 = i52;
                                            }
                                            i15 = i51;
                                        } else {
                                            jArr11 = jArr8;
                                        }
                                        j11 += j13;
                                        i16++;
                                        jArr7 = jArr7;
                                        z13 = z16;
                                        jArr8 = jArr11;
                                        jArr3 = jArr15;
                                        i27 = i27;
                                    }
                                    jArr9 = jArr7;
                                    i18 = i27;
                                    jArr10 = jArr8;
                                    z14 = false;
                                    for (i19 = 0; i19 < iArr6.length && !z14; i19++) {
                                        if ((iArr6[i19] & 1) != 0) {
                                            z15 = true;
                                        } else {
                                            z15 = false;
                                        }
                                        z14 |= z15;
                                    }
                                    if (z14) {
                                        throw new b0("The edited sample sequence does not contain a sync sample.");
                                    }
                                    jVar = new j(jArr9, iArr5, i15, jArr10, iArr6);
                                }
                                iVar = iVarA;
                                i18 = i27;
                                mediaFormat = mediaFormat2;
                                jVar = jVar2;
                            } else {
                                mVar = mVar7;
                            }
                            long[] jArr17 = new long[iB4];
                            int[] iArr10 = new int[iB4];
                            long[] jArr18 = new long[iB4];
                            int[] iArr11 = new int[iB4];
                            m mVar9 = mVar8;
                            b.InterfaceC0269b interfaceC0269b = eVar;
                            int i53 = iQ;
                            int iQ7 = iQ6;
                            int i54 = iQ2;
                            long j22 = 0;
                            long j23 = 0;
                            int i55 = 0;
                            int iQ8 = 0;
                            int iE6 = 0;
                            int i56 = 0;
                            int i57 = 0;
                            while (i56 < iB4) {
                                while (i57 == 0) {
                                    a1.h.f(aVar.a());
                                    j22 = aVar.f27190d;
                                    i57 = aVar.f27189c;
                                    arrayList4 = arrayList4;
                                }
                                ArrayList arrayList6 = arrayList4;
                                if (mVar9 != null) {
                                    while (iQ8 == 0 && i53 > 0) {
                                        iQ8 = mVar9.q();
                                        iE6 = mVar9.e();
                                        i53--;
                                    }
                                    iQ8--;
                                }
                                int i58 = iE6;
                                jArr17[i56] = j22;
                                int i59 = i57;
                                int iA2 = interfaceC0269b.a();
                                iArr10[i56] = iA2;
                                if (iA2 <= i55) {
                                    iA2 = i55;
                                }
                                b.a aVar2 = aVar;
                                jArr18[i56] = j23 + ((long) i58);
                                iArr11[i56] = mVar == null ? 1 : 0;
                                if (i56 == iQ7) {
                                    iArr11[i56] = i10;
                                    i54--;
                                    if (i54 > 0) {
                                        iQ7 = mVar.q() - 1;
                                    }
                                }
                                j23 += (long) iQ5;
                                iQ4--;
                                if (iQ4 == 0 && iQ3 > 0) {
                                    iQ3--;
                                    iQ4 = mVar6.q();
                                    iQ5 = mVar6.q();
                                }
                                j22 += (long) iArr10[i56];
                                i56++;
                                i55 = iA2;
                                i57 = i59 - 1;
                                iE6 = i58;
                                arrayList4 = arrayList6;
                                aVar = aVar2;
                            }
                            arrayList2 = arrayList4;
                            a1.h.d(iQ8 == 0);
                            while (i53 > 0) {
                                a1.h.d(mVar9.q() == 0);
                                mVar9.e();
                                i53--;
                            }
                            if (i54 != 0 || iQ4 != 0 || i57 != 0 || iQ3 != 0) {
                                Log.w("AtomParsers", "Inconsistent stbl box for track " + gVarD.f27262a + ": remainingSynchronizationSamples " + i54 + ", remainingSamplesAtTimestampDelta " + iQ4 + ", remainingSamplesInChunk " + i57 + ", remainingTimestampDeltaChanges " + iQ3);
                            }
                            i11 = i55;
                            iArr = iArr11;
                            iArr2 = iArr10;
                            jArr = jArr17;
                            jArr2 = jArr18;
                            jArr3 = gVarD.f27268g;
                            jArr4 = gVarD.f27269h;
                            if (jArr3 == null) {
                                j15 = gVarD.f27264c;
                                if (j15 < 1000000) {
                                    if (j15 < 1000000) {
                                        d10 = 1000000 / j15;
                                        while (i22 < jArr2.length) {
                                            jArr2[i22] = (long) (jArr2[i22] * d10);
                                        }
                                    } else {
                                        d10 = 1000000 / j15;
                                        while (i22 < jArr2.length) {
                                            jArr2[i22] = (long) (jArr2[i22] * d10);
                                        }
                                    }
                                } else if (j15 < 1000000) {
                                    d10 = 1000000 / j15;
                                    while (i22 < jArr2.length) {
                                        jArr2[i22] = (long) (jArr2[i22] * d10);
                                    }
                                } else {
                                    d10 = 1000000 / j15;
                                    while (i22 < jArr2.length) {
                                        jArr2[i22] = (long) (jArr2[i22] * d10);
                                    }
                                }
                                jVar2 = new j(jArr, iArr2, i11, jArr2, iArr);
                            } else {
                                jArr5 = jArr2;
                                if (jArr3.length == 1) {
                                    c10 = 0;
                                    if (jArr3[0] == 0) {
                                        i21 = 0;
                                        while (i21 < jArr5.length) {
                                            jArr5[i21] = r.m(jArr5[i21] - jArr4[c10], 1000000L, gVarD.f27264c);
                                            i21++;
                                            c10 = 0;
                                        }
                                        jVar2 = new j(jArr, iArr2, i11, jArr5, iArr);
                                    }
                                }
                                jArr6 = jArr;
                                iArr3 = iArr2;
                                iArr4 = iArr;
                                i12 = 0;
                                z11 = false;
                                i13 = 0;
                                i14 = 0;
                                while (i12 < jArr3.length) {
                                    i20 = i12;
                                    z17 = z11;
                                    j14 = jArr4[i20];
                                    if (j14 != -1) {
                                        long jM3 = r.m(jArr3[i20], gVarD.f27264c, gVarD.f27265d);
                                        iB3 = r.b(jArr5, j14, true, true);
                                        int iB6 = r.b(jArr5, j14 + jM3, true, false);
                                        int i410 = (iB6 - iB3) + i13;
                                        if (i14 != iB3) {
                                            z18 = true;
                                        } else {
                                            z18 = false;
                                        }
                                        i13 = i410;
                                        z11 = z17 | z18;
                                        i14 = iB6;
                                    } else {
                                        z11 = z17;
                                    }
                                    i12 = i20 + 1;
                                    iVarA = iVarA;
                                    mediaFormat2 = mediaFormat2;
                                }
                                iVar = iVarA;
                                boolean z21 = z11;
                                mediaFormat = mediaFormat2;
                                if (i13 != iB4) {
                                    z12 = true;
                                } else {
                                    z12 = false;
                                }
                                z13 = z21 | z12;
                                if (z13) {
                                    jArr7 = new long[i13];
                                } else {
                                    jArr7 = jArr6;
                                }
                                if (z13) {
                                    iArr5 = new int[i13];
                                } else {
                                    iArr5 = iArr3;
                                }
                                if (z13) {
                                    i11 = 0;
                                }
                                if (z13) {
                                    iArr6 = new int[i13];
                                } else {
                                    iArr6 = iArr4;
                                }
                                jArr8 = new long[i13];
                                j11 = 0;
                                i15 = i11;
                                i16 = 0;
                                i17 = 0;
                                while (i16 < jArr3.length) {
                                    long[] jArr19 = jArr3;
                                    z16 = z13;
                                    j12 = jArr4[i16];
                                    j13 = jArr19[i16];
                                    if (j12 != -1) {
                                        jArr11 = jArr8;
                                        long jM4 = r.m(j13, gVarD.f27264c, gVarD.f27265d) + j12;
                                        iB = r.b(jArr5, j12, true, true);
                                        iB2 = r.b(jArr5, jM4, true, false);
                                        if (z16) {
                                            int i510 = iB2 - iB;
                                            System.arraycopy(jArr6, iB, jArr7, i17, i510);
                                            System.arraycopy(iArr3, iB, iArr5, i17, i510);
                                            System.arraycopy(iArr4, iB, iArr6, i17, i510);
                                        }
                                        int i511 = i15;
                                        while (iB < iB2) {
                                            int i512 = iB2;
                                            long[] jArr110 = jArr7;
                                            jArr11[i17] = r.m(j11, 1000000L, gVarD.f27265d) + r.m(jArr5[iB] - j12, 1000000L, gVarD.f27264c);
                                            if (!z16) {
                                            }
                                            i17++;
                                            iB++;
                                            jArr7 = jArr110;
                                            iB2 = i512;
                                        }
                                        i15 = i511;
                                    } else {
                                        jArr11 = jArr8;
                                    }
                                    j11 += j13;
                                    i16++;
                                    jArr7 = jArr7;
                                    z13 = z16;
                                    jArr8 = jArr11;
                                    jArr3 = jArr19;
                                    i27 = i27;
                                }
                                jArr9 = jArr7;
                                i18 = i27;
                                jArr10 = jArr8;
                                z14 = false;
                                while (i19 < iArr6.length) {
                                    if ((iArr6[i19] & 1) != 0) {
                                        z15 = true;
                                    } else {
                                        z15 = false;
                                    }
                                    z14 |= z15;
                                }
                                if (z14) {
                                    throw new b0("The edited sample sequence does not contain a sync sample.");
                                }
                                jVar = new j(jArr9, iArr5, i15, jArr10, iArr6);
                            }
                            iVar = iVarA;
                            i18 = i27;
                            mediaFormat = mediaFormat2;
                            jVar = jVar2;
                        }
                        if (jVar.f27287a == 0) {
                            iVar2 = iVar;
                            arrayList3 = arrayList2;
                        } else {
                            i4.m mVarK = this.f27249n.k(i18);
                            a aVar3 = new a(gVarD, jVar, mVarK);
                            MediaFormat mediaFormat3 = mediaFormat;
                            MediaFormat mediaFormat4 = new MediaFormat(mediaFormat3.f9385a, mediaFormat3.f9386b, mediaFormat3.f9387c, jVar.f27290d + 30, mediaFormat3.f9389e, mediaFormat3.f9392h, mediaFormat3.f9393i, mediaFormat3.f9395l, mediaFormat3.f9396m, mediaFormat3.f9400q, mediaFormat3.f9401r, mediaFormat3.f9404v, mediaFormat3.f9405w, mediaFormat3.f9390f, mediaFormat3.f9391g, mediaFormat3.j, mediaFormat3.f9394k, mediaFormat3.f9402s, mediaFormat3.f9403t, mediaFormat3.u, mediaFormat3.f9398o, mediaFormat3.f9397n, mediaFormat3.f9399p);
                            iVar2 = iVar;
                            if (iVar != null) {
                                mediaFormat4 = mediaFormat4.c(iVar2.f24263a, iVar2.f24264b);
                            }
                            mVarK.h(mediaFormat4);
                            arrayList3 = arrayList2;
                            arrayList3.add(aVar3);
                            j16 = jVar.f27288b[0];
                            if (j16 < j10) {
                            }
                            long j24 = j16;
                            arrayList4 = arrayList3;
                            iVarA = iVar2;
                            j17 = j24;
                            i27 = i18 + 1;
                            stack2 = stack;
                            arrayList5 = arrayList;
                            c0268aPop = c0268aPop;
                            i10 = 1;
                        }
                    } else {
                        stack = stack2;
                        c0268aPop = c0268aPop;
                        j10 = j17;
                        i18 = i27;
                        arrayList = arrayList5;
                        iVar2 = iVarA;
                        arrayList3 = arrayList4;
                    }
                    j16 = j10;
                    long j25 = j16;
                    arrayList4 = arrayList3;
                    iVarA = iVar2;
                    j17 = j25;
                    i27 = i18 + 1;
                    stack2 = stack;
                    arrayList5 = arrayList;
                    c0268aPop = c0268aPop;
                    i10 = 1;
                }
                this.f27250o = (a[]) arrayList4.toArray(new a[0]);
                this.f27249n.e();
                this.f27249n.d(this);
                stack2.clear();
                this.f27242f = 3;
            } else if (!stack2.isEmpty()) {
                stack2.peek().Q0.add(c0268aPop);
            }
        }
        if (this.f27242f != 3) {
            this.f27242f = 1;
            this.f27245i = 0;
        }
    }
}
