package com.google.android.exoplayer2.source.dash;

import android.util.Pair;
import android.util.SparseArray;
import android.util.SparseIntArray;
import c5.m1;
import c7.c0;
import c7.m;
import c7.w;
import c7.y;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.drm.e;
import com.google.android.exoplayer2.source.TrackGroup;
import com.google.android.exoplayer2.source.TrackGroupArray;
import com.google.android.exoplayer2.source.dash.d.c;
import d7.j0;
import g6.a0;
import g6.b0;
import g6.o;
import g6.u;
import g6.z;
import h5.i;
import i6.h;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import k6.f;
import k6.g;
import k6.j;

/* JADX INFO: loaded from: classes.dex */
public final class b implements o, b0.a<h<com.google.android.exoplayer2.source.dash.a>>, h.b<com.google.android.exoplayer2.source.dash.a> {

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final Pattern f9737x = Pattern.compile("CC([1-4])=(.+)");

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final Pattern f9738y = Pattern.compile("([1-4])=lang:(\\w+)(,.+)?");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f9739a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final com.google.android.exoplayer2.source.dash.a.InterfaceC0085a f9740b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c0 f9741c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final e f9742d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final w f9743e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final j6.a f9744f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final long f9745g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final y f9746h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final m f9747i;
    public final TrackGroupArray j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final a[] f9748k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final a1.h f9749l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final d f9750m;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final u.a f9752o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final com.google.android.exoplayer2.drm.d.a f9753p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public o.a f9754q;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public com.google.android.exoplayer2.ui.b f9757t;
    public k6.c u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f9758v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public List<f> f9759w;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public h<com.google.android.exoplayer2.source.dash.a>[] f9755r = new h[0];

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public j6.f[] f9756s = new j6.f[0];

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final IdentityHashMap<h<com.google.android.exoplayer2.source.dash.a>, d.c> f9751n = new IdentityHashMap<>();

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int[] f9760a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f9761b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f9762c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f9763d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f9764e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int f9765f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final int f9766g;

