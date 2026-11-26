package pg;

import android.util.Pair;
import c5.n1;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.source.TrackGroup;
import com.google.android.exoplayer2.source.TrackGroupArray;
import com.google.android.exoplayer2.trackselection.DefaultTrackSelector;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes4.dex */
public final class d extends DefaultTrackSelector {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public n1 f31008i;
    public Integer j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public volatile Set<String> f31009k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public volatile Set<Integer> f31010l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public volatile Set<Integer> f31011m;

    @Override // com.google.android.exoplayer2.trackselection.DefaultTrackSelector
    public final Pair<com.google.android.exoplayer2.trackselection.b.a, DefaultTrackSelector.a> h(TrackGroupArray trackGroupArray, int[][] iArr, int i10, DefaultTrackSelector.Parameters parameters, boolean z10) throws c5.m {
        int i11;
        Pair<com.google.android.exoplayer2.trackselection.b.a, DefaultTrackSelector.a> pairH = super.h(trackGroupArray, iArr, i10, parameters, z10);
        Pair<com.google.android.exoplayer2.trackselection.b.a, DefaultTrackSelector.a> pair = null;
        if (pairH == null) {
            return null;
        }
        if (!this.f31011m.isEmpty()) {
            com.google.android.exoplayer2.trackselection.b.a aVar = (com.google.android.exoplayer2.trackselection.b.a) pairH.first;
            int i12 = trackGroupArray.f9692a;
            int i13 = 0;
            int i14 = 0;
            while (true) {
                if (i13 >= i12) {
                    i11 = -1;
                    break;
                }
                TrackGroup trackGroup = trackGroupArray.f9693b[i13];
                if (trackGroup.equals(aVar.f10092a)) {
                    i11 = i14 + aVar.f10093b[0] + 1;
                    break;
                }
                i14 += trackGroup.f9688a;
                i13++;
            }
            if (this.f31011m.contains(Integer.valueOf(i11))) {
                int i15 = trackGroupArray.f9692a;
                Pair<com.google.android.exoplayer2.trackselection.b.a, DefaultTrackSelector.a> pair2 = null;
                int i16 = 0;
                for (int i17 = 0; i17 < i15; i17++) {
                    TrackGroup trackGroup2 = trackGroupArray.f9693b[i17];
                    int i18 = trackGroup2.f9688a;
                    for (int i19 = 0; i19 < i18; i19++) {
                        i16++;
                        if (!this.f31011m.contains(Integer.valueOf(i16))) {
                            Format format = trackGroup2.f9689b[i19];
                            Pair<com.google.android.exoplayer2.trackselection.b.a, DefaultTrackSelector.a> pair3 = new Pair<>(new com.google.android.exoplayer2.trackselection.b.a(trackGroup2, new int[]{i19}, 0), pairH.second);
                            if (pair2 == null) {
                                pair2 = pair3;
                            }
                            if (pair == null && format.f9437y <= 2) {
                                pair = pair3;
                            }
                        }
                    }
                }
                if (pair != null) {
                    return pair;
                }
                if (pair2 != null) {
                    return pair2;
                }
            }
        }
        return pairH;
    }

    @Override // com.google.android.exoplayer2.trackselection.DefaultTrackSelector
    public final com.google.android.exoplayer2.trackselection.b.a i(TrackGroupArray trackGroupArray, int[][] iArr, int i10, DefaultTrackSelector.Parameters parameters) throws c5.m {
        com.google.android.exoplayer2.trackselection.b.a aVarI = super.i(trackGroupArray, iArr, i10, parameters);
        Integer num = null;
        if (aVarI == null) {
            return null;
        }
        if (aVarI.f10092a.f9688a > 1) {
            if (!this.f31009k.isEmpty() || !this.f31010l.isEmpty()) {
                int[] iArr2 = aVarI.f10093b;
                ArrayList arrayList = new ArrayList();
                for (int i11 : iArr2) {
                    Format format = aVarI.f10092a.f9689b[i11];
                    boolean zContains = this.f31009k.contains((format.f9430q + "x" + format.f9431r).toLowerCase(Locale.ROOT));
                    boolean zContains2 = this.f31010l.contains(Integer.valueOf(i11 + 1));
                    if (!zContains && !zContains2) {
                        arrayList.add(Integer.valueOf(i11));
                    }
                }
                int[] iArrW0 = dc.s.w0(arrayList);
                if (iArrW0.length != 0) {
                    Integer num2 = this.j;
                    if (num2 != null) {
                        num = dc.k.s(num2.intValue(), iArrW0) ? num2 : null;
                        if (num != null) {
                            return new com.google.android.exoplayer2.trackselection.b.a(aVarI.f10092a, new int[]{num.intValue()}, 0);
                        }
                    }
                    return new com.google.android.exoplayer2.trackselection.b.a(aVarI.f10092a, Arrays.copyOf(iArrW0, iArrW0.length), 0);
                }
            }
            Integer num3 = this.j;
            if (num3 != null) {
                int iIntValue = num3.intValue();
                if (iIntValue >= 0 && iIntValue < aVarI.f10093b.length) {
                    num = num3;
                }
                if (num != null) {
                    return new com.google.android.exoplayer2.trackselection.b.a(aVarI.f10092a, new int[]{aVarI.f10093b[num.intValue()]}, 0);
                }
            }
        }
        return aVarI;
    }

    @Override // com.google.android.exoplayer2.trackselection.DefaultTrackSelector
    public final void j(DefaultTrackSelector.Parameters parameters) {
        Integer numValueOf;
        com.google.android.exoplayer2.trackselection.c.a aVar;
        int[] iArr;
        super.j(parameters);
        this.j = null;
        n1 n1Var = this.f31008i;
        if (n1Var == null) {
            return;
        }
        n1Var.i0();
        int length = n1Var.f5150d.f5039d.length;
        int i10 = 0;
        while (true) {
            if (i10 >= length) {
                numValueOf = null;
                break;
            } else {
                if (n1Var.V(i10) == 2) {
                    numValueOf = Integer.valueOf(i10);
                    break;
                }
                i10++;
            }
        }
        if (numValueOf == null || (aVar = this.f10094c) == null) {
            return;
        }
        TrackGroupArray trackGroupArray = aVar.f10097c[numValueOf.intValue()];
        Map<TrackGroupArray, DefaultTrackSelector.SelectionOverride> map = parameters.H.get(2);
        DefaultTrackSelector.SelectionOverride selectionOverride = map != null ? map.get(trackGroupArray) : null;
        if (selectionOverride == null || (iArr = selectionOverride.f10000b) == null) {
            return;
        }
        this.j = iArr.length == 1 ? Integer.valueOf(iArr[0]) : null;
    }
}
