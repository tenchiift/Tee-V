package vd;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.RandomAccess;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes3.dex */
public final class x extends dc.d<h> implements RandomAccess {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h[] f35455a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int[] f35456b;

    public static final class a {
        public static void a(long j, e eVar, int i10, ArrayList arrayList, int i11, int i12, ArrayList arrayList2) throws IOException {
            int i13;
            int i14;
            ArrayList arrayList3;
            long j10;
            int i15;
            int i16 = i10;
            ArrayList arrayList4 = arrayList;
            ArrayList arrayList5 = arrayList2;
            if (i11 >= i12) {
                throw new IllegalArgumentException("Failed requirement.");
            }
            for (int i17 = i11; i17 < i12; i17++) {
                if (((h) arrayList4.get(i17)).p() < i16) {
                    throw new IllegalArgumentException("Failed requirement.");
                }
            }
            h hVar = (h) arrayList.get(i11);
            h hVar2 = (h) arrayList4.get(i12 - 1);
            if (i16 == hVar.p()) {
                int iIntValue = ((Number) arrayList5.get(i11)).intValue();
                int i18 = i11 + 1;
                h hVar3 = (h) arrayList4.get(i18);
                i13 = i18;
                i14 = iIntValue;
                hVar = hVar3;
            } else {
                i13 = i11;
                i14 = -1;
            }
            if (hVar.v(i16) == hVar2.v(i16)) {
                int iMin = Math.min(hVar.p(), hVar2.p());
                int i19 = 0;
                for (int i20 = i16; i20 < iMin && hVar.v(i20) == hVar2.v(i20); i20++) {
                    i19++;
                }
                long j11 = 4;
                long j12 = (eVar.f35400b / j11) + j + ((long) 2) + ((long) i19) + 1;
                eVar.v(-i19);
                eVar.v(i14);
                int i21 = i16 + i19;
                while (i16 < i21) {
                    eVar.v(hVar.v(i16) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                    i16++;
                }
                if (i13 + 1 == i12) {
                    if (i21 != ((h) arrayList4.get(i13)).p()) {
                        throw new IllegalStateException("Check failed.");
                    }
                    eVar.v(((Number) arrayList5.get(i13)).intValue());
                    return;
                } else {
                    e eVar2 = new e();
                    eVar.v(((int) ((eVar2.f35400b / j11) + j12)) * (-1));
                    a(j12, eVar2, i21, arrayList4, i13, i12, arrayList5);
                    eVar.O(eVar2);
                    return;
                }
            }
            int i22 = 1;
            for (int i23 = i13 + 1; i23 < i12; i23++) {
                if (((h) arrayList4.get(i23 - 1)).v(i16) != ((h) arrayList4.get(i23)).v(i16)) {
                    i22++;
                }
            }
            long j13 = 4;
            long j14 = (eVar.f35400b / j13) + j + ((long) 2) + ((long) (i22 * 2));
            eVar.v(i22);
            eVar.v(i14);
            for (int i24 = i13; i24 < i12; i24++) {
                int iV = ((h) arrayList4.get(i24)).v(i16);
                if (i24 == i13 || iV != ((h) arrayList4.get(i24 - 1)).v(i16)) {
                    eVar.v(iV & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                }
            }
            e eVar3 = new e();
            int i25 = i13;
            while (i25 < i12) {
                byte bV = ((h) arrayList4.get(i25)).v(i16);
                int i26 = i25 + 1;
                int i27 = i26;
                while (true) {
                    if (i27 >= i12) {
                        i27 = i12;
                        break;
                    } else if (bV != ((h) arrayList4.get(i27)).v(i16)) {
                        break;
                    } else {
                        i27++;
                    }
                }
                if (i26 == i27 && i16 + 1 == ((h) arrayList4.get(i25)).p()) {
                    eVar.v(((Number) arrayList5.get(i25)).intValue());
                    arrayList3 = arrayList5;
                    j10 = j14;
                    i15 = i27;
                } else {
                    eVar.v(((int) ((eVar3.f35400b / j13) + j14)) * (-1));
                    arrayList3 = arrayList5;
                    j10 = j14;
                    i15 = i27;
                    a(j10, eVar3, i16 + 1, arrayList, i25, i15, arrayList3);
                    arrayList4 = arrayList;
                }
                j14 = j10;
                i25 = i15;
                arrayList5 = arrayList3;
            }
            eVar.O(eVar3);
        }

        public static x b(h... hVarArr) throws IOException {
            if (hVarArr.length == 0) {
                return new x(new h[0], new int[]{0, -1});
            }
            ArrayList arrayList = new ArrayList(new dc.h(hVarArr, false));
            dc.p.R(arrayList);
            int size = arrayList.size();
            ArrayList arrayList2 = new ArrayList(size);
            for (int i10 = 0; i10 < size; i10++) {
                arrayList2.add(-1);
            }
            int length = hVarArr.length;
            int i11 = 0;
            int i12 = 0;
            while (i11 < length) {
                arrayList2.set(dc.l.G(arrayList, hVarArr[i11]), Integer.valueOf(i12));
                i11++;
                i12++;
            }
            if (((h) arrayList.get(0)).p() <= 0) {
                throw new IllegalArgumentException("the empty byte string is not a supported option");
            }
            int i13 = 0;
            while (i13 < arrayList.size()) {
                h hVar = (h) arrayList.get(i13);
                int i14 = i13 + 1;
                int i15 = i14;
                while (i15 < arrayList.size()) {
                    h hVar2 = (h) arrayList.get(i15);
                    hVar2.getClass();
                    if (!hVar2.x(0, hVar, hVar.p())) {
                        break;
                    }
                    if (hVar2.p() == hVar.p()) {
                        throw new IllegalArgumentException(("duplicate option: " + hVar2).toString());
                    }
                    if (((Number) arrayList2.get(i15)).intValue() > ((Number) arrayList2.get(i13)).intValue()) {
                        arrayList.remove(i15);
                        arrayList2.remove(i15);
                    } else {
                        i15++;
                    }
                }
                i13 = i14;
            }
            e eVar = new e();
            a(0L, eVar, 0, arrayList, 0, arrayList.size(), arrayList2);
            int i16 = (int) (eVar.f35400b / ((long) 4));
            int[] iArr = new int[i16];
            for (int i17 = 0; i17 < i16; i17++) {
                iArr[i17] = eVar.readInt();
            }
            return new x((h[]) Arrays.copyOf(hVarArr, hVarArr.length), iArr);
        }
    }

    public x(h[] hVarArr, int[] iArr) {
        this.f35455a = hVarArr;
        this.f35456b = iArr;
    }

    @Override // dc.b, java.util.Collection, java.util.List
    public final /* bridge */ boolean contains(Object obj) {
        if (obj instanceof h) {
            return super.contains((h) obj);
        }
        return false;
    }

    @Override // dc.d, java.util.List
    public final Object get(int i10) {
        return this.f35455a[i10];
    }

    @Override // dc.d, dc.b
    public final int getSize() {
        return this.f35455a.length;
    }

    @Override // dc.d, java.util.List
    public final /* bridge */ int indexOf(Object obj) {
        if (obj instanceof h) {
            return super.indexOf((h) obj);
        }
        return -1;
    }

    @Override // dc.d, java.util.List
    public final /* bridge */ int lastIndexOf(Object obj) {
        if (obj instanceof h) {
            return super.lastIndexOf((h) obj);
        }
        return -1;
    }
}
