package s5;

import android.util.Pair;
import android.util.SparseArray;
import c5.c1;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.drm.DrmInitData;
import com.google.android.exoplayer2.metadata.emsg.EventMessage;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import com.unity3d.services.core.device.MimeTypes;
import d7.g0;
import d7.j0;
import d7.p;
import d7.t;
import d7.x;
import j$.util.DesugarCollections;
import java.io.IOException;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.UUID;
import l5.q;
import l5.u;
import l5.w;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class d implements l5.h {
    public static final byte[] I = {-94, 57, 79, 82, 90, -101, 79, 20, -94, 68, 108, 66, 124, 100, -115, -12};
    public static final Format J;
    public int A;
    public int B;
    public int C;
    public boolean D;
    public boolean H;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f32437a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j f32438b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List<Format> f32439c;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final byte[] f32444h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final x f32445i;
    public final g0 j;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final w f32450o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f32451p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f32452q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f32453r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f32454s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public x f32455t;
    public long u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f32456v;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public b f32460z;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final a6.b f32446k = new a6.b();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final x f32447l = new x(16);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final x f32441e = new x(t.f21552a);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final x f32442f = new x(5);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final x f32443g = new x();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayDeque<s5.a.C0336a> f32448m = new ArrayDeque<>();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ArrayDeque<a> f32449n = new ArrayDeque<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final SparseArray<b> f32440d = new SparseArray<>();

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public long f32458x = -9223372036854775807L;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public long f32457w = -9223372036854775807L;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public long f32459y = -9223372036854775807L;
    public l5.j E = l5.j.Z8;
    public w[] F = new w[0];
    public w[] G = new w[0];

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f32461a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f32462b;

        public a(int i10, long j) {
            this.f32461a = j;
            this.f32462b = i10;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final w f32463a;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public m f32466d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public c f32467e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f32468f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f32469g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f32470h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f32471i;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public boolean f32473l;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final l f32464b = new l();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final x f32465c = new x();
        public final x j = new x(1);

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final x f32472k = new x();

        public b(w wVar, m mVar, c cVar) {
            this.f32463a = wVar;
            this.f32466d = mVar;
            this.f32467e = cVar;
            this.f32466d = mVar;
            this.f32467e = cVar;
            wVar.b(mVar.f32542a.f32515f);
            d();
        }

        public final k a() {
            if (this.f32473l) {
                l lVar = this.f32464b;
                c cVar = lVar.f32525a;
                int i10 = j0.f21513a;
                int i11 = cVar.f32433a;
                k kVar = lVar.f32537n;
                if (kVar == null) {
                    k[] kVarArr = this.f32466d.f32542a.f32519k;
                    kVar = kVarArr == null ? null : kVarArr[i11];
                }
                if (kVar != null && kVar.f32520a) {
                    return kVar;
                }
            }
            return null;
        }

        public final boolean b() {
            this.f32468f++;
            if (!this.f32473l) {
                return false;
            }
            int i10 = this.f32469g + 1;
            this.f32469g = i10;
            int[] iArr = this.f32464b.f32531g;
            int i11 = this.f32470h;
            if (i10 != iArr[i11]) {
                return true;
            }
            this.f32470h = i11 + 1;
            this.f32469g = 0;
            return false;
        }

        public final int c(int i10, int i11) {
            x xVar;
            k kVarA = a();
            if (kVarA == null) {
                return 0;
            }
            int length = kVarA.f32523d;
            l lVar = this.f32464b;
            if (length != 0) {
                xVar = lVar.f32538o;
            } else {
                byte[] bArr = kVarA.f32524e;
                int i12 = j0.f21513a;
                int length2 = bArr.length;
                x xVar2 = this.f32472k;
                xVar2.y(length2, bArr);
                length = bArr.length;
                xVar = xVar2;
            }
            boolean z10 = lVar.f32535l && lVar.f32536m[this.f32468f];
            boolean z11 = z10 || i11 != 0;
            x xVar3 = this.j;
            xVar3.f21581a[0] = (byte) ((z11 ? 128 : 0) | length);
            xVar3.A(0);
            w wVar = this.f32463a;
            wVar.c(1, xVar3);
            wVar.c(length, xVar);
            if (!z11) {
                return length + 1;
            }
            x xVar4 = this.f32465c;
            if (!z10) {
                xVar4.x(8);
                byte[] bArr2 = xVar4.f21581a;
                bArr2[0] = 0;
                bArr2[1] = 1;
                bArr2[2] = (byte) 0;
                bArr2[3] = (byte) (i11 & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                bArr2[4] = (byte) ((i10 >> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                bArr2[5] = (byte) ((i10 >> 16) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                bArr2[6] = (byte) ((i10 >> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                bArr2[7] = (byte) (i10 & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                wVar.c(8, xVar4);
                return length + 9;
            }
            x xVar5 = lVar.f32538o;
            int iV = xVar5.v();
            xVar5.B(-2);
            int i13 = (iV * 6) + 2;
            if (i11 != 0) {
                xVar4.x(i13);
                byte[] bArr3 = xVar4.f21581a;
                xVar5.c(0, bArr3, i13);
                int i14 = (((bArr3[2] & 255) << 8) | (bArr3[3] & 255)) + i11;
                bArr3[2] = (byte) ((i14 >> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                bArr3[3] = (byte) (i14 & SnappyFramed.STREAM_IDENTIFIER_FLAG);
            } else {
                xVar4 = xVar5;
            }
            wVar.c(i13, xVar4);
            return length + 1 + i13;
        }

        public final void d() {
            l lVar = this.f32464b;
            lVar.f32528d = 0;
            lVar.f32540q = 0L;
            lVar.f32541r = false;
            lVar.f32535l = false;
            lVar.f32539p = false;
            lVar.f32537n = null;
            this.f32468f = 0;
            this.f32470h = 0;
            this.f32469g = 0;
            this.f32471i = 0;
            this.f32473l = false;
        }
    }

    static {
        Format.b bVar = new Format.b();
        bVar.f9448k = "application/x-emsg";
        J = new Format(bVar);
    }

    public d(int i10, g0 g0Var, j jVar, List list, com.google.android.exoplayer2.source.dash.d.c cVar) {
        this.f32437a = i10;
        this.j = g0Var;
        this.f32438b = jVar;
        this.f32439c = DesugarCollections.unmodifiableList(list);
        this.f32450o = cVar;
        byte[] bArr = new byte[16];
        this.f32444h = bArr;
        this.f32445i = new x(bArr);
    }

    public static DrmInitData a(List<s5.a.b> list) {
        int size = list.size();
        ArrayList arrayList = null;
        for (int i10 = 0; i10 < size; i10++) {
            s5.a.b bVar = list.get(i10);
            if (bVar.f32410a == 1886614376) {
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
                byte[] bArr = bVar.f32414b.f21581a;
                g.a aVarB = g.b(bArr);
                UUID uuid = aVarB == null ? null : aVarB.f32499a;
                if (uuid == null) {
                    p.f("FragmentedMp4Extractor", "Skipped pssh atom (failed to extract uuid)");
                } else {
                    arrayList.add(new DrmInitData.SchemeData(uuid, null, "video/mp4", bArr));
                }
            }
        }
        if (arrayList == null) {
            return null;
        }
        return new DrmInitData(null, false, (DrmInitData.SchemeData[]) arrayList.toArray(new DrmInitData.SchemeData[0]));
    }

    public static void c(x xVar, int i10, l lVar) throws c1 {
        xVar.A(i10 + 8);
        int iD = xVar.d();
        if ((iD & 1) != 0) {
            throw c1.c("Overriding TrackEncryptionBox parameters is unsupported.");
        }
        boolean z10 = (iD & 2) != 0;
        int iT = xVar.t();
        if (iT == 0) {
            Arrays.fill(lVar.f32536m, 0, lVar.f32529e, false);
            return;
        }
        int i11 = lVar.f32529e;
        x xVar2 = lVar.f32538o;
        if (iT != i11) {
            StringBuilder sbB = androidx.appcompat.widget.p.b(iT, "Senc sample count ", " is different from fragment sample count");
            sbB.append(lVar.f32529e);
            throw c1.a(null, sbB.toString());
        }
        Arrays.fill(lVar.f32536m, 0, iT, z10);
        xVar2.x(xVar.a());
        lVar.f32535l = true;
        lVar.f32539p = true;
        xVar.c(0, xVar2.f21581a, xVar2.f21583c);
        xVar2.A(0);
        lVar.f32539p = false;
    }

    @Override // l5.h
    public final void b(long j, long j10) {
        SparseArray<b> sparseArray = this.f32440d;
        int size = sparseArray.size();
        for (int i10 = 0; i10 < size; i10++) {
            sparseArray.valueAt(i10).d();
        }
        this.f32449n.clear();
        this.f32456v = 0;
        this.f32457w = j10;
        this.f32448m.clear();
        this.f32451p = 0;
        this.f32454s = 0;
    }

    /* JADX WARN: Code duplicated, block: B:267:0x05f1  */
    public final void d(long j) throws c1 {
        c cVar;
        c cVar2;
        ArrayList arrayList;
        ArrayList arrayList2;
        ArrayList arrayList3;
        int i10;
        int i11;
        int i12;
        byte[] bArr;
        int i13;
        boolean z10;
        int i14;
        while (true) {
            ArrayDeque<s5.a.C0336a> arrayDeque = this.f32448m;
            if (arrayDeque.isEmpty() || arrayDeque.peek().f32411b != j) {
                break;
            }
            s5.a.C0336a c0336aPop = arrayDeque.pop();
            int i15 = c0336aPop.f32410a;
            ArrayList arrayList4 = c0336aPop.f32413d;
            ArrayList arrayList5 = c0336aPop.f32412c;
            int i16 = this.f32437a;
            int i17 = 12;
            j jVar = this.f32438b;
            SparseArray<b> sparseArray = this.f32440d;
            if (i15 == 1836019574) {
                if (!(jVar == null)) {
                    throw new IllegalStateException("Unexpected moov box.");
                }
                DrmInitData drmInitDataA = a(arrayList5);
                s5.a.C0336a c0336aC = c0336aPop.c(1836475768);
                c0336aC.getClass();
                ArrayList arrayList6 = c0336aC.f32412c;
                SparseArray sparseArray2 = new SparseArray();
                int size = arrayList6.size();
                int i18 = 0;
                long jR = -9223372036854775807L;
                while (i18 < size) {
                    s5.a.b bVar = (s5.a.b) arrayList6.get(i18);
                    int i19 = bVar.f32410a;
                    x xVar = bVar.f32414b;
                    if (i19 == 1953654136) {
                        xVar.A(i17);
                        arrayList = arrayList6;
                        Pair pairCreate = Pair.create(Integer.valueOf(xVar.d()), new c(xVar.d() - 1, xVar.d(), xVar.d(), xVar.d()));
                        sparseArray2.put(((Integer) pairCreate.first).intValue(), (c) pairCreate.second);
                    } else {
                        arrayList = arrayList6;
                        if (i19 == 1835362404) {
                            xVar.A(8);
                            jR = s5.a.b(xVar.d()) == 0 ? xVar.r() : xVar.u();
                        }
                    }
                    i18++;
                    arrayList6 = arrayList;
                    i17 = 12;
                }
                ArrayList arrayListE = s5.b.e(c0336aPop, new q(), jR, drmInitDataA, (i16 & 16) != 0, false, new c5.t(this, 3));
                int size2 = arrayListE.size();
                if (sparseArray.size() == 0) {
                    for (int i20 = 0; i20 < size2; i20++) {
                        m mVar = (m) arrayListE.get(i20);
                        j jVar2 = mVar.f32542a;
                        l5.j jVar3 = this.E;
                        int i21 = jVar2.f32511b;
                        int i22 = jVar2.f32510a;
                        w wVarB = jVar3.b(i20, i21);
                        if (sparseArray2.size() == 1) {
                            cVar = (c) sparseArray2.valueAt(0);
                        } else {
                            cVar = (c) sparseArray2.get(i22);
                            cVar.getClass();
                        }
                        sparseArray.put(i22, new b(wVarB, mVar, cVar));
                        this.f32458x = Math.max(this.f32458x, jVar2.f32514e);
                    }
                    this.E.e();
                } else {
                    d7.a.d(sparseArray.size() == size2);
                    for (int i23 = 0; i23 < size2; i23++) {
                        m mVar2 = (m) arrayListE.get(i23);
                        j jVar4 = mVar2.f32542a;
                        b bVar2 = sparseArray.get(jVar4.f32510a);
                        int i24 = jVar4.f32510a;
                        if (sparseArray2.size() == 1) {
                            cVar2 = (c) sparseArray2.valueAt(0);
                        } else {
                            cVar2 = (c) sparseArray2.get(i24);
                            cVar2.getClass();
                        }
                        bVar2.f32466d = mVar2;
                        bVar2.f32467e = cVar2;
                        bVar2.f32463a.b(mVar2.f32542a.f32515f);
                        bVar2.d();
                    }
                }
            } else {
                int i25 = i16;
                if (i15 == 1836019558) {
                    boolean z11 = jVar != null;
                    int size3 = arrayList4.size();
                    int i26 = 0;
                    while (i26 < size3) {
                        s5.a.C0336a c0336a = (s5.a.C0336a) arrayList4.get(i26);
                        if (c0336a.f32410a == 1953653094) {
                            s5.a.b bVarD = c0336a.d(1952868452);
                            ArrayList arrayList7 = c0336a.f32412c;
                            bVarD.getClass();
                            x xVar2 = bVarD.f32414b;
                            xVar2.A(8);
                            int iD = xVar2.d();
                            b bVarValueAt = z11 ? sparseArray.valueAt(0) : sparseArray.get(xVar2.d());
                            if (bVarValueAt == null) {
                                size3 = size3;
                                bVarValueAt = null;
                            } else {
                                l lVar = bVarValueAt.f32464b;
                                if ((iD & 1) != 0) {
                                    long jU = xVar2.u();
                                    lVar.f32526b = jU;
                                    lVar.f32527c = jU;
                                }
                                c cVar3 = bVarValueAt.f32467e;
                                lVar.f32525a = new c((iD & 2) != 0 ? xVar2.d() - 1 : cVar3.f32433a, (iD & 8) != 0 ? xVar2.d() : cVar3.f32434b, (iD & 16) != 0 ? xVar2.d() : cVar3.f32435c, (iD & 32) != 0 ? xVar2.d() : cVar3.f32436d);
                            }
                            if (bVarValueAt != null) {
                                l lVar2 = bVarValueAt.f32464b;
                                long j10 = lVar2.f32540q;
                                boolean z12 = lVar2.f32541r;
                                bVarValueAt.d();
                                bVarValueAt.f32473l = true;
                                s5.a.C0336a c0336a2 = c0336a;
                                s5.a.b bVarD2 = c0336a2.d(1952867444);
                                if (bVarD2 == null || (i25 & 2) != 0) {
                                    lVar2.f32540q = j10;
                                    lVar2.f32541r = z12;
                                } else {
                                    x xVar3 = bVarD2.f32414b;
                                    xVar3.A(8);
                                    lVar2.f32540q = s5.a.b(xVar3.d()) == 1 ? xVar3.u() : xVar3.r();
                                    lVar2.f32541r = true;
                                }
                                int size4 = arrayList7.size();
                                int i27 = 0;
                                int i28 = 0;
                                int i29 = 0;
                                while (true) {
                                    i12 = 1953658222;
                                    if (i27 >= size4) {
                                        break;
                                    }
                                    int i30 = i27;
                                    s5.a.b bVar3 = (s5.a.b) arrayList7.get(i27);
                                    ArrayList arrayList8 = arrayList4;
                                    if (bVar3.f32410a == 1953658222) {
                                        x xVar4 = bVar3.f32414b;
                                        xVar4.A(12);
                                        int iT = xVar4.t();
                                        if (iT > 0) {
                                            i29 += iT;
                                            i28++;
                                        }
                                    }
                                    i27 = i30 + 1;
                                    arrayList4 = arrayList8;
                                }
                                arrayList2 = arrayList4;
                                bVarValueAt.f32470h = 0;
                                bVarValueAt.f32469g = 0;
                                bVarValueAt.f32468f = 0;
                                lVar2.f32528d = i28;
                                lVar2.f32529e = i29;
                                if (lVar2.f32531g.length < i28) {
                                    lVar2.f32530f = new long[i28];
                                    lVar2.f32531g = new int[i28];
                                }
                                if (lVar2.f32532h.length < i29) {
                                    int i31 = (i29 * 125) / 100;
                                    lVar2.f32532h = new int[i31];
                                    lVar2.f32533i = new int[i31];
                                    lVar2.j = new long[i31];
                                    lVar2.f32534k = new boolean[i31];
                                    lVar2.f32536m = new boolean[i31];
                                }
                                int i32 = 0;
                                int i33 = 0;
                                int i34 = 0;
                                while (true) {
                                    long jK = 0;
                                    if (i32 >= size4) {
                                        arrayList3 = arrayList5;
                                        i10 = i25;
                                        i11 = i26;
                                        s5.a.C0336a c0336a3 = c0336a2;
                                        j jVar5 = bVarValueAt.f32466d.f32542a;
                                        c cVar4 = lVar2.f32525a;
                                        cVar4.getClass();
                                        int i35 = cVar4.f32433a;
                                        k[] kVarArr = jVar5.f32519k;
                                        k kVar = kVarArr == null ? null : kVarArr[i35];
                                        s5.a.b bVarD3 = c0336a3.d(1935763834);
                                        if (bVarD3 != null) {
                                            kVar.getClass();
                                            x xVar5 = bVarD3.f32414b;
                                            int i36 = kVar.f32523d;
                                            xVar5.A(8);
                                            if ((xVar5.d() & 1) == 1) {
                                                xVar5.B(8);
                                            }
                                            int iQ = xVar5.q();
                                            int iT2 = xVar5.t();
                                            if (iT2 > lVar2.f32529e) {
                                                StringBuilder sbB = androidx.appcompat.widget.p.b(iT2, "Saiz sample count ", " is greater than fragment sample count");
                                                sbB.append(lVar2.f32529e);
                                                throw c1.a(null, sbB.toString());
                                            }
                                            if (iQ == 0) {
                                                boolean[] zArr = lVar2.f32536m;
                                                i13 = 0;
                                                for (int i37 = 0; i37 < iT2; i37++) {
                                                    int iQ2 = xVar5.q();
                                                    i13 += iQ2;
                                                    zArr[i37] = iQ2 > i36;
                                                }
                                                z10 = false;
                                            } else {
                                                i13 = iQ * iT2;
                                                z10 = false;
                                                Arrays.fill(lVar2.f32536m, 0, iT2, iQ > i36);
                                            }
                                            Arrays.fill(lVar2.f32536m, iT2, lVar2.f32529e, z10);
                                            if (i13 > 0) {
                                                lVar2.f32538o.x(i13);
                                                lVar2.f32535l = true;
                                                lVar2.f32539p = true;
                                            }
                                        }
                                        s5.a.b bVarD4 = c0336a3.d(1935763823);
                                        if (bVarD4 != null) {
                                            x xVar6 = bVarD4.f32414b;
                                            xVar6.A(8);
                                            int iD2 = xVar6.d();
                                            if ((iD2 & 1) == 1) {
                                                xVar6.B(8);
                                            }
                                            int iT3 = xVar6.t();
                                            if (iT3 != 1) {
                                                throw c1.a(null, "Unexpected saio entry count: " + iT3);
                                            }
                                            lVar2.f32527c += s5.a.b(iD2) == 0 ? xVar6.r() : xVar6.u();
                                        }
                                        s5.a.b bVarD5 = c0336a3.d(1936027235);
                                        if (bVarD5 != null) {
                                            c(bVarD5.f32414b, 0, lVar2);
                                        }
                                        String str = kVar != null ? kVar.f32521b : null;
                                        x xVar7 = null;
                                        x xVar8 = null;
                                        for (int i38 = 0; i38 < arrayList7.size(); i38++) {
                                            s5.a.b bVar4 = (s5.a.b) arrayList7.get(i38);
                                            x xVar9 = bVar4.f32414b;
                                            int i39 = bVar4.f32410a;
                                            if (i39 == 1935828848) {
                                                xVar9.A(12);
                                                if (xVar9.d() == 1936025959) {
                                                    xVar7 = xVar9;
                                                }
                                            } else if (i39 == 1936158820) {
                                                xVar9.A(12);
                                                if (xVar9.d() == 1936025959) {
                                                    xVar8 = xVar9;
                                                }
                                            }
                                        }
                                        if (xVar7 != null && xVar8 != null) {
                                            xVar7.A(8);
                                            int iB = s5.a.b(xVar7.d());
                                            xVar7.B(4);
                                            if (iB == 1) {
                                                xVar7.B(4);
                                            }
                                            if (xVar7.d() != 1) {
                                                throw c1.c("Entry count in sbgp != 1 (unsupported).");
                                            }
                                            xVar8.A(8);
                                            int iB2 = s5.a.b(xVar8.d());
                                            xVar8.B(4);
                                            if (iB2 == 1) {
                                                if (xVar8.r() == 0) {
                                                    throw c1.c("Variable length description in sgpd found (unsupported)");
                                                }
                                            } else if (iB2 >= 2) {
                                                xVar8.B(4);
                                            }
                                            if (xVar8.r() != 1) {
                                                throw c1.c("Entry count in sgpd != 1 (unsupported).");
                                            }
                                            xVar8.B(1);
                                            int iQ3 = xVar8.q();
                                            int i40 = (iQ3 & ct.f14579i) >> 4;
                                            int i41 = iQ3 & 15;
                                            boolean z13 = xVar8.q() == 1;
                                            if (z13) {
                                                int iQ4 = xVar8.q();
                                                byte[] bArr2 = new byte[16];
                                                xVar8.c(0, bArr2, 16);
                                                if (iQ4 == 0) {
                                                    int iQ5 = xVar8.q();
                                                    byte[] bArr3 = new byte[iQ5];
                                                    xVar8.c(0, bArr3, iQ5);
                                                    bArr = bArr3;
                                                } else {
                                                    bArr = null;
                                                }
                                                lVar2.f32535l = true;
                                                lVar2.f32537n = new k(z13, str, iQ4, bArr2, i40, i41, bArr);
                                            }
                                        }
                                        int size5 = arrayList7.size();
                                        for (int i42 = 0; i42 < size5; i42++) {
                                            s5.a.b bVar5 = (s5.a.b) arrayList7.get(i42);
                                            if (bVar5.f32410a == 1970628964) {
                                                x xVar10 = bVar5.f32414b;
                                                xVar10.A(8);
                                                byte[] bArr4 = this.f32444h;
                                                xVar10.c(0, bArr4, 16);
                                                if (Arrays.equals(bArr4, I)) {
                                                    c(xVar10, 16, lVar2);
                                                }
                                            }
                                        }
                                        break;
                                    }
                                    s5.a.b bVar6 = (s5.a.b) arrayList7.get(i32);
                                    int i43 = size4;
                                    if (bVar6.f32410a == i12) {
                                        int i44 = i33 + 1;
                                        x xVar11 = bVar6.f32414b;
                                        xVar11.A(8);
                                        int iD3 = xVar11.d();
                                        j jVar6 = bVarValueAt.f32466d.f32542a;
                                        c cVar5 = lVar2.f32525a;
                                        int i45 = j0.f21513a;
                                        int i46 = i33;
                                        lVar2.f32531g[i46] = xVar11.t();
                                        long[] jArr = lVar2.f32530f;
                                        int i47 = i34;
                                        long j11 = lVar2.f32526b;
                                        jArr[i46] = j11;
                                        if ((iD3 & 1) != 0) {
                                            jArr[i46] = j11 + ((long) xVar11.d());
                                        }
                                        boolean z14 = (iD3 & 4) != 0;
                                        int iD4 = cVar5.f32436d;
                                        if (z14) {
                                            iD4 = xVar11.d();
                                        }
                                        boolean z15 = z14;
                                        boolean z16 = (iD3 & 256) != 0;
                                        boolean z17 = (iD3 & 512) != 0;
                                        boolean z18 = (iD3 & 1024) != 0;
                                        boolean z19 = (iD3 & 2048) != 0;
                                        boolean z20 = z18;
                                        long[] jArr2 = jVar6.f32517h;
                                        int i48 = iD4;
                                        if (jArr2 != null && jArr2.length == 1 && jArr2[0] == 0) {
                                            jK = j0.K(jVar6.f32518i[0], 1000000L, jVar6.f32512c);
                                        }
                                        int[] iArr = lVar2.f32532h;
                                        int[] iArr2 = lVar2.f32533i;
                                        long[] jArr3 = lVar2.j;
                                        boolean[] zArr2 = lVar2.f32534k;
                                        boolean z21 = jVar6.f32511b == 2 && (i25 & 1) != 0;
                                        i34 = i47 + lVar2.f32531g[i46];
                                        long j12 = jVar6.f32512c;
                                        long j13 = lVar2.f32540q;
                                        int i49 = i47;
                                        while (i49 < i34) {
                                            int iD5 = z16 ? xVar11.d() : cVar5.f32434b;
                                            if (iD5 < 0) {
                                                throw c1.a(null, "Unexpected negative value: " + iD5);
                                            }
                                            int iD6 = z17 ? xVar11.d() : cVar5.f32435c;
                                            if (iD6 < 0) {
                                                throw c1.a(null, "Unexpected negative value: " + iD6);
                                            }
                                            int iD7 = z20 ? xVar11.d() : (i49 == 0 && z15) ? i48 : cVar5.f32436d;
                                            if (z19) {
                                                iArr2[i49] = (int) ((((long) xVar11.d()) * 1000000) / j12);
                                            } else {
                                                iArr2[i49] = 0;
                                            }
                                            long j14 = j13;
                                            long jK2 = j0.K(j13, 1000000L, j12) - jK;
                                            jArr3[i49] = jK2;
                                            int i50 = i34;
                                            if (!lVar2.f32541r) {
                                                jArr3[i49] = jK2 + bVarValueAt.f32466d.f32549h;
                                            }
                                            iArr[i49] = iD6;
                                            zArr2[i49] = ((iD7 >> 16) & 1) == 0 && (!z21 || i49 == 0);
                                            i49++;
                                            i34 = i50;
                                            i26 = i26;
                                            xVar11 = xVar11;
                                            j13 = j14 + ((long) iD5);
                                            cVar5 = cVar5;
                                            z21 = z21;
                                        }
                                        i14 = i26;
                                        lVar2.f32540q = j13;
                                        i33 = i44;
                                    } else {
                                        i14 = i26;
                                    }
                                    i32++;
                                    c0336a2 = c0336a2;
                                    size4 = i43;
                                    i26 = i14;
                                    arrayList5 = arrayList5;
                                    i25 = i25;
                                    i12 = 1953658222;
                                }
                            } else {
                                arrayList2 = arrayList4;
                                arrayList3 = arrayList5;
                                i10 = i25;
                                i11 = i26;
                            }
                        } else {
                            size3 = size3;
                            arrayList2 = arrayList4;
                            arrayList3 = arrayList5;
                            i10 = i25;
                            i11 = i26;
                        }
                        i26 = i11 + 1;
                        arrayList4 = arrayList2;
                        size3 = size3;
                        arrayList5 = arrayList3;
                        i25 = i10;
                    }
                    DrmInitData drmInitDataA2 = a(arrayList5);
                    if (drmInitDataA2 != null) {
                        int size6 = sparseArray.size();
                        for (int i51 = 0; i51 < size6; i51++) {
                            b bVarValueAt2 = sparseArray.valueAt(i51);
                            j jVar7 = bVarValueAt2.f32466d.f32542a;
                            c cVar6 = bVarValueAt2.f32464b.f32525a;
                            int i52 = j0.f21513a;
                            int i53 = cVar6.f32433a;
                            k[] kVarArr2 = jVar7.f32519k;
                            k kVar2 = kVarArr2 == null ? null : kVarArr2[i53];
                            DrmInitData drmInitDataA3 = drmInitDataA2.a(kVar2 != null ? kVar2.f32521b : null);
                            Format.b bVarA = bVarValueAt2.f32466d.f32542a.f32515f.a();
                            bVarA.f9451n = drmInitDataA3;
                            bVarValueAt2.f32463a.b(new Format(bVarA));
                        }
                    }
                    if (this.f32457w != -9223372036854775807L) {
                        int size7 = sparseArray.size();
                        for (int i54 = 0; i54 < size7; i54++) {
                            b bVarValueAt3 = sparseArray.valueAt(i54);
                            long j15 = this.f32457w;
                            l lVar3 = bVarValueAt3.f32464b;
                            for (int i55 = bVarValueAt3.f32468f; i55 < lVar3.f32529e && lVar3.j[i55] + ((long) lVar3.f32533i[i55]) < j15; i55++) {
                                if (lVar3.f32534k[i55]) {
                                    bVarValueAt3.f32471i = i55;
                                }
                            }
                        }
                        this.f32457w = -9223372036854775807L;
                    }
                } else if (!arrayDeque.isEmpty()) {
                    arrayDeque.peek().f32413d.add(c0336aPop);
                }
            }
        }
        this.f32451p = 0;
        this.f32454s = 0;
    }

    @Override // l5.h
    public final void e(l5.j jVar) {
        int i10;
        this.E = jVar;
        this.f32451p = 0;
        this.f32454s = 0;
        w[] wVarArr = new w[2];
        this.F = wVarArr;
        w wVar = this.f32450o;
        if (wVar != null) {
            wVarArr[0] = wVar;
            i10 = 1;
        } else {
            i10 = 0;
        }
        int i11 = 100;
        if ((this.f32437a & 4) != 0) {
            wVarArr[i10] = jVar.b(100, 5);
            i11 = 101;
            i10++;
        }
        w[] wVarArr2 = (w[]) j0.G(i10, this.F);
        this.F = wVarArr2;
        for (w wVar2 : wVarArr2) {
            wVar2.b(J);
        }
        List<Format> list = this.f32439c;
        this.G = new w[list.size()];
        int i12 = 0;
        while (i12 < this.G.length) {
            w wVarB = this.E.b(i11, 3);
            wVarB.b(list.get(i12));
            this.G[i12] = wVarB;
            i12++;
            i11++;
        }
        j jVar2 = this.f32438b;
        if (jVar2 != null) {
            this.f32440d.put(0, new b(jVar.b(0, jVar2.f32511b), new m(this.f32438b, new long[0], new int[0], 0, new long[0], new int[0], 0L), new c(0, 0, 0, 0)));
            this.E.e();
        }
    }

    @Override // l5.h
    public final boolean f(l5.i iVar) throws IOException {
        return i.a(iVar, true, false);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // l5.h
    public final int i(l5.i iVar, l5.t tVar) throws IOException {
        ArrayDeque<a> arrayDeque;
        g0 g0Var;
        b bVar;
        char c10;
        long jA;
        x xVar;
        int iE;
        boolean z10;
        String strL;
        String strL2;
        long j;
        long jA2;
        long jK;
        long jR;
        long jU;
        long jU2;
        while (true) {
            int i10 = this.f32451p;
            ArrayDeque<s5.a.C0336a> arrayDeque2 = this.f32448m;
            SparseArray<b> sparseArray = this.f32440d;
            if (i10 != 0) {
                arrayDeque = this.f32449n;
                g0Var = this.j;
                if (i10 != 1) {
                    long j10 = Long.MAX_VALUE;
                    if (i10 != 2) {
                        bVar = this.f32460z;
                        if (bVar != null) {
                            c10 = 2;
                            break;
                        }
                        int size = sparseArray.size();
                        long j11 = Long.MAX_VALUE;
                        b bVar2 = null;
                        for (int i11 = 0; i11 < size; i11++) {
                            b bVarValueAt = sparseArray.valueAt(i11);
                            boolean z11 = bVarValueAt.f32473l;
                            l lVar = bVarValueAt.f32464b;
                            if ((z11 || bVarValueAt.f32468f != bVarValueAt.f32466d.f32543b) && (!z11 || bVarValueAt.f32470h != lVar.f32528d)) {
                                long j12 = !z11 ? bVarValueAt.f32466d.f32544c[bVarValueAt.f32468f] : lVar.f32530f[bVarValueAt.f32470h];
                                if (j12 < j11) {
                                    bVar2 = bVarValueAt;
                                    j11 = j12;
                                }
                            }
                        }
                        c10 = 2;
                        if (bVar2 != null) {
                            int position = (int) ((!bVar2.f32473l ? bVar2.f32466d.f32544c[bVar2.f32468f] : bVar2.f32464b.f32530f[bVar2.f32470h]) - iVar.getPosition());
                            if (position < 0) {
                                p.f("FragmentedMp4Extractor", "Ignoring negative offset to sample data.");
                                position = 0;
                            }
                            iVar.n(position);
                            this.f32460z = bVar2;
                            bVar = bVar2;
                            break;
                        }
                        int position2 = (int) (this.u - iVar.getPosition());
                        if (position2 < 0) {
                            throw c1.a(null, "Offset to end of mdat was negative.");
                        }
                        iVar.n(position2);
                        this.f32451p = 0;
                        this.f32454s = 0;
                    } else {
                        int size2 = sparseArray.size();
                        b bVarValueAt2 = null;
                        for (int i12 = 0; i12 < size2; i12++) {
                            l lVar2 = sparseArray.valueAt(i12).f32464b;
                            if (lVar2.f32539p) {
                                long j13 = lVar2.f32527c;
                                if (j13 < j10) {
                                    bVarValueAt2 = sparseArray.valueAt(i12);
                                    j10 = j13;
                                }
                            }
                        }
                        if (bVarValueAt2 == null) {
                            this.f32451p = 3;
                        } else {
                            int position3 = (int) (j10 - iVar.getPosition());
                            if (position3 < 0) {
                                throw c1.a(null, "Offset to encryption data was negative.");
                            }
                            iVar.n(position3);
                            l lVar3 = bVarValueAt2.f32464b;
                            x xVar2 = lVar3.f32538o;
                            iVar.readFully(xVar2.f21581a, 0, xVar2.f21583c);
                            xVar2.A(0);
                            lVar3.f32539p = false;
                        }
                    }
                } else {
                    int i13 = ((int) this.f32453r) - this.f32454s;
                    x xVar3 = this.f32455t;
                    if (xVar3 != null) {
                        iVar.readFully(xVar3.f21581a, 8, i13);
                        int i14 = this.f32452q;
                        s5.a.b bVar3 = new s5.a.b(i14, xVar3);
                        long position4 = iVar.getPosition();
                        if (!arrayDeque2.isEmpty()) {
                            arrayDeque2.peek().f32412c.add(bVar3);
                        } else if (i14 == 1936286840) {
                            xVar3.A(8);
                            int iB = s5.a.b(xVar3.d());
                            xVar3.B(4);
                            long jR2 = xVar3.r();
                            if (iB == 0) {
                                jU = xVar3.r();
                                jU2 = xVar3.r();
                            } else {
                                jU = xVar3.u();
                                jU2 = xVar3.u();
                            }
                            long j14 = jU2 + position4;
                            long j15 = jU;
                            long jK2 = j0.K(j15, 1000000L, jR2);
                            xVar3.B(2);
                            int iV = xVar3.v();
                            int[] iArr = new int[iV];
                            long[] jArr = new long[iV];
                            long[] jArr2 = new long[iV];
                            long[] jArr3 = new long[iV];
                            long jK3 = jK2;
                            long j16 = j15;
                            int i15 = 0;
                            while (i15 < iV) {
                                int iD = xVar3.d();
                                if ((Integer.MIN_VALUE & iD) != 0) {
                                    throw c1.a(null, "Unhandled indirect reference");
                                }
                                long jR3 = xVar3.r();
                                iArr[i15] = iD & NetworkUtil.UNAVAILABLE;
                                jArr[i15] = j14;
                                jArr3[i15] = jK3;
                                j16 += jR3;
                                long[] jArr4 = jArr3;
                                int i16 = i15;
                                jK3 = j0.K(j16, 1000000L, jR2);
                                jArr2[i16] = jK3 - jArr4[i16];
                                xVar3.B(4);
                                j14 += (long) iArr[i16];
                                i15 = i16 + 1;
                                jArr3 = jArr4;
                            }
                            Pair pairCreate = Pair.create(Long.valueOf(jK2), new l5.c(iArr, jArr, jArr2, jArr3));
                            this.f32459y = ((Long) pairCreate.first).longValue();
                            this.E.a((u) pairCreate.second);
                            this.H = true;
                        } else if (i14 == 1701671783 && this.F.length != 0) {
                            xVar3.A(8);
                            int iB2 = s5.a.b(xVar3.d());
                            long j17 = -9223372036854775807L;
                            if (iB2 == 0) {
                                strL = xVar3.l();
                                strL.getClass();
                                strL2 = xVar3.l();
                                strL2.getClass();
                                long jR4 = xVar3.r();
                                long jK4 = j0.K(xVar3.r(), 1000000L, jR4);
                                long j18 = this.f32459y;
                                long j19 = j18 != -9223372036854775807L ? j18 + jK4 : -9223372036854775807L;
                                j = jK4;
                                jA2 = j19;
                                jK = j0.K(xVar3.r(), 1000L, jR4);
                                jR = xVar3.r();
                            } else if (iB2 != 1) {
                                a9.b.e(iB2, "Skipping unsupported emsg version: ", "FragmentedMp4Extractor");
                            } else {
                                long jR5 = xVar3.r();
                                jA2 = j0.K(xVar3.u(), 1000000L, jR5);
                                long jK5 = j0.K(xVar3.r(), 1000L, jR5);
                                long jR6 = xVar3.r();
                                strL = xVar3.l();
                                strL.getClass();
                                strL2 = xVar3.l();
                                strL2.getClass();
                                jK = jK5;
                                jR = jR6;
                                j = -9223372036854775807L;
                            }
                            String str = strL;
                            String str2 = strL2;
                            byte[] bArr = new byte[xVar3.a()];
                            xVar3.c(0, bArr, xVar3.a());
                            x xVar4 = new x(this.f32446k.a(new EventMessage(str, str2, jK, jR, bArr)));
                            int iA = xVar4.a();
                            w[] wVarArr = this.F;
                            int length = wVarArr.length;
                            int i17 = 0;
                            while (i17 < length) {
                                w wVar = wVarArr[i17];
                                xVar4.A(0);
                                wVar.a(iA, xVar4);
                                i17++;
                                j17 = j17;
                            }
                            if (jA2 == j17) {
                                arrayDeque.addLast(new a(iA, j));
                                this.f32456v += iA;
                            } else {
                                if (g0Var != null) {
                                    jA2 = g0Var.a(jA2);
                                }
                                long j20 = jA2;
                                for (w wVar2 : this.F) {
                                    wVar2.d(j20, 1, iA, 0, null);
                                }
                            }
                        }
                    } else {
                        iVar.n(i13);
                    }
                    d(iVar.getPosition());
                }
            } else {
                int i18 = this.f32454s;
                x xVar5 = this.f32447l;
                if (i18 == 0) {
                    if (!iVar.e(xVar5.f21581a, 0, 8, true)) {
                        return -1;
                    }
                    this.f32454s = 8;
                    xVar5.A(0);
                    this.f32453r = xVar5.r();
                    this.f32452q = xVar5.d();
                }
                long j21 = this.f32453r;
                if (j21 == 1) {
                    iVar.readFully(xVar5.f21581a, 8, 8);
                    this.f32454s += 8;
                    this.f32453r = xVar5.u();
                } else if (j21 == 0) {
                    long length2 = iVar.getLength();
                    if (length2 == -1 && !arrayDeque2.isEmpty()) {
                        length2 = arrayDeque2.peek().f32411b;
                    }
                    if (length2 != -1) {
                        this.f32453r = (length2 - iVar.getPosition()) + ((long) this.f32454s);
                    }
                }
                if (this.f32453r < this.f32454s) {
                    throw c1.c("Atom size less than header length (unsupported).");
                }
                long position5 = iVar.getPosition() - ((long) this.f32454s);
                int i19 = this.f32452q;
                if ((i19 == 1836019558 || i19 == 1835295092) && !this.H) {
                    this.E.a(new u.b(this.f32458x, position5));
                    this.H = true;
                }
                if (this.f32452q == 1836019558) {
                    int size3 = sparseArray.size();
                    for (int i20 = 0; i20 < size3; i20++) {
                        l lVar4 = sparseArray.valueAt(i20).f32464b;
                        lVar4.getClass();
                        lVar4.f32527c = position5;
                        lVar4.f32526b = position5;
                    }
                }
                int i21 = this.f32452q;
                if (i21 == 1835295092) {
                    this.f32460z = null;
                    this.u = position5 + this.f32453r;
                    this.f32451p = 2;
                } else if (i21 == 1836019574 || i21 == 1953653099 || i21 == 1835297121 || i21 == 1835626086 || i21 == 1937007212 || i21 == 1836019558 || i21 == 1953653094 || i21 == 1836475768 || i21 == 1701082227) {
                    long position6 = (iVar.getPosition() + this.f32453r) - 8;
                    arrayDeque2.push(new s5.a.C0336a(this.f32452q, position6));
                    if (this.f32453r == this.f32454s) {
                        d(position6);
                    } else {
                        this.f32451p = 0;
                        this.f32454s = 0;
                    }
                } else if (i21 == 1751411826 || i21 == 1835296868 || i21 == 1836476516 || i21 == 1936286840 || i21 == 1937011556 || i21 == 1937011827 || i21 == 1668576371 || i21 == 1937011555 || i21 == 1937011578 || i21 == 1937013298 || i21 == 1937007471 || i21 == 1668232756 || i21 == 1937011571 || i21 == 1952867444 || i21 == 1952868452 || i21 == 1953196132 || i21 == 1953654136 || i21 == 1953658222 || i21 == 1886614376 || i21 == 1935763834 || i21 == 1935763823 || i21 == 1936027235 || i21 == 1970628964 || i21 == 1935828848 || i21 == 1936158820 || i21 == 1701606260 || i21 == 1835362404 || i21 == 1701671783) {
                    if (this.f32454s != 8) {
                        throw c1.c("Leaf atom defines extended atom size (unsupported).");
                    }
                    long j22 = this.f32453r;
                    if (j22 > 2147483647L) {
                        throw c1.c("Leaf atom with length > 2147483647 (unsupported).");
                    }
                    x xVar6 = new x((int) j22);
                    System.arraycopy(xVar5.f21581a, 0, xVar6.f21581a, 0, 8);
                    this.f32455t = xVar6;
                    this.f32451p = 1;
                } else {
                    if (this.f32453r > 2147483647L) {
                        throw c1.c("Skipping atom with length > 2147483647 (unsupported).");
                    }
                    this.f32455t = null;
                    this.f32451p = 1;
                }
            }
        }
        l lVar5 = bVar.f32464b;
        if (this.f32451p == 3) {
            int i22 = !bVar.f32473l ? bVar.f32466d.f32545d[bVar.f32468f] : lVar5.f32532h[bVar.f32468f];
            this.A = i22;
            if (bVar.f32468f < bVar.f32471i) {
                iVar.n(i22);
                k kVarA = bVar.a();
                if (kVarA != null) {
                    x xVar7 = lVar5.f32538o;
                    int i23 = kVarA.f32523d;
                    if (i23 != 0) {
                        xVar7.B(i23);
                    }
                    int i24 = bVar.f32468f;
                    if (lVar5.f32535l && lVar5.f32536m[i24]) {
                        xVar7.B(xVar7.v() * 6);
                    }
                }
                if (!bVar.b()) {
                    this.f32460z = null;
                }
                this.f32451p = 3;
                return 0;
            }
            if (bVar.f32466d.f32542a.f32516g == 1) {
                this.A = i22 - 8;
                iVar.n(8);
            }
            if ("audio/ac4".equals(bVar.f32466d.f32542a.f32515f.f9425l)) {
                this.B = bVar.c(this.A, 7);
                int i25 = this.A;
                x xVar8 = this.f32445i;
                e5.c.a(i25, xVar8);
                bVar.f32463a.a(7, xVar8);
                this.B += 7;
            } else {
                this.B = bVar.c(this.A, 0);
            }
            this.A += this.B;
            this.f32451p = 4;
            this.C = 0;
        }
        m mVar = bVar.f32466d;
        j jVar = mVar.f32542a;
        w wVar3 = bVar.f32463a;
        if (bVar.f32473l) {
            int i26 = bVar.f32468f;
            jA = lVar5.j[i26] + ((long) lVar5.f32533i[i26]);
        } else {
            jA = mVar.f32547f[bVar.f32468f];
        }
        if (g0Var != null) {
            jA = g0Var.a(jA);
        }
        int i27 = jVar.j;
        Format format = jVar.f32515f;
        if (i27 == 0) {
            while (true) {
                int i28 = this.B;
                int i29 = this.A;
                if (i28 >= i29) {
                    break;
                }
                this.B += wVar3.e(iVar, i29 - i28, false);
            }
        } else {
            x xVar9 = this.f32442f;
            byte[] bArr2 = xVar9.f21581a;
            bArr2[0] = 0;
            bArr2[1] = 0;
            bArr2[c10] = 0;
            int i30 = i27 + 1;
            int i31 = 4 - i27;
            while (this.B < this.A) {
                int i32 = this.C;
                if (i32 == 0) {
                    iVar.readFully(bArr2, i31, i30);
                    xVar9.A(0);
                    int iD2 = xVar9.d();
                    int i33 = i31;
                    if (iD2 < 1) {
                        throw c1.a(null, "Invalid NAL length");
                    }
                    this.C = iD2 - 1;
                    x xVar10 = this.f32441e;
                    xVar10.A(0);
                    wVar3.a(4, xVar10);
                    wVar3.a(1, xVar9);
                    if (this.G.length > 0) {
                        String str3 = format.f9425l;
                        byte b10 = bArr2[4];
                        if (MimeTypes.VIDEO_H264.equals(str3)) {
                            xVar = xVar9;
                            if ((b10 & 31) != 6) {
                            }
                            z10 = true;
                            this.D = z10;
                            this.B += 5;
                            this.A += i33;
                            i31 = i33;
                        } else {
                            xVar = xVar9;
                        }
                        if (MimeTypes.VIDEO_H265.equals(str3) && ((b10 & 126) >> 1) == 39) {
                            z10 = true;
                        }
                        this.D = z10;
                        this.B += 5;
                        this.A += i33;
                        i31 = i33;
                    } else {
                        xVar = xVar9;
                    }
                    z10 = false;
                    this.D = z10;
                    this.B += 5;
                    this.A += i33;
                    i31 = i33;
                } else {
                    int i34 = i31;
                    xVar = xVar9;
                    if (this.D) {
                        x xVar11 = this.f32443g;
                        xVar11.x(i32);
                        iVar.readFully(xVar11.f21581a, 0, this.C);
                        wVar3.a(this.C, xVar11);
                        iE = this.C;
                        int iD3 = t.d(xVar11.f21583c, xVar11.f21581a);
                        xVar11.A(MimeTypes.VIDEO_H265.equals(format.f9425l) ? 1 : 0);
                        xVar11.z(iD3);
                        l5.b.a(jA, xVar11, this.G);
                    } else {
                        iE = wVar3.e(iVar, i32, false);
                    }
                    this.B += iE;
                    this.C -= iE;
                    i31 = i34;
                    bArr2 = bArr2;
                }
                xVar9 = xVar;
            }
        }
        int i35 = bVar.f32473l ? lVar5.f32534k[bVar.f32468f] ? 1 : 0 : bVar.f32466d.f32548g[bVar.f32468f];
        if (bVar.a() != null) {
            i35 |= 1073741824;
        }
        int i36 = i35;
        k kVarA2 = bVar.a();
        long j23 = jA;
        wVar3.d(j23, i36, this.A, 0, kVarA2 != null ? kVarA2.f32522c : null);
        while (!arrayDeque.isEmpty()) {
            a aVarRemoveFirst = arrayDeque.removeFirst();
            this.f32456v -= aVarRemoveFirst.f32462b;
            long jA3 = j23 + aVarRemoveFirst.f32461a;
            if (g0Var != null) {
                jA3 = g0Var.a(jA3);
            }
            long j24 = jA3;
            for (w wVar4 : this.F) {
                wVar4.d(j24, 1, aVarRemoveFirst.f32462b, this.f32456v, null);
            }
        }
        if (!bVar.b()) {
            this.f32460z = null;
        }
        this.f32451p = 3;
        return 0;
    }

    @Override // l5.h
    public final void release() {
    }
}