        public a(int i10, int i11, int[] iArr, int i12, int i13, int i14, int i15) {
            this.f9761b = i10;
            this.f9760a = iArr;
            this.f9762c = i11;
            this.f9764e = i12;
            this.f9765f = i13;
            this.f9766g = i14;
            this.f9763d = i15;
        }
    }

    /* JADX WARN: Code duplicated, block: B:16:0x00cc  */
    public b(int i10, k6.c cVar, j6.a aVar, int i11, c.a aVar2, c0 c0Var, e eVar, com.google.android.exoplayer2.drm.d.a aVar3, w wVar, u.a aVar4, long j, y yVar, m mVar, a1.h hVar, DashMediaSource.c cVar2) {
        int i12;
        int i13;
        int[][] iArr;
        boolean[] zArr;
        Format[] formatArrJ;
        int iMin;
        k6.e eVarB;
        e eVar2 = eVar;
        this.f9739a = i10;
        this.u = cVar;
        this.f9744f = aVar;
        this.f9758v = i11;
        this.f9740b = aVar2;
        this.f9741c = c0Var;
        this.f9742d = eVar2;
        this.f9753p = aVar3;
        this.f9743e = wVar;
        this.f9752o = aVar4;
        this.f9745g = j;
        this.f9746h = yVar;
        this.f9747i = mVar;
        this.f9749l = hVar;
        this.f9750m = new d(cVar, cVar2, mVar);
        h<com.google.android.exoplayer2.source.dash.a>[] hVarArr = this.f9755r;
        hVar.getClass();
        this.f9757t = new com.google.android.exoplayer2.ui.b(hVarArr);
        g gVarB = cVar.b(i11);
        List<f> list = gVarB.f26278d;
        this.f9759w = list;
        List<k6.a> list2 = gVarB.f26277c;
        int size = list2.size();
        SparseIntArray sparseIntArray = new SparseIntArray(size);
        ArrayList arrayList = new ArrayList(size);
        SparseArray sparseArray = new SparseArray(size);
        for (int i14 = 0; i14 < size; i14++) {
            sparseIntArray.put(list2.get(i14).f26235a, i14);
            ArrayList arrayList2 = new ArrayList();
            arrayList2.add(Integer.valueOf(i14));
            arrayList.add(arrayList2);
            sparseArray.put(i14, arrayList2);
        }
        for (int i15 = 0; i15 < size; i15++) {
            k6.a aVar5 = list2.get(i15);
            List<k6.e> list3 = aVar5.f26239e;
            List<k6.e> list4 = aVar5.f26240f;
            k6.e eVarB2 = b("http://dashif.org/guidelines/trickmode", list3);
            eVarB2 = eVarB2 == null ? b("http://dashif.org/guidelines/trickmode", list4) : eVarB2;
            if (eVarB2 != null) {
                try {
                    iMin = sparseIntArray.get(Integer.parseInt(eVarB2.f26269b), -1);
                    iMin = iMin == -1 ? i15 : iMin;
                } catch (NumberFormatException unused) {
                }
            }
            if (iMin == i15 && (eVarB = b("urn:mpeg:dash:adaptation-set-switching:2016", list4)) != null) {
                String str = eVarB.f26269b;
                int i16 = j0.f21513a;
                for (String str2 : str.split(",", -1)) {
                    int i17 = sparseIntArray.get(Integer.parseInt(str2), -1);
                    if (i17 != -1) {
                        iMin = Math.min(iMin, i17);
                    }
                }
            }
            if (iMin != i15) {
                List list5 = (List) sparseArray.get(i15);
                List list6 = (List) sparseArray.get(iMin);
                list6.addAll(list5);
                sparseArray.put(i15, list6);
                arrayList.remove(list5);
            }
        }
        int size2 = arrayList.size();
        int[][] iArr2 = new int[size2][];
        for (int i18 = 0; i18 < size2; i18++) {
            int[] iArrB = s9.a.b((Collection) arrayList.get(i18));
            iArr2[i18] = iArrB;
            Arrays.sort(iArrB);
        }
        boolean[] zArr2 = new boolean[size2];
        Format[][] formatArr = new Format[size2][];
        int i19 = 0;
        int i20 = 0;
        while (i19 < size2) {
            for (int i21 : iArr2[i19]) {
                List<j> list7 = list2.get(i21).f26237c;
                for (int i22 = 0; i22 < list7.size(); i22++) {
                    if (!list7.get(i22).f26291d.isEmpty()) {
                        zArr2[i19] = true;
                        i20++;
                        break;
                    }
                }
            }
            int[] iArr3 = iArr2[i19];
            int length = iArr3.length;
            int i23 = 0;
            while (true) {
                if (i23 >= length) {
                    iArr = iArr2;
                    zArr = zArr2;
                    formatArrJ = new Format[0];
                    break;
                }
                int i24 = iArr3[i23];
                k6.a aVar6 = list2.get(i24);
                List<k6.e> list8 = list2.get(i24).f26238d;
                int[] iArr4 = iArr3;
                int i25 = 0;
                while (i25 < list8.size()) {
                    k6.e eVar3 = list8.get(i25);
                    iArr = iArr2;
                    zArr = zArr2;
                    if ("urn:scte:dash:cc:cea-608:2015".equals(eVar3.f26268a)) {
                        Format.b bVar = new Format.b();
                        bVar.f9448k = "application/cea-608";
                        bVar.f9439a = a0.g.c(new StringBuilder(), aVar6.f26235a, ":cea608");
                        formatArrJ = j(eVar3, f9737x, new Format(bVar));
                        break;
                    }
                    if ("urn:scte:dash:cc:cea-708:2015".equals(eVar3.f26268a)) {
                        Format.b bVar2 = new Format.b();
                        bVar2.f9448k = "application/cea-708";
                        bVar2.f9439a = a0.g.c(new StringBuilder(), aVar6.f26235a, ":cea708");
                        formatArrJ = j(eVar3, f9738y, new Format(bVar2));
                        break;
                    }
                    i25++;
                    iArr2 = iArr;
                    zArr2 = zArr;
                }
                i23++;
                iArr3 = iArr4;
            }
            formatArr[i19] = formatArrJ;
            if (formatArrJ.length != 0) {
                i20++;
            }
            i19++;
            iArr2 = iArr;
            zArr2 = zArr;
        }
        int[][] iArr5 = iArr2;
        boolean[] zArr3 = zArr2;
        int size3 = list.size() + i20 + size2;
        TrackGroup[] trackGroupArr = new TrackGroup[size3];
        a[] aVarArr = new a[size3];
        int i26 = 0;
        int i27 = 0;
        while (i27 < size2) {
            int[] iArr6 = iArr5[i27];
            ArrayList arrayList3 = new ArrayList();
            for (int i28 : iArr6) {
                arrayList3.addAll(list2.get(i28).f26237c);
            }
            int size4 = arrayList3.size();
            Format[] formatArr2 = new Format[size4];
            int i29 = 0;
            while (i29 < size4) {
                int i30 = size2;
                Format format = ((j) arrayList3.get(i29)).f26288a;
                int i31 = i26;
                Class<? extends i> clsC = eVar2.c(format);
                Format.b bVarA = format.a();
                bVarA.D = clsC;
                formatArr2[i29] = new Format(bVarA);
                i29++;
                size2 = i30;
                i26 = i31;
            }
            int i32 = size2;
            int i33 = i26;
            k6.a aVar7 = list2.get(iArr6[0]);
            int i34 = i33 + 1;
            if (zArr3[i27]) {
                i12 = i33 + 2;
            } else {
                i12 = i34;
                i34 = -1;
            }
            if (formatArr[i27].length != 0) {
                i13 = i12 + 1;
            } else {
                i13 = i12;
                i12 = -1;
            }
            trackGroupArr[i33] = new TrackGroup(formatArr2);
            int i35 = i34;
            int i36 = i12;
            aVarArr[i33] = new a(aVar7.f26236b, 0, iArr6, i33, i35, i36, -1);
            int i37 = -1;
            if (i35 != -1) {
                Format.b bVar3 = new Format.b();
                bVar3.f9439a = a0.g.c(new StringBuilder(), aVar7.f26235a, ":emsg");
                bVar3.f9448k = "application/x-emsg";
                trackGroupArr[i35] = new TrackGroup(new Format(bVar3));
                aVarArr[i35] = new a(5, 1, iArr6, i33, -1, -1, -1);
                i37 = -1;
            }
            if (i36 != i37) {
                trackGroupArr[i36] = new TrackGroup(formatArr[i27]);
                aVarArr[i36] = new a(3, 1, iArr6, i33, -1, -1, -1);
            }
            i27++;
            size2 = i32;
            eVar2 = eVar;
            i26 = i13;
            list2 = list2;
        }
        int i38 = 0;
        while (i38 < list.size()) {
            f fVar = list.get(i38);
            Format.b bVar4 = new Format.b();
            bVar4.f9439a = fVar.a();
            bVar4.f9448k = "application/x-emsg";
            trackGroupArr[i26] = new TrackGroup(new Format(bVar4));
            aVarArr[i26] = new a(5, 2, new int[0], -1, -1, -1, i38);
            i38++;
            i26++;
        }
        Pair pairCreate = Pair.create(new TrackGroupArray(trackGroupArr), aVarArr);
        this.j = (TrackGroupArray) pairCreate.first;
        this.f9748k = (a[]) pairCreate.second;
    }

    public static k6.e b(String str, List list) {
        for (int i10 = 0; i10 < list.size(); i10++) {
            k6.e eVar = (k6.e) list.get(i10);
            if (str.equals(eVar.f26268a)) {
                return eVar;
            }
        }
        return null;
    }

    public static Format[] j(k6.e eVar, Pattern pattern, Format format) {
        String str = eVar.f26269b;
        if (str == null) {
            return new Format[]{format};
        }
        int i10 = j0.f21513a;
        String[] strArrSplit = str.split(com.huawei.openalliance.ad.constant.w.aG, -1);
        Format[] formatArr = new Format[strArrSplit.length];
        for (int i11 = 0; i11 < strArrSplit.length; i11++) {
            Matcher matcher = pattern.matcher(strArrSplit[i11]);
            if (!matcher.matches()) {
                return new Format[]{format};
            }
            int i12 = Integer.parseInt(matcher.group(1));
            Format.b bVarA = format.a();
            bVarA.f9439a = format.f9415a + ":" + i12;
            bVarA.C = i12;
            bVarA.f9441c = matcher.group(2);
            formatArr[i11] = new Format(bVarA);
        }
        return formatArr;
    }

    @Override // g6.b0.a
    public final void a(b0 b0Var) {
        this.f9754q.a(this);
    }

    @Override // g6.o
    public final long c(long j) {
        for (h<com.google.android.exoplayer2.source.dash.a> hVar : this.f9755r) {
            hVar.A(j);
        }
        for (j6.f fVar : this.f9756s) {
            int iB = j0.b(fVar.f25562c, j, true);
            fVar.f25566g = iB;
            fVar.f25567h = (fVar.f25563d && iB == fVar.f25562c.length) ? j : -9223372036854775807L;
        }
        return j;
    }

    public final int d(int i10, int[] iArr) {
        int i11 = iArr[i10];
        if (i11 != -1) {
            a[] aVarArr = this.f9748k;
            int i12 = aVarArr[i11].f9764e;
            for (int i13 = 0; i13 < iArr.length; i13++) {
                int i14 = iArr[i13];
                if (i14 == i12 && aVarArr[i14].f9762c == 0) {
                    return i13;
                }
            }
        }
        return -1;
    }

    @Override // g6.o
    public final long f(long j, m1 m1Var) {
        for (h<com.google.android.exoplayer2.source.dash.a> hVar : this.f9755r) {
            if (hVar.f24375a == 2) {
                return hVar.f24379e.f(j, m1Var);
            }
        }
        return j;
    }

    @Override // g6.b0
    public final long g() {
        return this.f9757t.g();
    }

    @Override // g6.o
    public final void h(o.a aVar, long j) {
        this.f9754q = aVar;
        aVar.e(this);
    }

    @Override // g6.b0
    public final long i() {
        return this.f9757t.i();
    }

    @Override // g6.b0
    public final boolean isLoading() {
        return this.f9757t.isLoading();
    }

    @Override // g6.o
    public final long k() {
        return -9223372036854775807L;
    }

    /* JADX WARN: Code duplicated, block: B:124:0x0231  */
    @Override // g6.o
    public final long l(com.google.android.exoplayer2.trackselection.b[] bVarArr, boolean[] zArr, a0[] a0VarArr, boolean[] zArr2, long j) throws Throwable {
        int i10;
        boolean z10;
        int[] iArr;
        int i11;
        int[] iArr2;
        TrackGroup trackGroup;
        int i12;
        TrackGroup trackGroup2;
        int i13;
        d.c cVar;
        boolean z11;
        int[] iArr3 = new int[bVarArr.length];
        int i14 = 0;
        while (true) {
            i10 = -1;
            if (i14 >= bVarArr.length) {
                break;
            }
            com.google.android.exoplayer2.trackselection.b bVar = bVarArr[i14];
            if (bVar != null) {
                iArr3[i14] = this.j.a(bVar.i());
            } else {
                iArr3[i14] = -1;
            }
            i14++;
        }
        for (int i15 = 0; i15 < bVarArr.length; i15++) {
            if (bVarArr[i15] == null || !zArr[i15]) {
                a0 a0Var = a0VarArr[i15];
                if (a0Var instanceof h) {
                    ((h) a0Var).z(this);
                } else if (a0Var instanceof h.a) {
                    h.a aVar = (h.a) a0Var;
                    h hVar = h.this;
                    boolean[] zArr3 = hVar.f24378d;
                    int i16 = aVar.f24398c;
                    d7.a.d(zArr3[i16]);
                    hVar.f24378d[i16] = false;
                }
                a0VarArr[i15] = null;
            }
        }
        int i17 = 0;
        while (true) {
            z10 = true;
            if (i17 >= bVarArr.length) {
                break;
            }
            a0 a0Var2 = a0VarArr[i17];
            if ((a0Var2 instanceof g6.h) || (a0Var2 instanceof h.a)) {
                int iD = d(i17, iArr3);
                if (iD == -1) {
                    z11 = a0VarArr[i17] instanceof g6.h;
                } else {
                    a0 a0Var3 = a0VarArr[i17];
                    z11 = (a0Var3 instanceof h.a) && ((h.a) a0Var3).f24396a == a0VarArr[iD];
                }
                if (!z11) {
                    a0 a0Var4 = a0VarArr[i17];
                    if (a0Var4 instanceof h.a) {
                        h.a aVar2 = (h.a) a0Var4;
                        h hVar2 = h.this;
                        boolean[] zArr4 = hVar2.f24378d;
                        int i18 = aVar2.f24398c;
                        d7.a.d(zArr4[i18]);
                        hVar2.f24378d[i18] = false;
                    }
                    a0VarArr[i17] = null;
                }
            }
            i17++;
        }
        int i19 = 0;
        while (i19 < bVarArr.length) {
            com.google.android.exoplayer2.trackselection.b bVar2 = bVarArr[i19];
            if (bVar2 == null) {
                i11 = i19;
                iArr2 = iArr3;
            } else {
                a0 a0Var5 = a0VarArr[i19];
                if (a0Var5 == null) {
                    zArr2[i19] = z10;
                    a aVar3 = this.f9748k[iArr3[i19]];
                    int i20 = aVar3.f9762c;
                    if (i20 == 0) {
                        int i21 = aVar3.f9765f;
                        boolean z12 = i21 != i10;
                        if (z12) {
                            trackGroup = this.j.f9693b[i21];
                            i12 = 1;
                        } else {
                            trackGroup = null;
                            i12 = 0;
                        }
                        int i22 = aVar3.f9766g;
                        boolean z13 = i22 != i10;
                        if (z13) {
                            trackGroup2 = this.j.f9693b[i22];
                            i12 += trackGroup2.f9688a;
                        } else {
                            trackGroup2 = null;
                        }
                        Format[] formatArr = new Format[i12];
                        int[] iArr4 = new int[i12];
                        if (z12) {
                            formatArr[0] = trackGroup.f9689b[0];
                            iArr4[0] = 5;
                            i13 = 1;
                        } else {
                            i13 = 0;
                        }
                        ArrayList arrayList = new ArrayList();
                        if (z13) {
                            for (int i23 = 0; i23 < trackGroup2.f9688a; i23++) {
                                Format format = trackGroup2.f9689b[i23];
                                formatArr[i13] = format;
                                iArr4[i13] = 3;
                                arrayList.add(format);
                                i13++;
                            }
                        }
                        if (this.u.f26248d && z12) {
                            d dVar = this.f9750m;
                            cVar = dVar.new c(dVar.f9787a);
                        } else {
                            cVar = null;
                        }
                        i11 = i19;
                        iArr2 = iArr3;
                        d.c cVar2 = cVar;
                        h<com.google.android.exoplayer2.source.dash.a> hVar3 = new h<>(aVar3.f9761b, iArr4, formatArr, this.f9740b.a(this.f9746h, this.u, this.f9744f, this.f9758v, aVar3.f9760a, bVar2, aVar3.f9761b, this.f9745g, z12, arrayList, cVar, this.f9741c), this, this.f9747i, j, this.f9742d, this.f9753p, this.f9743e, this.f9752o);
                        synchronized (this) {
                            this.f9751n.put(hVar3, cVar2);
                        }
                        a0VarArr[i11] = hVar3;
                    } else {
                        i11 = i19;
                        iArr2 = iArr3;
                        if (i20 == 2) {
                            a0VarArr[i11] = new j6.f(this.f9759w.get(aVar3.f9763d), bVar2.i().f9689b[0], this.u.f26248d);
                        }
                    }
                } else {
                    i11 = i19;
                    iArr2 = iArr3;
                    if (a0Var5 instanceof h) {
                        ((com.google.android.exoplayer2.source.dash.a) ((h) a0Var5).f24379e).b(bVar2);
                    }
                }
            }
            i19 = i11 + 1;
            iArr3 = iArr2;
            i10 = -1;
            z10 = true;
        }
        int[] iArr5 = iArr3;
        int i24 = 0;
        while (i24 < bVarArr.length) {
            if (a0VarArr[i24] != null || bVarArr[i24] == null) {
                iArr = iArr5;
            } else {
                a aVar4 = this.f9748k[iArr5[i24]];
                if (aVar4.f9762c == 1) {
                    iArr = iArr5;
                    int iD2 = d(i24, iArr);
                    if (iD2 == -1) {
                        a0VarArr[i24] = new g6.h();
                    } else {
                        h hVar4 = (h) a0VarArr[iD2];
                        int i25 = aVar4.f9761b;
                        boolean[] zArr5 = hVar4.f24378d;
                        z[] zVarArr = hVar4.f24387n;
                        int i26 = 0;
                        while (true) {
                            if (i26 >= zVarArr.length) {
                                throw new IllegalStateException();
                            }
                            if (hVar4.f24376b[i26] == i25) {
                                d7.a.d(!zArr5[i26]);
                                zArr5[i26] = true;
                                zVarArr[i26].E(j, true);
                                a0VarArr[i24] = new h.a(hVar4, zVarArr[i26], i26);
                                break;
                            }
                            i26++;
                        }
                    }
                } else {
                    iArr = iArr5;
                }
            }
            i24++;
            iArr5 = iArr;
        }
        ArrayList arrayList2 = new ArrayList();
        ArrayList arrayList3 = new ArrayList();
        for (a0 a0Var6 : a0VarArr) {
            if (a0Var6 instanceof h) {
                arrayList2.add((h) a0Var6);
            } else if (a0Var6 instanceof j6.f) {
                arrayList3.add((j6.f) a0Var6);
            }
        }
        h<com.google.android.exoplayer2.source.dash.a>[] hVarArr = new h[arrayList2.size()];
        this.f9755r = hVarArr;
        arrayList2.toArray(hVarArr);
        j6.f[] fVarArr = new j6.f[arrayList3.size()];
        this.f9756s = fVarArr;
        arrayList3.toArray(fVarArr);
        a1.h hVar5 = this.f9749l;
        h<com.google.android.exoplayer2.source.dash.a>[] hVarArr2 = this.f9755r;
        hVar5.getClass();
        this.f9757t = new com.google.android.exoplayer2.ui.b(hVarArr2);
        return j;
    }

    @Override // g6.o
    public final void n() throws IOException {
        this.f9746h.a();
    }

    @Override // g6.b0
    public final boolean o(long j) {
        return this.f9757t.o(j);
    }

    @Override // g6.o
    public final TrackGroupArray q() {
        return this.j;
    }

    @Override // g6.o
    public final void s(long j, boolean z10) {
        for (h<com.google.android.exoplayer2.source.dash.a> hVar : this.f9755r) {
            hVar.s(j, z10);
        }
    }

    @Override // g6.b0
    public final void t(long j) {
        this.f9757t.t(j);
    }
}
