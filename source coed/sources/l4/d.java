package l4;

import android.util.Log;
import android.util.Pair;
import android.util.SparseArray;
import androidx.appcompat.widget.p;
import b5.k;
import b5.m;
import b5.r;
import c4.b0;
import com.huawei.hms.framework.common.NetworkUtil;
import i4.l;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Stack;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public class d implements i4.e {

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public static final int f27211w = r.g("seig");

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final byte[] f27212x = {-94, 57, 79, 82, 90, -101, 79, 20, -94, 68, 108, 66, 124, 100, -115, -12};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f27213b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g f27214c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final SparseArray<a> f27215d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final m f27216e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final m f27217f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final m f27218g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final m f27219h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final byte[] f27220i;
    public final Stack<l4.a.C0268a> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f27221k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f27222l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f27223m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f27224n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public m f27225o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f27226p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public a f27227q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f27228r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f27229s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f27230t;
    public i4.f u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f27231v;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final i f27232a = new i();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final i4.m f27233b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public g f27234c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public c f27235d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f27236e;

        public a(i4.m mVar) {
            this.f27233b = mVar;
        }

        public final void a() {
            i iVar = this.f27232a;
            iVar.f27276d = 0;
            iVar.f27286o = 0L;
            iVar.f27281i = false;
            iVar.f27284m = false;
            iVar.f27285n = null;
            this.f27236e = 0;
        }
    }

    public d() {
        this(0, null);
    }

    public d(int i10, g gVar) {
        this.f27214c = gVar;
        this.f27213b = i10 | (gVar != null ? 4 : 0);
        this.f27219h = new m(16);
        this.f27216e = new m(k.f4503a);
        this.f27217f = new m(4);
        this.f27218g = new m(1);
        this.f27220i = new byte[16];
        this.j = new Stack<>();
        this.f27215d = new SparseArray<>();
        this.f27221k = 0;
        this.f27224n = 0;
    }

    public static h4.a.C0238a a(List<l4.a.b> list) {
        int size = list.size();
        h4.a.C0238a c0238a = null;
        for (int i10 = 0; i10 < size; i10++) {
            l4.a.b bVar = list.get(i10);
            if (bVar.f27185a == l4.a.V) {
                if (c0238a == null) {
                    c0238a = new h4.a.C0238a();
                }
                byte[] bArr = bVar.O0.f4523a;
                Pair pairP = cd.f.p(bArr);
                if ((pairP == null ? null : (UUID) pairP.first) == null) {
                    Log.w("FragmentedMp4Extractor", "Skipped pssh atom (failed to extract uuid)");
                } else {
                    Pair pairP2 = cd.f.p(bArr);
                    c0238a.f23827a.put(pairP2 == null ? null : (UUID) pairP2.first, new h4.a.b("video/mp4", bArr));
                }
            }
        }
        return c0238a;
    }

    public static void c(m mVar, int i10, i iVar) throws b0 {
        mVar.w(i10 + 8);
        int iE = mVar.e();
        int i11 = l4.a.f27138b;
        if ((iE & 1) != 0) {
            throw new b0("Overriding TrackEncryptionBox parameters is unsupported.");
        }
        boolean z10 = (iE & 2) != 0;
        int iQ = mVar.q();
        if (iQ != iVar.f27276d) {
            StringBuilder sbB = p.b(iQ, "Length mismatch: ", ", ");
            sbB.append(iVar.f27276d);
            throw new b0(sbB.toString());
        }
        Arrays.fill(iVar.j, 0, iQ, z10);
        int iA = mVar.a();
        m mVar2 = iVar.f27283l;
        if (mVar2 == null || mVar2.f4525c < iA) {
            iVar.f27283l = new m(iA);
        }
        iVar.f27282k = iA;
        iVar.f27281i = true;
        iVar.f27284m = true;
        mVar.c(0, iVar.f27283l.f4523a, iA);
        iVar.f27283l.w(0);
        iVar.f27284m = false;
    }

    @Override // i4.e
    public final void b() {
        SparseArray<a> sparseArray = this.f27215d;
        int size = sparseArray.size();
        for (int i10 = 0; i10 < size; i10++) {
            sparseArray.valueAt(i10).a();
        }
        this.j.clear();
        this.f27221k = 0;
        this.f27224n = 0;
    }

    /* JADX WARN: Code duplicated, block: B:257:0x051d  */
    public final void d(long j) throws b0 {
        g gVarD;
        ArrayList arrayList;
        int i10;
        while (true) {
            Stack<l4.a.C0268a> stack = this.j;
            if (stack.isEmpty() || stack.peek().O0 != j) {
                break;
            }
            l4.a.C0268a c0268aPop = stack.pop();
            int i11 = c0268aPop.f27185a;
            ArrayList arrayList2 = c0268aPop.P0;
            ArrayList arrayList3 = c0268aPop.Q0;
            int i12 = l4.a.C;
            int i13 = 1;
            SparseArray<a> sparseArray = this.f27215d;
            if (i11 == i12) {
                if (!(this.f27214c == null)) {
                    throw new IllegalStateException("Unexpected moov box.");
                }
                h4.a.C0238a c0238aA = a(arrayList2);
                if (c0238aA != null) {
                    this.u.f(c0238aA);
                }
                l4.a.C0268a c0268aC = c0268aPop.c(l4.a.N);
                SparseArray sparseArray2 = new SparseArray();
                int size = c0268aC.P0.size();
                long jO = -1;
                int i14 = 0;
                while (i14 < size) {
                    l4.a.b bVar = (l4.a.b) c0268aC.P0.get(i14);
                    int i15 = bVar.f27185a;
                    m mVar = bVar.O0;
                    if (i15 == l4.a.f27183z) {
                        mVar.w(12);
                        Pair pairCreate = Pair.create(Integer.valueOf(mVar.e()), new c(mVar.q() - i13, mVar.q(), mVar.q(), mVar.e()));
                        sparseArray2.put(((Integer) pairCreate.first).intValue(), pairCreate.second);
                    } else if (i15 == l4.a.O) {
                        mVar.w(8);
                        jO = l4.a.b(mVar.e()) == 0 ? mVar.o() : mVar.r();
                    }
                    i14++;
                    i13 = 1;
                }
                SparseArray sparseArray3 = new SparseArray();
                int size2 = arrayList3.size();
                for (int i16 = 0; i16 < size2; i16++) {
                    l4.a.C0268a c0268a = (l4.a.C0268a) arrayList3.get(i16);
                    if (c0268a.f27185a == l4.a.E && (gVarD = b.d(c0268a, c0268aPop.d(l4.a.D), jO, false)) != null) {
                        sparseArray3.put(gVarD.f27262a, gVarD);
                    }
                }
                int size3 = sparseArray3.size();
                if (sparseArray.size() == 0) {
                    for (int i17 = 0; i17 < size3; i17++) {
                        sparseArray.put(((g) sparseArray3.valueAt(i17)).f27262a, new a(this.u.k(i17)));
                    }
                    this.u.e();
                } else {
                    a1.h.f(sparseArray.size() == size3);
                }
                for (int i18 = 0; i18 < size3; i18++) {
                    g gVar = (g) sparseArray3.valueAt(i18);
                    a aVar = sparseArray.get(gVar.f27262a);
                    c cVar = (c) sparseArray2.get(gVar.f27262a);
                    aVar.getClass();
                    aVar.f27234c = gVar;
                    cVar.getClass();
                    aVar.f27235d = cVar;
                    aVar.f27233b.h(gVar.f27266e);
                    aVar.a();
                }
            } else if (i11 == l4.a.L) {
                int size4 = arrayList3.size();
                int i19 = 0;
                while (i19 < size4) {
                    l4.a.C0268a c0268a2 = (l4.a.C0268a) arrayList3.get(i19);
                    if (c0268a2.f27185a == l4.a.M) {
                        int i20 = l4.a.A;
                        ArrayList arrayList4 = c0268a2.Q0;
                        ArrayList arrayList5 = c0268a2.P0;
                        int size5 = arrayList5.size();
                        int i21 = 0;
                        for (int i22 = 0; i22 < size5; i22++) {
                            if (((l4.a.b) arrayList5.get(i22)).f27185a == i20) {
                                i21++;
                            }
                        }
                        int size6 = arrayList4.size();
                        for (int i23 = 0; i23 < size6; i23++) {
                            if (((l4.a.C0268a) arrayList4.get(i23)).f27185a == i20) {
                                i21++;
                            }
                        }
                        if (i21 != 1) {
                            throw new b0("Trun count in traf != 1 (unsupported).");
                        }
                        m mVar2 = c0268a2.d(l4.a.f27181y).O0;
                        mVar2.w(8);
                        int iE = mVar2.e();
                        int iE2 = mVar2.e();
                        int i24 = this.f27213b;
                        if ((i24 & 4) != 0) {
                            iE2 = 0;
                        }
                        a aVar2 = sparseArray.get(iE2);
                        if (aVar2 == null) {
                            aVar2 = null;
                            size4 = size4;
                        } else {
                            i iVar = aVar2.f27232a;
                            if ((iE & 1) != 0) {
                                long jR = mVar2.r();
                                iVar.f27274b = jR;
                                iVar.f27275c = jR;
                            }
                            c cVar2 = aVar2.f27235d;
                            iVar.f27273a = new c((iE & 2) != 0 ? mVar2.q() - 1 : cVar2.f27207a, (iE & 8) != 0 ? mVar2.q() : cVar2.f27208b, (iE & 16) != 0 ? mVar2.q() : cVar2.f27209c, (iE & 32) != 0 ? mVar2.q() : cVar2.f27210d);
                        }
                        if (aVar2 != null) {
                            i iVar2 = aVar2.f27232a;
                            long jR2 = iVar2.f27286o;
                            aVar2.a();
                            int i25 = l4.a.f27179x;
                            if (c0268a2.d(i25) != null && (i24 & 2) == 0) {
                                m mVar3 = c0268a2.d(i25).O0;
                                mVar3.w(8);
                                jR2 = l4.a.b(mVar3.e()) == 1 ? mVar3.r() : mVar3.o();
                            }
                            m mVar4 = c0268a2.d(l4.a.A).O0;
                            mVar4.w(8);
                            int iE3 = mVar4.e();
                            g gVar2 = aVar2.f27234c;
                            c cVar3 = iVar2.f27273a;
                            long j10 = jR2;
                            int iQ = mVar4.q();
                            if ((iE3 & 1) != 0) {
                                iVar2.f27274b += (long) mVar4.e();
                            }
                            boolean z10 = (iE3 & 4) != 0;
                            int iQ2 = cVar3.f27210d;
                            if (z10) {
                                iQ2 = mVar4.q();
                            }
                            boolean z11 = z10;
                            boolean z12 = (iE3 & 256) != 0;
                            boolean z13 = (iE3 & 512) != 0;
                            boolean z14 = (iE3 & 1024) != 0;
                            boolean z15 = (iE3 & 2048) != 0;
                            boolean z16 = z14;
                            long[] jArr = gVar2.f27268g;
                            int i26 = iQ2;
                            long jM = (jArr != null && jArr.length == 1 && jArr[0] == 0) ? r.m(gVar2.f27269h[0], 1000L, gVar2.f27264c) : 0L;
                            iVar2.f27276d = iQ;
                            long j11 = jM;
                            int[] iArr = iVar2.f27277e;
                            if (iArr == null || iArr.length < iQ) {
                                int i27 = (iQ * 125) / 100;
                                iVar2.f27277e = new int[i27];
                                iVar2.f27278f = new int[i27];
                                iVar2.f27279g = new long[i27];
                                iVar2.f27280h = new boolean[i27];
                                iVar2.j = new boolean[i27];
                            }
                            int[] iArr2 = iVar2.f27277e;
                            int[] iArr3 = iVar2.f27278f;
                            long[] jArr2 = iVar2.f27279g;
                            boolean[] zArr = iVar2.f27280h;
                            long j12 = gVar2.f27264c;
                            boolean z17 = gVar2.f27263b == g.j && (i24 & 1) != 0;
                            long j13 = j10;
                            int i28 = 0;
                            while (i28 < iQ) {
                                int iQ3 = z12 ? mVar4.q() : cVar3.f27208b;
                                int iQ4 = z13 ? mVar4.q() : cVar3.f27209c;
                                int iE4 = (i28 == 0 && z11) ? i26 : z16 ? mVar4.e() : cVar3.f27210d;
                                if (z15) {
                                    iArr3[i28] = (int) (((long) (mVar4.e() * 1000)) / j12);
                                } else {
                                    iArr3[i28] = 0;
                                }
                                long j14 = j13;
                                jArr2[i28] = r.m(j13, 1000L, j12) - j11;
                                iArr2[i28] = iQ4;
                                zArr[i28] = ((iE4 >> 16) & 1) == 0 && (!z17 || i28 == 0);
                                i28++;
                                j13 = j14 + ((long) iQ3);
                                arrayList3 = arrayList3;
                                iQ = iQ;
                                z17 = z17;
                            }
                            arrayList = arrayList3;
                            iVar2.f27286o = j13;
                            l4.a.b bVarD = c0268a2.d(l4.a.f27143d0);
                            if (bVarD != null) {
                                h hVar = aVar2.f27234c.f27267f[iVar2.f27273a.f27207a];
                                m mVar5 = bVarD.O0;
                                int i29 = hVar.f27271a;
                                mVar5.w(8);
                                if ((mVar5.e() & 1) == 1) {
                                    mVar5.x(8);
                                }
                                int iN = mVar5.n();
                                int iQ5 = mVar5.q();
                                if (iQ5 != iVar2.f27276d) {
                                    StringBuilder sbB = p.b(iQ5, "Length mismatch: ", ", ");
                                    sbB.append(iVar2.f27276d);
                                    throw new b0(sbB.toString());
                                }
                                if (iN == 0) {
                                    boolean[] zArr2 = iVar2.j;
                                    i10 = 0;
                                    for (int i30 = 0; i30 < iQ5; i30++) {
                                        int iN2 = mVar5.n();
                                        i10 += iN2;
                                        zArr2[i30] = iN2 > i29;
                                    }
                                } else {
                                    i10 = iN * iQ5;
                                    Arrays.fill(iVar2.j, 0, iQ5, iN > i29);
                                }
                                m mVar6 = iVar2.f27283l;
                                if (mVar6 == null || mVar6.f4525c < i10) {
                                    iVar2.f27283l = new m(i10);
                                }
                                iVar2.f27282k = i10;
                                iVar2.f27281i = true;
                                iVar2.f27284m = true;
                            }
                            l4.a.b bVarD2 = c0268a2.d(l4.a.f27145e0);
                            if (bVarD2 != null) {
                                m mVar7 = bVarD2.O0;
                                mVar7.w(8);
                                int iE5 = mVar7.e();
                                if ((iE5 & 1) == 1) {
                                    mVar7.x(8);
                                }
                                int iQ6 = mVar7.q();
                                if (iQ6 != 1) {
                                    throw new b0(androidx.appcompat.view.menu.r.f(iQ6, "Unexpected saio entry count: "));
                                }
                                iVar2.f27275c += l4.a.b(iE5) == 0 ? mVar7.o() : mVar7.r();
                            }
                            l4.a.b bVarD3 = c0268a2.d(l4.a.f27153i0);
                            if (bVarD3 != null) {
                                c(bVarD3.O0, 0, iVar2);
                            }
                            l4.a.b bVarD4 = c0268a2.d(l4.a.f27147f0);
                            l4.a.b bVarD5 = c0268a2.d(l4.a.f27149g0);
                            if (bVarD4 != null && bVarD5 != null) {
                                m mVar8 = bVarD4.O0;
                                m mVar9 = bVarD5.O0;
                                mVar8.w(8);
                                int iE6 = mVar8.e();
                                int iE7 = mVar8.e();
                                int i31 = f27211w;
                                if (iE7 == i31) {
                                    if (l4.a.b(iE6) == 1) {
                                        mVar8.x(4);
                                    }
                                    if (mVar8.e() != 1) {
                                        throw new b0("Entry count in sbgp != 1 (unsupported).");
                                    }
                                    mVar9.w(8);
                                    int iE8 = mVar9.e();
                                    if (mVar9.e() == i31) {
                                        int iB = l4.a.b(iE8);
                                        if (iB == 1) {
                                            if (mVar9.o() == 0) {
                                                throw new b0("Variable length decription in sgpd found (unsupported)");
                                            }
                                        } else if (iB >= 2) {
                                            mVar9.x(4);
                                        }
                                        if (mVar9.o() != 1) {
                                            throw new b0("Entry count in sgpd != 1 (unsupported).");
                                        }
                                        mVar9.x(2);
                                        if (mVar9.n() == 1) {
                                            int iN3 = mVar9.n();
                                            byte[] bArr = new byte[16];
                                            mVar9.c(0, bArr, 16);
                                            iVar2.f27281i = true;
                                            iVar2.f27285n = new h(iN3, bArr);
                                        }
                                    }
                                }
                            }
                            int size7 = arrayList5.size();
                            for (int i32 = 0; i32 < size7; i32++) {
                                l4.a.b bVar2 = (l4.a.b) arrayList5.get(i32);
                                if (bVar2.f27185a == l4.a.f27151h0) {
                                    m mVar10 = bVar2.O0;
                                    mVar10.w(8);
                                    byte[] bArr2 = this.f27220i;
                                    mVar10.c(0, bArr2, 16);
                                    if (Arrays.equals(bArr2, f27212x)) {
                                        c(mVar10, 16, iVar2);
                                    }
                                }
                            }
                        }
                        i19++;
                        arrayList3 = arrayList;
                        size4 = size4;
                        arrayList2 = arrayList2;
                    } else {
                        size4 = size4;
                    }
                    arrayList = arrayList3;
                    i19++;
                    arrayList3 = arrayList;
                    size4 = size4;
                    arrayList2 = arrayList2;
                }
                h4.a.C0238a c0238aA2 = a(arrayList2);
                if (c0238aA2 != null) {
                    this.u.f(c0238aA2);
                }
            } else if (!stack.isEmpty()) {
                stack.peek().Q0.add(c0268aPop);
            }
        }
        this.f27221k = 0;
        this.f27224n = 0;
    }

    @Override // i4.e
    public final boolean e(i4.b bVar) throws InterruptedException, IOException {
        return f.a(bVar, true);
    }

    @Override // i4.e
    public final void f(i4.f fVar) {
        this.u = fVar;
        g gVar = this.f27214c;
        if (gVar != null) {
            i4.m mVarK = fVar.k(0);
            a aVar = new a(mVarK);
            c cVar = new c(0, 0, 0, 0);
            aVar.f27234c = gVar;
            aVar.f27235d = cVar;
            mVarK.h(gVar.f27266e);
            aVar.a();
            this.f27215d.put(0, aVar);
            this.u.e();
        }
    }

    @Override // i4.e
    public final int g(i4.b bVar, i4.j jVar) throws InterruptedException, IOException {
        char c10;
        byte[] bArr;
        int i10;
        long jR;
        long jR2;
        while (true) {
            int i11 = this.f27221k;
            Stack<l4.a.C0268a> stack = this.j;
            SparseArray<a> sparseArray = this.f27215d;
            if (i11 != 0) {
                int i12 = 4;
                if (i11 != 1) {
                    long j = Long.MAX_VALUE;
                    if (i11 != 2) {
                        if (i11 == 3) {
                            if (this.f27227q == null) {
                                int size = sparseArray.size();
                                a aVar = null;
                                for (int i13 = 0; i13 < size; i13++) {
                                    a aVarValueAt = sparseArray.valueAt(i13);
                                    int i14 = aVarValueAt.f27236e;
                                    i iVar = aVarValueAt.f27232a;
                                    if (i14 != iVar.f27276d) {
                                        long j10 = iVar.f27274b;
                                        if (j10 < j) {
                                            j = j10;
                                            aVar = aVarValueAt;
                                        }
                                    }
                                }
                                c10 = 2;
                                this.f27227q = aVar;
                                if (aVar == null) {
                                    int i15 = (int) (this.f27226p - bVar.f24215c);
                                    if (i15 < 0) {
                                        throw new b0("Offset to end of mdat was negative.");
                                    }
                                    bVar.f(i15);
                                    this.f27221k = 0;
                                    this.f27224n = 0;
                                } else {
                                    int i16 = (int) (aVar.f27232a.f27274b - bVar.f24215c);
                                    if (i16 < 0) {
                                        Log.w("FragmentedMp4Extractor", "Ignoring negative offset to sample data.");
                                        i16 = 0;
                                    }
                                    bVar.f(i16);
                                }
                            } else {
                                c10 = 2;
                            }
                            a aVar2 = this.f27227q;
                            i iVar2 = aVar2.f27232a;
                            int[] iArr = iVar2.f27277e;
                            int i17 = aVar2.f27236e;
                            this.f27228r = iArr[i17];
                            if (iVar2.f27281i) {
                                m mVar = iVar2.f27283l;
                                int i18 = iVar2.f27273a.f27207a;
                                h hVar = iVar2.f27285n;
                                if (hVar == null) {
                                    hVar = aVar2.f27234c.f27267f[i18];
                                }
                                int i19 = hVar.f27271a;
                                boolean z10 = iVar2.j[i17];
                                m mVar2 = this.f27218g;
                                mVar2.f4523a[0] = (byte) ((z10 ? 128 : 0) | i19);
                                mVar2.w(0);
                                i4.m mVar3 = aVar2.f27233b;
                                mVar3.i(1, mVar2);
                                mVar3.i(i19, mVar);
                                if (z10) {
                                    int iS = mVar.s();
                                    mVar.x(-2);
                                    int i20 = (iS * 6) + 2;
                                    mVar3.i(i20, mVar);
                                    i10 = i19 + 1 + i20;
                                } else {
                                    i10 = i19 + 1;
                                }
                                this.f27229s = i10;
                                this.f27228r += i10;
                            } else {
                                this.f27229s = 0;
                            }
                            this.f27221k = 4;
                            this.f27230t = 0;
                        } else {
                            c10 = 2;
                        }
                        a aVar3 = this.f27227q;
                        i iVar3 = aVar3.f27232a;
                        g gVar = aVar3.f27234c;
                        i4.m mVar4 = aVar3.f27233b;
                        int i21 = aVar3.f27236e;
                        int i22 = gVar.f27270i;
                        if (i22 == -1) {
                            while (true) {
                                int i23 = this.f27229s;
                                int i24 = this.f27228r;
                                if (i23 >= i24) {
                                    break;
                                }
                                this.f27229s += mVar4.j(bVar, i24 - i23, false);
                            }
                        } else {
                            m mVar5 = this.f27217f;
                            byte[] bArr2 = mVar5.f4523a;
                            bArr2[0] = 0;
                            bArr2[1] = 0;
                            bArr2[c10] = 0;
                            int i25 = 4 - i22;
                            while (this.f27229s < this.f27228r) {
                                int i26 = this.f27230t;
                                if (i26 == 0) {
                                    bVar.e(mVar5.f4523a, i25, i22, false);
                                    mVar5.w(0);
                                    this.f27230t = mVar5.q();
                                    m mVar6 = this.f27216e;
                                    mVar6.w(0);
                                    mVar4.i(4, mVar6);
                                    this.f27229s += 4;
                                    this.f27228r += i25;
                                } else {
                                    int iJ = mVar4.j(bVar, i26, false);
                                    this.f27229s += iJ;
                                    this.f27230t -= iJ;
                                }
                            }
                        }
                        long j11 = (iVar3.f27279g[i21] + ((long) iVar3.f27278f[i21])) * 1000;
                        boolean z11 = iVar3.f27281i;
                        int i27 = (z11 ? 2 : 0) | (iVar3.f27280h[i21] ? 1 : 0);
                        int i28 = iVar3.f27273a.f27207a;
                        if (z11) {
                            h hVar2 = iVar3.f27285n;
                            if (hVar2 == null) {
                                hVar2 = gVar.f27267f[i28];
                            }
                            bArr = hVar2.f27272b;
                        } else {
                            bArr = null;
                        }
                        mVar4.g(j11, i27, this.f27228r, 0, bArr);
                        a aVar4 = this.f27227q;
                        int i29 = aVar4.f27236e + 1;
                        aVar4.f27236e = i29;
                        if (i29 == iVar3.f27276d) {
                            this.f27227q = null;
                        }
                        this.f27221k = 3;
                        return 0;
                    }
                    int size2 = sparseArray.size();
                    a aVarValueAt2 = null;
                    for (int i30 = 0; i30 < size2; i30++) {
                        i iVar4 = sparseArray.valueAt(i30).f27232a;
                        if (iVar4.f27284m) {
                            long j12 = iVar4.f27275c;
                            if (j12 < j) {
                                aVarValueAt2 = sparseArray.valueAt(i30);
                                j = j12;
                            }
                        }
                    }
                    if (aVarValueAt2 == null) {
                        this.f27221k = 3;
                    } else {
                        int i31 = (int) (j - bVar.f24215c);
                        if (i31 < 0) {
                            throw new b0("Offset to encryption data was negative.");
                        }
                        bVar.f(i31);
                        i iVar5 = aVarValueAt2.f27232a;
                        bVar.e(iVar5.f27283l.f4523a, 0, iVar5.f27282k, false);
                        iVar5.f27283l.w(0);
                        iVar5.f27284m = false;
                    }
                } else {
                    int i32 = ((int) this.f27223m) - this.f27224n;
                    m mVar7 = this.f27225o;
                    if (mVar7 != null) {
                        bVar.e(mVar7.f4523a, 8, i32, false);
                        int i33 = this.f27222l;
                        m mVar8 = this.f27225o;
                        l4.a.b bVar2 = new l4.a.b(i33, mVar8);
                        long j13 = bVar.f24215c;
                        if (!stack.isEmpty()) {
                            stack.peek().P0.add(bVar2);
                        } else if (i33 == l4.a.B) {
                            mVar8.w(8);
                            int iB = l4.a.b(mVar8.e());
                            mVar8.x(4);
                            long jO = mVar8.o();
                            if (iB == 0) {
                                jR = mVar8.o();
                                jR2 = mVar8.o();
                            } else {
                                jR = mVar8.r();
                                jR2 = mVar8.r();
                            }
                            long j14 = jR2 + j13;
                            long j15 = jR;
                            mVar8.x(2);
                            int iS2 = mVar8.s();
                            int[] iArr2 = new int[iS2];
                            long[] jArr = new long[iS2];
                            long[] jArr2 = new long[iS2];
                            long[] jArr3 = new long[iS2];
                            long jM = r.m(j15, 1000000L, jO);
                            long j16 = j15;
                            int i34 = 0;
                            while (i34 < iS2) {
                                int iE = mVar8.e();
                                if ((iE & Integer.MIN_VALUE) != 0) {
                                    throw new b0("Unhandled indirect reference");
                                }
                                long jO2 = mVar8.o();
                                iArr2[i34] = iE & NetworkUtil.UNAVAILABLE;
                                jArr[i34] = j14;
                                jArr3[i34] = jM;
                                long j17 = j16 + jO2;
                                int i35 = i34;
                                long jM2 = r.m(j17, 1000000L, jO);
                                jArr2[i35] = jM2 - jArr3[i35];
                                mVar8.x(i12);
                                j14 += (long) iArr2[i35];
                                jM = jM2;
                                i12 = 4;
                                j16 = j17;
                                i34 = i35 + 1;
                            }
                            this.u.d(new i4.a(iArr2, jArr, jArr2, jArr3));
                            this.f27231v = true;
                        }
                    } else {
                        bVar.f(i32);
                    }
                    d(bVar.f24215c);
                }
            } else {
                int i36 = this.f27224n;
                m mVar9 = this.f27219h;
                if (i36 == 0) {
                    if (!bVar.e(mVar9.f4523a, 0, 8, true)) {
                        return -1;
                    }
                    this.f27224n = 8;
                    mVar9.w(0);
                    this.f27223m = mVar9.o();
                    this.f27222l = mVar9.e();
                }
                if (this.f27223m == 1) {
                    bVar.e(mVar9.f4523a, 8, 8, false);
                    this.f27224n += 8;
                    this.f27223m = mVar9.r();
                }
                long j18 = this.f27223m;
                long j19 = this.f27224n;
                if (j18 < j19) {
                    throw new b0("Atom size less than header length (unsupported).");
                }
                long j20 = bVar.f24215c - j19;
                if (this.f27222l == l4.a.L) {
                    int size3 = sparseArray.size();
                    for (int i37 = 0; i37 < size3; i37++) {
                        i iVar6 = sparseArray.valueAt(i37).f27232a;
                        iVar6.f27275c = j20;
                        iVar6.f27274b = j20;
                    }
                }
                int i38 = this.f27222l;
                if (i38 == l4.a.f27152i) {
                    this.f27227q = null;
                    this.f27226p = j20 + this.f27223m;
                    if (!this.f27231v) {
                        this.u.d(l.f24286a);
                        this.f27231v = true;
                    }
                    this.f27221k = 2;
                } else if (i38 == l4.a.C || i38 == l4.a.E || i38 == l4.a.F || i38 == l4.a.G || i38 == l4.a.H || i38 == l4.a.L || i38 == l4.a.M || i38 == l4.a.N || i38 == l4.a.Q) {
                    long j21 = (bVar.f24215c + this.f27223m) - 8;
                    stack.add(new l4.a.C0268a(this.f27222l, j21));
                    if (this.f27223m == this.f27224n) {
                        d(j21);
                    } else {
                        this.f27221k = 0;
                        this.f27224n = 0;
                    }
                } else if (i38 == l4.a.T || i38 == l4.a.S || i38 == l4.a.D || i38 == l4.a.B || i38 == l4.a.U || i38 == l4.a.f27179x || i38 == l4.a.f27181y || i38 == l4.a.P || i38 == l4.a.f27183z || i38 == l4.a.A || i38 == l4.a.V || i38 == l4.a.f27143d0 || i38 == l4.a.f27145e0 || i38 == l4.a.f27153i0 || i38 == l4.a.f27147f0 || i38 == l4.a.f27149g0 || i38 == l4.a.f27151h0 || i38 == l4.a.R || i38 == l4.a.O || i38 == l4.a.F0) {
                    if (this.f27224n != 8) {
                        throw new b0("Leaf atom defines extended atom size (unsupported).");
                    }
                    long j22 = this.f27223m;
                    if (j22 > 2147483647L) {
                        throw new b0("Leaf atom with length > 2147483647 (unsupported).");
                    }
                    m mVar10 = new m((int) j22);
                    this.f27225o = mVar10;
                    System.arraycopy(mVar9.f4523a, 0, mVar10.f4523a, 0, 8);
                    this.f27221k = 1;
                } else {
                    if (this.f27223m > 2147483647L) {
                        throw new b0("Skipping atom with length > 2147483647 (unsupported).");
                    }
                    this.f27225o = null;
                    this.f27221k = 1;
                }
            }
        }
    }
}
