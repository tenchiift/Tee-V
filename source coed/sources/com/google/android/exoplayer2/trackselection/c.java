package com.google.android.exoplayer2.trackselection;

import android.util.Pair;
import android.util.SparseArray;
import android.util.SparseBooleanArray;
import b7.e;
import b7.h;
import b7.i;
import c5.k1;
import c5.l1;
import c5.m;
import c5.q1;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.source.TrackGroup;
import com.google.android.exoplayer2.source.TrackGroupArray;
import d7.j0;
import d7.s;
import g6.q;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import q9.g;
import q9.g0;
import q9.h0;
import q9.l0;
import q9.n;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public a f10094c;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f10095a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int[] f10096b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final TrackGroupArray[] f10097c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int[] f10098d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int[][][] f10099e;

        public a(int[] iArr, TrackGroupArray[] trackGroupArrayArr, int[] iArr2, int[][][] iArr3) {
            this.f10096b = iArr;
            this.f10097c = trackGroupArrayArr;
            this.f10099e = iArr3;
            this.f10098d = iArr2;
            this.f10095a = iArr.length;
        }

        public final int a(int i10) {
            int iMax = 0;
            for (int i11 = 0; i11 < this.f10095a; i11++) {
                if (this.f10096b[i11] == i10) {
                    int iMax2 = 0;
                    for (int[] iArr : this.f10099e[i11]) {
                        for (int i12 : iArr) {
                            int i13 = i12 & 7;
                            int i14 = 1;
                            if (i13 != 0 && i13 != 1 && i13 != 2) {
                                if (i13 != 3) {
                                    if (i13 != 4) {
                                        throw new IllegalStateException();
                                    }
                                    iMax2 = 3;
                                    break;
                                }
                                i14 = 2;
                            }
                            iMax2 = Math.max(iMax2, i14);
                        }
                    }
                    iMax = Math.max(iMax, iMax2);
                }
            }
            return iMax;
        }
    }

    @Override // b7.h
    public final void a(Object obj) {
        this.f10094c = (a) obj;
    }

    /* JADX WARN: Code duplicated, block: B:253:0x0563  */
    /* JADX WARN: Code duplicated, block: B:281:0x05d6  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @Override // b7.h
    public final i b(k1[] k1VarArr, TrackGroupArray trackGroupArray, q.a aVar, q1 q1Var) throws m {
        int i10;
        boolean z10;
        b aVar2;
        c7.d dVar;
        int[] iArr;
        int i11;
        Object obj;
        int i12;
        int[][][] iArr2;
        Pair pairCreate;
        int i13;
        TrackGroup trackGroup;
        int[][] iArr3;
        TrackGroupArray[] trackGroupArrayArr;
        int[] iArr4;
        int i14;
        String str;
        DefaultTrackSelector.a aVar3;
        int[] iArr5;
        TrackGroupArray trackGroupArray2 = trackGroupArray;
        int[] iArr6 = new int[k1VarArr.length + 1];
        int length = k1VarArr.length + 1;
        TrackGroup[][] trackGroupArr = new TrackGroup[length][];
        int[][][] iArr7 = new int[k1VarArr.length + 1][][];
        char c10 = 0;
        for (int i15 = 0; i15 < length; i15++) {
            int i16 = trackGroupArray2.f9692a;
            trackGroupArr[i15] = new TrackGroup[i16];
            iArr7[i15] = new int[i16][];
        }
        int length2 = k1VarArr.length;
        int[] iArr8 = new int[length2];
        for (int i17 = 0; i17 < length2; i17++) {
            iArr8[i17] = k1VarArr[i17].supportsMixedMimeTypeAdaptation();
        }
        int i18 = 0;
        while (i18 < trackGroupArray2.f9692a) {
            TrackGroup trackGroup2 = trackGroupArray2.f9693b[i18];
            Format[] formatArr = trackGroup2.f9689b;
            int i19 = trackGroup2.f9688a;
            boolean z11 = s.h(formatArr[c10].f9425l) == 5;
            int length3 = k1VarArr.length;
            int i20 = 0;
            int i21 = 0;
            boolean z12 = true;
            while (i21 < k1VarArr.length) {
                k1 k1Var = k1VarArr[i21];
                int iMax = 0;
                int i22 = 0;
                while (i22 < i19) {
                    iMax = Math.max(iMax, k1Var.supportsFormat(formatArr[i22]) & 7);
                    i22++;
                    iArr6 = iArr6;
                }
                int[] iArr9 = iArr6;
                boolean z13 = iArr9[i21] == 0;
                if (iMax > i20 || (iMax == i20 && z11 && !z12 && z13)) {
                    i20 = iMax;
                    z12 = z13;
                    length3 = i21;
                }
                i21++;
                iArr6 = iArr9;
            }
            int[] iArr10 = iArr6;
            if (length3 == k1VarArr.length) {
                iArr5 = new int[i19];
            } else {
                k1 k1Var2 = k1VarArr[length3];
                int[] iArr11 = new int[i19];
                for (int i23 = 0; i23 < i19; i23++) {
                    iArr11[i23] = k1Var2.supportsFormat(formatArr[i23]);
                }
                iArr5 = iArr11;
            }
            int i24 = iArr10[length3];
            trackGroupArr[length3][i24] = trackGroup2;
            iArr7[length3][i24] = iArr5;
            iArr10[length3] = i24 + 1;
            i18++;
            trackGroupArray2 = trackGroupArray;
            iArr6 = iArr10;
            c10 = 0;
        }
        int[] iArr12 = iArr6;
        TrackGroupArray[] trackGroupArrayArr2 = new TrackGroupArray[k1VarArr.length];
        String[] strArr = new String[k1VarArr.length];
        int[] iArr13 = new int[k1VarArr.length];
        for (int i25 = 0; i25 < k1VarArr.length; i25++) {
            int i26 = iArr12[i25];
            trackGroupArrayArr2[i25] = new TrackGroupArray((TrackGroup[]) j0.G(i26, trackGroupArr[i25]));
            iArr7[i25] = (int[][]) j0.G(i26, iArr7[i25]);
            strArr[i25] = k1VarArr[i25].getName();
            iArr13[i25] = k1VarArr[i25].getTrackType();
        }
        new TrackGroupArray((TrackGroup[]) j0.G(iArr12[k1VarArr.length], trackGroupArr[k1VarArr.length]));
        a aVar4 = new a(iArr13, trackGroupArrayArr2, iArr8, iArr7);
        DefaultTrackSelector defaultTrackSelector = (DefaultTrackSelector) this;
        DefaultTrackSelector.Parameters parameters = defaultTrackSelector.f9994e.get();
        int i27 = aVar4.f10095a;
        b.a[] aVarArr = new b.a[i27];
        boolean z14 = false;
        boolean z15 = false;
        for (int i28 = 0; i28 < i27; i28++) {
            if (2 == iArr13[i28]) {
                if (!z14) {
                    b.a aVarI = defaultTrackSelector.i(trackGroupArrayArr2[i28], iArr7[i28], iArr8[i28], parameters);
                    aVarArr[i28] = aVarI;
                    z14 = aVarI != null;
                }
                z15 = (trackGroupArrayArr2[i28].f9692a > 0) | z15;
            }
        }
        Object obj2 = null;
        int i29 = -1;
        int i30 = 0;
        String str2 = null;
        DefaultTrackSelector.a aVar5 = null;
        while (i30 < i27) {
            if (1 == iArr13[i30]) {
                i14 = i30;
                trackGroupArrayArr = trackGroupArrayArr2;
                aVar3 = aVar5;
                str = str2;
                iArr4 = iArr13;
                Pair<b.a, DefaultTrackSelector.a> pairH = defaultTrackSelector.h(trackGroupArrayArr2[i30], iArr7[i14], iArr8[i14], parameters, parameters.G || !z15);
                if (pairH != null && (aVar3 == null || ((DefaultTrackSelector.a) pairH.second).compareTo(aVar3) > 0)) {
                    if (i29 != -1) {
                        aVarArr[i29] = null;
                    }
                    b.a aVar6 = (b.a) pairH.first;
                    aVarArr[i14] = aVar6;
                    str2 = aVar6.f10092a.f9689b[aVar6.f10093b[0]].f9417c;
                    aVar5 = (DefaultTrackSelector.a) pairH.second;
                    i29 = i14;
                }
                i30 = i14 + 1;
                iArr13 = iArr4;
                trackGroupArrayArr2 = trackGroupArrayArr;
            } else {
                trackGroupArrayArr = trackGroupArrayArr2;
                iArr4 = iArr13;
                i14 = i30;
                str = str2;
                aVar3 = aVar5;
            }
            aVar5 = aVar3;
            str2 = str;
            i30 = i14 + 1;
            iArr13 = iArr4;
            trackGroupArrayArr2 = trackGroupArrayArr;
        }
        TrackGroupArray[] trackGroupArrayArr3 = trackGroupArrayArr2;
        int[] iArr14 = iArr13;
        String str3 = str2;
        DefaultTrackSelector.d dVar2 = null;
        int i31 = 0;
        int i32 = -1;
        while (i31 < i27) {
            int i33 = iArr14[i31];
            if (i33 == 1 || i33 == 2) {
                i12 = i31;
                iArr2 = iArr7;
            } else if (i33 != 3) {
                TrackGroupArray trackGroupArray3 = trackGroupArrayArr3[i31];
                int[][] iArr15 = iArr7[i31];
                TrackGroup trackGroup3 = null;
                DefaultTrackSelector.b bVar = null;
                int i34 = 0;
                int i35 = 0;
                while (i34 < trackGroupArray3.f9692a) {
                    TrackGroup trackGroup4 = trackGroupArray3.f9693b[i34];
                    int[] iArr16 = iArr15[i34];
                    int i36 = i31;
                    int[][][] iArr17 = iArr7;
                    DefaultTrackSelector.b bVar2 = bVar;
                    TrackGroup trackGroup5 = trackGroup3;
                    int i37 = i35;
                    int i38 = 0;
                    while (i38 < trackGroup4.f9688a) {
                        TrackGroupArray trackGroupArray4 = trackGroupArray3;
                        if (DefaultTrackSelector.e(iArr16[i38], parameters.E)) {
                            trackGroup = trackGroup4;
                            DefaultTrackSelector.b bVar3 = new DefaultTrackSelector.b(trackGroup4.f9689b[i38], iArr16[i38]);
                            if (bVar2 != null) {
                                iArr3 = iArr15;
                                if (n.f31560a.c(bVar3.f10017b, bVar2.f10017b).c(bVar3.f10016a, bVar2.f10016a).e() > 0) {
                                }
                            } else {
                                iArr3 = iArr15;
                            }
                            bVar2 = bVar3;
                            i37 = i38;
                            trackGroup5 = trackGroup;
                        } else {
                            trackGroup = trackGroup4;
                            iArr3 = iArr15;
                        }
                        i38++;
                        trackGroupArray3 = trackGroupArray4;
                        trackGroup4 = trackGroup;
                        iArr15 = iArr3;
                    }
                    i34++;
                    i35 = i37;
                    trackGroup3 = trackGroup5;
                    iArr7 = iArr17;
                    bVar = bVar2;
                    i31 = i36;
                }
                i12 = i31;
                iArr2 = iArr7;
                aVarArr[i12] = trackGroup3 == null ? null : new b.a(trackGroup3, new int[]{i35}, 0);
            } else {
                i12 = i31;
                iArr2 = iArr7;
                TrackGroupArray trackGroupArray5 = trackGroupArrayArr3[i12];
                int[][] iArr18 = iArr2[i12];
                TrackGroup trackGroup6 = null;
                DefaultTrackSelector.d dVar3 = null;
                int i39 = 0;
                int i40 = -1;
                while (i39 < trackGroupArray5.f9692a) {
                    TrackGroup trackGroup7 = trackGroupArray5.f9693b[i39];
                    int[] iArr19 = iArr18[i39];
                    TrackGroupArray trackGroupArray6 = trackGroupArray5;
                    int[][] iArr20 = iArr18;
                    DefaultTrackSelector.d dVar4 = dVar3;
                    TrackGroup trackGroup8 = trackGroup6;
                    int i41 = i40;
                    int i42 = 0;
                    while (i42 < trackGroup7.f9688a) {
                        int i43 = i39;
                        if (DefaultTrackSelector.e(iArr19[i42], parameters.E)) {
                            i13 = i42;
                            DefaultTrackSelector.d dVar5 = new DefaultTrackSelector.d(trackGroup7.f9689b[i42], parameters, iArr19[i13], str3);
                            if (dVar5.f10022a && (dVar4 == null || dVar5.compareTo(dVar4) > 0)) {
                                dVar4 = dVar5;
                                trackGroup8 = trackGroup7;
                                i41 = i13;
                            }
                        } else {
                            i13 = i42;
                        }
                        i42 = i13 + 1;
                        i39 = i43;
                    }
                    i39++;
                    i40 = i41;
                    trackGroup6 = trackGroup8;
                    iArr18 = iArr20;
                    dVar3 = dVar4;
                    trackGroupArray5 = trackGroupArray6;
                }
                if (trackGroup6 == null) {
                    pairCreate = null;
                } else {
                    b.a aVar7 = new b.a(trackGroup6, new int[]{i40}, 0);
                    dVar3.getClass();
                    pairCreate = Pair.create(aVar7, dVar3);
                }
                if (pairCreate != null && (dVar2 == null || ((DefaultTrackSelector.d) pairCreate.second).compareTo(dVar2) > 0)) {
                    if (i32 != -1) {
                        aVarArr[i32] = null;
                    }
                    aVarArr[i12] = (b.a) pairCreate.first;
                    dVar2 = (DefaultTrackSelector.d) pairCreate.second;
                    i32 = i12;
                }
            }
            i31 = i12 + 1;
            iArr7 = iArr2;
        }
        int[][][] iArr21 = iArr7;
        for (int i44 = 0; i44 < i27; i44++) {
            SparseBooleanArray sparseBooleanArray = parameters.I;
            SparseArray<Map<TrackGroupArray, DefaultTrackSelector.SelectionOverride>> sparseArray = parameters.H;
            if (sparseBooleanArray.get(i44)) {
                aVarArr[i44] = null;
            } else {
                TrackGroupArray trackGroupArray7 = trackGroupArrayArr3[i44];
                Map<TrackGroupArray, DefaultTrackSelector.SelectionOverride> map = sparseArray.get(i44);
                if (map != null && map.containsKey(trackGroupArray7)) {
                    Map<TrackGroupArray, DefaultTrackSelector.SelectionOverride> map2 = sparseArray.get(i44);
                    DefaultTrackSelector.SelectionOverride selectionOverride = map2 != null ? map2.get(trackGroupArray7) : null;
                    aVarArr[i44] = selectionOverride == null ? null : new b.a(trackGroupArray7.f9693b[selectionOverride.f9999a], selectionOverride.f10000b, selectionOverride.f10002d);
                }
            }
        }
        c7.d dVar6 = defaultTrackSelector.f4560b;
        dVar6.getClass();
        defaultTrackSelector.f9993d.getClass();
        ArrayList arrayList = new ArrayList();
        int i45 = 0;
        while (i45 < aVarArr.length) {
            b.a aVar8 = aVarArr[i45];
            if (aVar8 == null || aVar8.f10093b.length <= 1) {
                obj = obj2;
                arrayList.add(obj);
            } else {
                r.b bVar4 = r.f31581b;
                r.a aVar9 = new r.a();
                aVar9.b(new com.google.android.exoplayer2.trackselection.a.C0089a(0L, 0L));
                arrayList.add(aVar9);
                obj = obj2;
            }
            i45++;
            obj2 = obj;
        }
        int length4 = aVarArr.length;
        long[][] jArr = new long[length4][];
        for (int i46 = 0; i46 < aVarArr.length; i46++) {
            b.a aVar10 = aVarArr[i46];
            if (aVar10 == null) {
                jArr[i46] = new long[0];
            } else {
                int[] iArr22 = aVar10.f10093b;
                jArr[i46] = new long[iArr22.length];
                for (int i47 = 0; i47 < iArr22.length; i47++) {
                    jArr[i46][i47] = aVar10.f10092a.f9689b[iArr22[i47]].f9422h;
                }
                Arrays.sort(jArr[i46]);
            }
        }
        int[] iArr23 = new int[length4];
        long[] jArr2 = new long[length4];
        for (int i48 = 0; i48 < length4; i48++) {
            long[] jArr3 = jArr[i48];
            jArr2[i48] = jArr3.length == 0 ? 0L : jArr3[0];
        }
        com.google.android.exoplayer2.trackselection.a.q(arrayList, jArr2);
        q9.j0 j0Var = q9.j0.f31520a;
        j0Var.getClass();
        a4.b.g(2, "expectedValuesPerKey");
        TreeMap treeMap = new TreeMap(j0Var);
        g0 g0Var = new g0();
        h0 h0Var = new h0();
        if (!treeMap.isEmpty()) {
            throw new IllegalArgumentException();
        }
        h0Var.f31478d = treeMap;
        h0Var.f31517f = g0Var;
        int i49 = 0;
        while (i49 < length4) {
            long[] jArr4 = jArr[i49];
            if (jArr4.length <= 1) {
                dVar = dVar6;
                i11 = length4;
                iArr = iArr23;
            } else {
                int length5 = jArr4.length;
                double[] dArr = new double[length5];
                int i50 = 0;
                while (true) {
                    long[] jArr5 = jArr[i49];
                    dVar = dVar6;
                    double dLog = 0.0d;
                    if (i50 >= jArr5.length) {
                        break;
                    }
                    int i51 = length4;
                    int[] iArr24 = iArr23;
                    long j = jArr5[i50];
                    if (j != -1) {
                        dLog = Math.log(j);
                    }
                    dArr[i50] = dLog;
                    i50++;
                    length4 = i51;
                    iArr23 = iArr24;
                    dVar6 = dVar;
                }
                int i52 = length4;
                iArr = iArr23;
                int i53 = length5 - 1;
                double d10 = dArr[i53] - dArr[0];
                int i54 = 0;
                while (i54 < i53) {
                    double d11 = dArr[i54];
                    i54++;
                    Object objValueOf = Double.valueOf(d10 == 0.0d ? 1.0d : (((d11 + dArr[i54]) * 0.5d) - dArr[0]) / d10);
                    int i55 = i52;
                    Integer numValueOf = Integer.valueOf(i49);
                    double d12 = d10;
                    Map<K, Collection<V>> map3 = h0Var.f31478d;
                    Collection collection = (Collection) map3.get(objValueOf);
                    if (collection == null) {
                        List list = (List) h0Var.f31517f.k();
                        if (!list.add(numValueOf)) {
                            throw new AssertionError("New Collection violated the Collection spec");
                        }
                        h0Var.f31479e++;
                        map3.put((K) objValueOf, list);
                    } else if (collection.add(numValueOf)) {
                        h0Var.f31479e++;
                    }
                    i52 = i55;
                    d10 = d12;
                }
                i11 = i52;
            }
            i49++;
            iArr23 = iArr;
            length4 = i11;
            dVar6 = dVar;
        }
        c7.d dVar7 = dVar6;
        int[] iArr25 = iArr23;
        Collection aVar11 = h0Var.f31513b;
        if (aVar11 == null) {
            aVar11 = new g.a(h0Var);
            h0Var.f31513b = aVar11;
        }
        r rVarH = r.H(aVar11);
        for (int i56 = 0; i56 < rVarH.size(); i56++) {
            int iIntValue = ((Integer) rVarH.get(i56)).intValue();
            int i57 = iArr25[iIntValue] + 1;
            iArr25[iIntValue] = i57;
            jArr2[iIntValue] = jArr[iIntValue][i57];
            com.google.android.exoplayer2.trackselection.a.q(arrayList, jArr2);
        }
        for (int i58 = 0; i58 < aVarArr.length; i58++) {
            if (arrayList.get(i58) != null) {
                jArr2[i58] = jArr2[i58] * 2;
            }
        }
        com.google.android.exoplayer2.trackselection.a.q(arrayList, jArr2);
        r.a aVar12 = new r.a();
        for (int i59 = 0; i59 < arrayList.size(); i59++) {
            r.a aVar13 = (r.a) arrayList.get(i59);
            aVar12.b(aVar13 == null ? l0.f31543e : aVar13.c());
        }
        l0 l0VarC = aVar12.c();
        b[] bVarArr = new b[aVarArr.length];
        for (int i60 = 0; i60 < aVarArr.length; i60++) {
            b.a aVar14 = aVarArr[i60];
            if (aVar14 != null) {
                int[] iArr26 = aVar14.f10093b;
                if (iArr26.length != 0) {
                    if (iArr26.length == 1) {
                        aVar2 = new e(aVar14.f10092a, new int[]{iArr26[0]});
                    } else {
                        long j10 = 25000;
                        aVar2 = new com.google.android.exoplayer2.trackselection.a(aVar14.f10092a, iArr26, dVar7, 10000, j10, j10, (r) l0VarC.get(i60));
                    }
                    bVarArr[i60] = aVar2;
                }
            }
        }
        l1[] l1VarArr = new l1[i27];
        for (int i61 = 0; i61 < i27; i61++) {
            l1VarArr[i61] = (parameters.I.get(i61) || (iArr14[i61] != 7 && bVarArr[i61] == null)) ? null : l1.f5090b;
        }
        if (parameters.F) {
            int i62 = -1;
            int i63 = -1;
            int i64 = 0;
            while (true) {
                if (i64 >= i27) {
                    i10 = -1;
                    z10 = true;
                    break;
                }
                int i65 = iArr14[i64];
                b bVar5 = bVarArr[i64];
                if (i65 != 1 && i65 != 2) {
                    break;
                    break;
                }
                if (bVar5 == null) {
                    break;
                    break;
                }
                int[][] iArr27 = iArr21[i64];
                int iA = trackGroupArrayArr3[i64].a(bVar5.i());
                int i66 = 0;
                while (true) {
                    if (i66 >= bVar5.length()) {
                        if (i65 != 1) {
                            i10 = -1;
                            if (i62 == -1) {
                                i62 = i64;
                                break;
                            }
                            z10 = false;
                            break;
                        }
                        i10 = -1;
                        if (i63 == -1) {
                            i63 = i64;
                            break;
                        }
                        z10 = false;
                        break;
                    }
                    if ((iArr27[iA][bVar5.e(i66)] & 32) != 32) {
                        break;
                    }
                    i66++;
                }
                i64++;
            }
            if (z10 & ((i63 == i10 || i62 == i10) ? false : true)) {
                l1 l1Var = new l1(true);
                l1VarArr[i63] = l1Var;
                l1VarArr[i62] = l1Var;
            }
        }
        Pair pairCreate2 = Pair.create(l1VarArr, bVarArr);
        return new i((l1[]) pairCreate2.first, (b[]) pairCreate2.second, aVar4);
    }
}
