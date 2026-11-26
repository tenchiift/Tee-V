package l6;

import android.net.Uri;
import android.util.SparseArray;
import c5.c1;
import c5.m1;
import c5.o1;
import c7.c0;
import c7.s;
import c7.w;
import c7.x;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.drm.DrmInitData;
import com.google.android.exoplayer2.source.TrackGroup;
import com.google.android.exoplayer2.source.TrackGroupArray;
import d7.j0;
import g6.a0;
import g6.b0;
import g6.o;
import g6.u;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class j implements o, b0.a, m6.i.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h f27439a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m6.i f27440b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g f27441c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final c0 f27442d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final com.google.android.exoplayer2.drm.e f27443e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final com.google.android.exoplayer2.drm.d.a f27444f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final w f27445g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final u.a f27446h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final c7.m f27447i;
    public final IdentityHashMap<a0, Integer> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final com.google.android.gms.internal.cast.h f27448k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final a1.h f27449l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f27450m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public o.a f27451n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f27452o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public TrackGroupArray f27453p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public l[] f27454q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public l[] f27455r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f27456s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public com.google.android.exoplayer2.ui.b f27457t;

    public j(h hVar, m6.b bVar, c cVar, c0 c0Var, com.google.android.exoplayer2.drm.e eVar, com.google.android.exoplayer2.drm.d.a aVar, w wVar, u.a aVar2, c7.m mVar, a1.h hVar2, int i10) {
        this.f27439a = hVar;
        this.f27440b = bVar;
        this.f27441c = cVar;
        this.f27442d = c0Var;
        this.f27443e = eVar;
        this.f27444f = aVar;
        this.f27445g = wVar;
        this.f27446h = aVar2;
        this.f27447i = mVar;
        this.f27449l = hVar2;
        this.f27450m = i10;
        hVar2.getClass();
        this.f27457t = new com.google.android.exoplayer2.ui.b(new b0[0]);
        this.j = new IdentityHashMap<>();
        this.f27448k = new com.google.android.gms.internal.cast.h(3);
        this.f27454q = new l[0];
        this.f27455r = new l[0];
    }

    @Override // g6.b0.a
    public final void a(b0 b0Var) {
        this.f27451n.a(this);
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0049  */
    /* JADX WARN: Code duplicated, block: B:22:0x0052 A[LOOP:1: B:17:0x0045->B:22:0x0052, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:35:0x0081  */
    /* JADX WARN: Code duplicated, block: B:45:0x0055 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:46:0x0056 A[EDGE_INSN: B:46:0x0056->B:24:0x0056 BREAK  A[LOOP:1: B:17:0x0045->B:22:0x0052], SYNTHETIC] */
    @Override // m6.i.a
    public final boolean b(Uri uri, w.c cVar, boolean z10) {
        long j;
        int i10;
        boolean z11;
        int iH;
        boolean z12 = true;
        for (l lVar : this.f27454q) {
            f fVar = lVar.f27463c;
            Uri[] uriArr = fVar.f27399e;
            if (j0.m(uriArr, uri)) {
                if (!z10) {
                    w.b bVarA = ((s) lVar.f27468h).a(com.google.android.exoplayer2.trackselection.d.a(fVar.f27409p), cVar);
                    if (bVarA != null && bVarA.f5506a == 2) {
                        j = bVarA.f5507b;
                    }
                    i10 = 0;
                    while (true) {
                        if (i10 < uriArr.length) {
                            i10 = -1;
                            break;
                        }
                        if (uriArr[i10].equals(uri)) {
                            break;
                        }
                        i10++;
                    }
                    if (i10 == -1 && (iH = fVar.f27409p.h(i10)) != -1) {
                        fVar.f27411r |= uri.equals(fVar.f27407n);
                        if (j != -9223372036854775807L || (fVar.f27409p.c(iH, j) && fVar.f27401g.k(uri, j))) {
                            if (j != -9223372036854775807L) {
                            }
                            z12 &= z11;
                        }
                    } else {
                        if (j != -9223372036854775807L) {
                        }
                        z12 &= z11;
                    }
                    z11 = false;
                    z12 &= z11;
                }
                j = -9223372036854775807L;
                i10 = 0;
                while (true) {
                    if (i10 < uriArr.length) {
                        i10 = -1;
                        break;
                    }
                    if (uriArr[i10].equals(uri)) {
                        break;
                        break;
                    }
                    i10++;
                }
                if (i10 == -1) {
                    if (j != -9223372036854775807L) {
                    }
                    z12 &= z11;
                } else {
                    fVar.f27411r |= uri.equals(fVar.f27407n);
                    if (j != -9223372036854775807L) {
                        if (j != -9223372036854775807L) {
                        }
                        z12 &= z11;
                    } else {
                        if (j != -9223372036854775807L) {
                        }
                        z12 &= z11;
                    }
                }
                z11 = false;
                z12 &= z11;
            }
            z11 = true;
            z12 &= z11;
        }
        this.f27451n.a(this);
        return z12;
    }

    @Override // g6.o
    public final long c(long j) {
        l[] lVarArr = this.f27455r;
        if (lVarArr.length > 0) {
            boolean zE = lVarArr[0].E(j, false);
            int i10 = 1;
            while (true) {
                l[] lVarArr2 = this.f27455r;
                if (i10 >= lVarArr2.length) {
                    break;
                }
                lVarArr2[i10].E(j, zE);
                i10++;
            }
            if (zE) {
                ((SparseArray) this.f27448k.f11011a).clear();
            }
        }
        return j;
    }

    @Override // m6.i.a
    public final void d() {
        for (l lVar : this.f27454q) {
            x xVar = lVar.f27469i;
            ArrayList<i> arrayList = lVar.f27472m;
            if (!arrayList.isEmpty()) {
                i iVar = (i) q9.w.b(arrayList);
                int iB = lVar.f27463c.b(iVar);
                if (iB == 1) {
                    iVar.K = true;
                } else if (iB == 2 && !lVar.S && xVar.d()) {
                    xVar.b();
                }
            }
        }
        this.f27451n.a(this);
    }

    @Override // g6.o
    public final long f(long j, m1 m1Var) {
        return j;
    }

    @Override // g6.b0
    public final long g() {
        return this.f27457t.g();
    }

    /* JADX WARN: Code duplicated, block: B:27:0x008b  */
    /* JADX WARN: Code duplicated, block: B:42:0x00cb  */
    @Override // g6.o
    public final void h(o.a aVar, long j) {
        int i10;
        boolean z10;
        boolean z11;
        Uri[] uriArr;
        boolean z12;
        Format[] formatArr;
        int[] iArr;
        int i11;
        int i12;
        int iQ;
        int iQ2;
        int i13;
        this.f27451n = aVar;
        m6.i iVar = this.f27440b;
        iVar.i(this);
        m6.d dVarE = iVar.e();
        dVarE.getClass();
        List<m6.d.a> list = dVarE.f28164g;
        List<m6.d.b> list2 = dVarE.f28162e;
        Map<String, DrmInitData> map = Collections.EMPTY_MAP;
        boolean zIsEmpty = list2.isEmpty();
        List<m6.d.a> list3 = dVarE.f28165h;
        this.f27452o = 0;
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        if (!zIsEmpty) {
            int size = list2.size();
            int[] iArr2 = new int[size];
            int i14 = 0;
            int i15 = 0;
            for (int i16 = 0; i16 < list2.size(); i16++) {
                Format format = list2.get(i16).f28174b;
                int i17 = format.f9431r;
                String str = format.f9423i;
                if (i17 > 0 || j0.r(2, str) != null) {
                    iArr2[i16] = 2;
                    i14++;
                } else if (j0.r(1, str) != null) {
                    iArr2[i16] = 1;
                    i15++;
                } else {
                    iArr2[i16] = -1;
                }
            }
            if (i14 > 0) {
                z10 = true;
            } else {
                if (i15 < size) {
                    i14 = size - i15;
                    z10 = false;
                    z11 = true;
                } else {
                    i14 = size;
                    z10 = false;
                }
                uriArr = new Uri[i14];
                z12 = z10;
                formatArr = new Format[i14];
                iArr = new int[i14];
                i12 = 0;
                for (i11 = 0; i11 < list2.size(); i11++) {
                    if ((z12 || iArr2[i11] == 2) && (!z11 || iArr2[i11] != 1)) {
                        m6.d.b bVar = list2.get(i11);
                        uriArr[i12] = bVar.f28173a;
                        formatArr[i12] = bVar.f28174b;
                        iArr[i12] = i11;
                        i12++;
                    }
                }
                String str2 = formatArr[0].f9423i;
                iQ = j0.q(2, str2);
                iQ2 = j0.q(1, str2);
                if (iQ2 <= 1 && iQ <= 1) {
                    int i18 = iQ + iQ2;
                }
                if (!z12 || iQ2 <= 0) {
                    i13 = 0;
                } else {
                    i13 = 1;
                }
                arrayList.add(j(i13, uriArr, formatArr, dVarE.j, dVarE.f28167k, map, j));
                arrayList2.add(iArr);
            }
            z11 = false;
            uriArr = new Uri[i14];
            z12 = z10;
            formatArr = new Format[i14];
            iArr = new int[i14];
            i12 = 0;
            while (i11 < list2.size()) {
                if (z12) {
                    m6.d.b bVar2 = list2.get(i11);
                    uriArr[i12] = bVar2.f28173a;
                    formatArr[i12] = bVar2.f28174b;
                    iArr[i12] = i11;
                    i12++;
                } else {
                    m6.d.b bVar3 = list2.get(i11);
                    uriArr[i12] = bVar3.f28173a;
                    formatArr[i12] = bVar3.f28174b;
                    iArr[i12] = i11;
                    i12++;
                }
            }
            String str3 = formatArr[0].f9423i;
            iQ = j0.q(2, str3);
            iQ2 = j0.q(1, str3);
            if (iQ2 <= 1) {
                int i19 = iQ + iQ2;
            }
            if (z12) {
                i13 = 0;
            } else {
                i13 = 0;
            }
            arrayList.add(j(i13, uriArr, formatArr, dVarE.j, dVarE.f28167k, map, j));
            arrayList2.add(iArr);
        }
        ArrayList arrayList3 = new ArrayList(list.size());
        ArrayList arrayList4 = new ArrayList(list.size());
        ArrayList arrayList5 = new ArrayList(list.size());
        HashSet hashSet = new HashSet();
        int i20 = 0;
        while (i20 < list.size()) {
            String str4 = list.get(i20).f28172c;
            if (hashSet.add(str4)) {
                arrayList3.clear();
                arrayList4.clear();
                arrayList5.clear();
                for (int i21 = 0; i21 < list.size(); i21++) {
                    String str5 = list.get(i21).f28172c;
                    int i22 = j0.f21513a;
                    if (str4.equals(str5)) {
                        m6.d.a aVar2 = list.get(i21);
                        arrayList5.add(Integer.valueOf(i21));
                        Uri uri = aVar2.f28170a;
                        Format format2 = aVar2.f28171b;
                        arrayList3.add(uri);
                        arrayList4.add(format2);
                        j0.q(1, format2.f9423i);
                    }
                }
                int i23 = j0.f21513a;
                i10 = i20;
                l lVarJ = j(1, (Uri[]) arrayList3.toArray(new Uri[0]), (Format[]) arrayList4.toArray(new Format[0]), null, Collections.EMPTY_LIST, map, j);
                arrayList2.add(s9.a.b(arrayList5));
                arrayList.add(lVarJ);
            } else {
                i10 = i20;
            }
            i20 = i10 + 1;
            hashSet = hashSet;
        }
        this.f27456s = arrayList.size();
        for (int i24 = 0; i24 < list3.size(); i24++) {
            m6.d.a aVar3 = list3.get(i24);
            Uri uri2 = aVar3.f28170a;
            Format format3 = aVar3.f28171b;
            l lVarJ2 = j(3, new Uri[]{uri2}, new Format[]{format3}, null, Collections.EMPTY_LIST, map, j);
            arrayList2.add(new int[]{i24});
            arrayList.add(lVarJ2);
            lVarJ2.H = lVarJ2.v(new TrackGroup[]{new TrackGroup(format3)});
            lVarJ2.I = new HashSet();
            for (int i25 : new int[0]) {
                lVarJ2.I.add(lVarJ2.H.f9693b[i25]);
            }
            lVarJ2.K = 0;
            lVarJ2.f27476q.post(new o1(lVarJ2.f27462b, 5));
            lVarJ2.C = true;
        }
        this.f27454q = (l[]) arrayList.toArray(new l[0]);
        l[] lVarArr = this.f27454q;
        this.f27452o = lVarArr.length;
        lVarArr[0].f27463c.f27404k = true;
        for (l lVar : lVarArr) {
            if (!lVar.C) {
                lVar.o(lVar.O);
            }
        }
        this.f27455r = this.f27454q;
    }

    @Override // g6.b0
    public final long i() {
        return this.f27457t.i();
    }

    @Override // g6.b0
    public final boolean isLoading() {
        return this.f27457t.isLoading();
    }

    public final l j(int i10, Uri[] uriArr, Format[] formatArr, Format format, List<Format> list, Map<String, DrmInitData> map, long j) {
        return new l(i10, this, new f(this.f27439a, this.f27440b, uriArr, formatArr, this.f27441c, this.f27442d, this.f27448k, list), map, this.f27447i, j, format, this.f27443e, this.f27444f, this.f27445g, this.f27446h, this.f27450m);
    }

    @Override // g6.o
    public final long k() {
        return -9223372036854775807L;
    }

    /* JADX WARN: Code duplicated, block: B:107:0x01f1  */
    /* JADX WARN: Code duplicated, block: B:145:0x0262  */
    @Override // g6.o
    public final long l(com.google.android.exoplayer2.trackselection.b[] bVarArr, boolean[] zArr, a0[] a0VarArr, boolean[] zArr2, long j) {
        IdentityHashMap<a0, Integer> identityHashMap;
        com.google.android.exoplayer2.trackselection.b[] bVarArr2;
        int i10;
        boolean z10;
        boolean z11;
        boolean z12;
        int i11;
        int i12;
        int i13;
        int[] iArr = new int[bVarArr.length];
        int[] iArr2 = new int[bVarArr.length];
        int i14 = 0;
        while (true) {
            int length = bVarArr.length;
            identityHashMap = this.j;
            if (i14 >= length) {
                break;
            }
            a0 a0Var = a0VarArr[i14];
            iArr[i14] = a0Var == null ? -1 : identityHashMap.get(a0Var).intValue();
            iArr2[i14] = -1;
            com.google.android.exoplayer2.trackselection.b bVar = bVarArr[i14];
            if (bVar != null) {
                TrackGroup trackGroupI = bVar.i();
                int i15 = 0;
                while (true) {
                    l[] lVarArr = this.f27454q;
                    if (i15 >= lVarArr.length) {
                        break;
                    }
                    l lVar = lVarArr[i15];
                    lVar.u();
                    if (lVar.H.a(trackGroupI) != -1) {
                        iArr2[i14] = i15;
                        break;
                    }
                    i15++;
                }
            }
            i14++;
        }
        identityHashMap.clear();
        int length2 = bVarArr.length;
        a0[] a0VarArr2 = new a0[length2];
        int length3 = bVarArr.length;
        a0[] a0VarArr3 = new a0[length3];
        int length4 = bVarArr.length;
        com.google.android.exoplayer2.trackselection.b[] bVarArr3 = new com.google.android.exoplayer2.trackselection.b[length4];
        l[] lVarArr2 = new l[this.f27454q.length];
        int i16 = 0;
        int i17 = 0;
        boolean z13 = false;
        while (i17 < this.f27454q.length) {
            a0[] a0VarArr4 = a0VarArr3;
            int i18 = 0;
            while (true) {
                bVarArr2 = bVarArr3;
                if (i18 >= bVarArr.length) {
                    break;
                }
                a0VarArr4[i18] = iArr[i18] == i17 ? a0VarArr[i18] : null;
                bVarArr2[i18] = iArr2[i18] == i17 ? bVarArr[i18] : null;
                i18++;
                bVarArr3 = bVarArr2;
            }
            l lVar2 = this.f27454q[i17];
            x xVar = lVar2.f27469i;
            f fVar = lVar2.f27463c;
            ArrayList<i> arrayList = lVar2.f27472m;
            lVar2.u();
            int i19 = lVar2.D;
            int i20 = i16;
            int i21 = 0;
            while (i21 < length4) {
                k kVar = (k) a0VarArr4[i21];
                if (kVar == null || (bVarArr2[i21] != null && zArr[i21])) {
                    i13 = i21;
                } else {
                    i13 = i21;
                    lVar2.D--;
                    if (kVar.f27460c != -1) {
                        l lVar3 = kVar.f27459b;
                        int i22 = kVar.f27458a;
                        lVar3.u();
                        lVar3.J.getClass();
                        int i23 = lVar3.J[i22];
                        d7.a.d(lVar3.M[i23]);
                        lVar3.M[i23] = false;
                        kVar.f27460c = -1;
                    }
                    a0VarArr4[i13] = null;
                }
                i21 = i13 + 1;
                lVarArr2 = lVarArr2;
            }
            l[] lVarArr3 = lVarArr2;
            boolean z14 = true;
            if (z13) {
                i10 = length2;
            } else if (lVar2.R) {
                if (i19 != 0) {
                    i10 = length2;
                }
                i10 = length2;
            } else {
                i10 = length2;
                z10 = j != lVar2.O;
            }
            com.google.android.exoplayer2.trackselection.b bVar2 = fVar.f27409p;
            int i24 = i10;
            com.google.android.exoplayer2.trackselection.b bVar3 = bVar2;
            int i25 = 0;
            while (i25 < length4) {
                boolean z15 = z10;
                com.google.android.exoplayer2.trackselection.b bVar4 = bVarArr2[i25];
                if (bVar4 == null) {
                    i11 = i25;
                    i12 = length4;
                } else {
                    i11 = i25;
                    i12 = length4;
                    int iA = lVar2.H.a(bVar4.i());
                    if (iA == lVar2.K) {
                        fVar.f27409p = bVar4;
                        bVar3 = bVar4;
                    }
                    if (a0VarArr4[i11] == null) {
                        lVar2.D++;
                        k kVar2 = new k(lVar2, iA);
                        a0VarArr4[i11] = kVar2;
                        zArr2[i11] = z14;
                        if (lVar2.J != null) {
                            kVar2.c();
                            if (!z15) {
                                l.b bVar5 = lVar2.u[lVar2.J[iA]];
                                z10 = (bVar5.E(j, true) || bVar5.q() == 0) ? false : true;
                            }
                        }
                    }
                    i25 = i11 + 1;
                    length4 = i12;
                    z14 = true;
                }
                z10 = z15;
                i25 = i11 + 1;
                length4 = i12;
                z14 = true;
            }
            boolean z16 = z10;
            int i26 = length4;
            if (lVar2.D == 0) {
                fVar.f27406m = null;
                lVar2.F = null;
                lVar2.Q = true;
                arrayList.clear();
                if (xVar.d()) {
                    if (lVar2.B) {
                        for (l.b bVar6 : lVar2.u) {
                            bVar6.i();
                        }
                    }
                    xVar.b();
                } else {
                    lVar2.D();
                }
            } else {
                if (arrayList.isEmpty() || j0.a(bVar3, bVar2)) {
                    z11 = true;
                    z12 = z13;
                } else {
                    if (!lVar2.R) {
                        long j10 = j < 0 ? -j : 0L;
                        i iVarY = lVar2.y();
                        com.google.android.exoplayer2.trackselection.b bVar7 = bVar3;
                        bVar7.j(j10, -9223372036854775807L, lVar2.f27473n, fVar.a(iVarY, j));
                        if (bVar7.n() == fVar.f27402h.a(iVarY.f24367d)) {
                            z11 = true;
                            z12 = z13;
                        }
                    }
                    z11 = true;
                    lVar2.Q = true;
                    z12 = true;
                    z16 = true;
                }
                if (z16) {
                    lVar2.E(j, z12);
                    int i27 = 0;
                    while (i27 < length3) {
                        if (a0VarArr4[i27] != null) {
                            zArr2[i27] = z11;
                        }
                        i27++;
                        z11 = true;
                    }
                }
            }
            boolean z17 = z16;
            ArrayList<k> arrayList2 = lVar2.f27477r;
            arrayList2.clear();
            for (int i28 = 0; i28 < length3; i28++) {
                a0 a0Var2 = a0VarArr4[i28];
                if (a0Var2 != null) {
                    arrayList2.add((k) a0Var2);
                }
            }
            lVar2.R = true;
            boolean z18 = false;
            for (int i29 = 0; i29 < bVarArr.length; i29++) {
                a0 a0Var3 = a0VarArr4[i29];
                if (iArr2[i29] == i17) {
                    a0Var3.getClass();
                    a0VarArr2[i29] = a0Var3;
                    identityHashMap.put(a0Var3, Integer.valueOf(i17));
                    z18 = true;
                } else if (iArr[i29] == i17) {
                    d7.a.d(a0Var3 == null);
                }
            }
            if (z18) {
                lVarArr3[i20] = lVar2;
                i16 = i20 + 1;
                if (i20 == 0) {
                    fVar.f27404k = true;
                    if (z17) {
                        ((SparseArray) this.f27448k.f11011a).clear();
                        z13 = true;
                    } else {
                        l[] lVarArr4 = this.f27455r;
                        if (lVarArr4.length == 0 || lVar2 != lVarArr4[0]) {
                            ((SparseArray) this.f27448k.f11011a).clear();
                            z13 = true;
                        }
                    }
                } else {
                    fVar.f27404k = i17 < this.f27456s;
                }
            } else {
                i16 = i20;
            }
            i17++;
            a0VarArr3 = a0VarArr4;
            bVarArr3 = bVarArr2;
            length2 = i24;
            lVarArr2 = lVarArr3;
            length4 = i26;
        }
        System.arraycopy(a0VarArr2, 0, a0VarArr, 0, length2);
        l[] lVarArr5 = (l[]) j0.G(i16, lVarArr2);
        this.f27455r = lVarArr5;
        this.f27449l.getClass();
        this.f27457t = new com.google.android.exoplayer2.ui.b(lVarArr5);
        return j;
    }

    public final void m() {
        int i10 = this.f27452o - 1;
        this.f27452o = i10;
        if (i10 > 0) {
            return;
        }
        int i11 = 0;
        for (l lVar : this.f27454q) {
            lVar.u();
            i11 += lVar.H.f9692a;
        }
        TrackGroup[] trackGroupArr = new TrackGroup[i11];
        int i12 = 0;
        for (l lVar2 : this.f27454q) {
            lVar2.u();
            int i13 = lVar2.H.f9692a;
            int i14 = 0;
            while (i14 < i13) {
                lVar2.u();
                trackGroupArr[i12] = lVar2.H.f9693b[i14];
                i14++;
                i12++;
            }
        }
        this.f27453p = new TrackGroupArray(trackGroupArr);
        this.f27451n.e(this);
    }

    @Override // g6.o
    public final void n() throws IOException {
        for (l lVar : this.f27454q) {
            lVar.C();
            if (lVar.S && !lVar.C) {
                throw c1.a(null, "Loading finished before preparation is complete.");
            }
        }
    }

    @Override // g6.b0
    public final boolean o(long j) {
        if (this.f27453p != null) {
            return this.f27457t.o(j);
        }
        for (l lVar : this.f27454q) {
            if (!lVar.C) {
                lVar.o(lVar.O);
            }
        }
        return false;
    }

    @Override // g6.o
    public final TrackGroupArray q() {
        TrackGroupArray trackGroupArray = this.f27453p;
        trackGroupArray.getClass();
        return trackGroupArray;
    }

    @Override // g6.o
    public final void s(long j, boolean z10) throws Throwable {
        for (l lVar : this.f27455r) {
            if (lVar.B && !lVar.A()) {
                int length = lVar.u.length;
                for (int i10 = 0; i10 < length; i10++) {
                    lVar.u[i10].h(j, z10, lVar.M[i10]);
                }
            }
        }
    }

    @Override // g6.b0
    public final void t(long j) {
        this.f27457t.t(j);
    }
}
