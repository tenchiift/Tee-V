package com.google.android.exoplayer2.trackselection;

import android.content.Context;
import android.graphics.Point;
import android.os.Looper;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.Pair;
import android.util.SparseArray;
import android.util.SparseBooleanArray;
import android.view.accessibility.CaptioningManager;
import c5.m0;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.source.TrackGroup;
import com.google.android.exoplayer2.source.TrackGroupArray;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import d7.j0;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.atomic.AtomicReference;
import q9.k0;
import q9.m;
import q9.n;
import q9.o0;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public class DefaultTrackSelector extends com.google.android.exoplayer2.trackselection.c {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final int[] f9990f = new int[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final k0<Integer> f9991g = new m(new b7.c());

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final k0<Integer> f9992h = new m(new b7.d());

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final com.google.android.exoplayer2.trackselection.a.b f9993d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AtomicReference<Parameters> f9994e;

    public static final class Parameters extends TrackSelectionParameters implements Parcelable {
        public static final Parcelable.Creator<Parameters> CREATOR;
        public final boolean A;
        public final boolean B;
        public final boolean C;
        public final boolean D;
        public final boolean E;
        public final boolean F;
        public final boolean G;
        public final SparseArray<Map<TrackGroupArray, SelectionOverride>> H;
        public final SparseBooleanArray I;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        public final int f9995w;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        public final boolean f9996x;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        public final boolean f9997y;

        /* JADX INFO: renamed from: z, reason: collision with root package name */
        public final boolean f9998z;

        public class a implements Parcelable.Creator<Parameters> {
            @Override // android.os.Parcelable.Creator
            public final Parameters createFromParcel(Parcel parcel) {
                return new Parameters(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final Parameters[] newArray(int i10) {
                return new Parameters[i10];
            }
        }

        static {
            new c();
            CREATOR = new a();
        }

        public Parameters(Parcel parcel) {
            super(parcel);
            int i10 = j0.f21513a;
            this.f9996x = parcel.readInt() != 0;
            this.f9997y = parcel.readInt() != 0;
            this.f9998z = parcel.readInt() != 0;
            this.A = parcel.readInt() != 0;
            this.B = parcel.readInt() != 0;
            this.C = parcel.readInt() != 0;
            this.D = parcel.readInt() != 0;
            this.f9995w = parcel.readInt();
            this.E = parcel.readInt() != 0;
            this.F = parcel.readInt() != 0;
            this.G = parcel.readInt() != 0;
            int i11 = parcel.readInt();
            SparseArray<Map<TrackGroupArray, SelectionOverride>> sparseArray = new SparseArray<>(i11);
            for (int i12 = 0; i12 < i11; i12++) {
                int i13 = parcel.readInt();
                int i14 = parcel.readInt();
                HashMap map = new HashMap(i14);
                for (int i15 = 0; i15 < i14; i15++) {
                    TrackGroupArray trackGroupArray = (TrackGroupArray) parcel.readParcelable(TrackGroupArray.class.getClassLoader());
                    trackGroupArray.getClass();
                    map.put(trackGroupArray, (SelectionOverride) parcel.readParcelable(SelectionOverride.class.getClassLoader()));
                }
                sparseArray.put(i13, map);
            }
            this.H = sparseArray;
            this.I = parcel.readSparseBooleanArray();
        }

        public Parameters(c cVar) {
            super(cVar);
            this.f9996x = cVar.f10018w;
            this.f9997y = cVar.f10019x;
            this.f9998z = cVar.f10020y;
            this.A = cVar.f10021z;
            this.B = cVar.A;
            this.C = cVar.B;
            this.D = cVar.C;
            this.f9995w = cVar.D;
            this.E = cVar.E;
            this.F = cVar.F;
            this.G = cVar.G;
            this.H = cVar.H;
            this.I = cVar.I;
        }

        @Override // com.google.android.exoplayer2.trackselection.TrackSelectionParameters, android.os.Parcelable
        public final int describeContents() {
            return 0;
        }

        @Override // com.google.android.exoplayer2.trackselection.TrackSelectionParameters
        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && Parameters.class == obj.getClass()) {
                Parameters parameters = (Parameters) obj;
                if (super.equals(parameters) && this.f9996x == parameters.f9996x && this.f9997y == parameters.f9997y && this.f9998z == parameters.f9998z && this.A == parameters.A && this.B == parameters.B && this.C == parameters.C && this.D == parameters.D && this.f9995w == parameters.f9995w && this.E == parameters.E && this.F == parameters.F && this.G == parameters.G) {
                    SparseBooleanArray sparseBooleanArray = parameters.I;
                    SparseBooleanArray sparseBooleanArray2 = this.I;
                    int size = sparseBooleanArray2.size();
                    if (sparseBooleanArray.size() == size) {
                        int i10 = 0;
                        while (true) {
                            if (i10 >= size) {
                                SparseArray<Map<TrackGroupArray, SelectionOverride>> sparseArray = parameters.H;
                                SparseArray<Map<TrackGroupArray, SelectionOverride>> sparseArray2 = this.H;
                                int size2 = sparseArray2.size();
                                if (sparseArray.size() != size2) {
                                    break;
                                }
                                for (int i11 = 0; i11 < size2; i11++) {
                                    int iIndexOfKey = sparseArray.indexOfKey(sparseArray2.keyAt(i11));
                                    if (iIndexOfKey < 0) {
                                        break;
                                    }
                                    Map<TrackGroupArray, SelectionOverride> mapValueAt = sparseArray2.valueAt(i11);
                                    Map<TrackGroupArray, SelectionOverride> mapValueAt2 = sparseArray.valueAt(iIndexOfKey);
                                    if (mapValueAt2.size() != mapValueAt.size()) {
                                        break;
                                    }
                                    for (Map.Entry<TrackGroupArray, SelectionOverride> entry : mapValueAt.entrySet()) {
                                        TrackGroupArray key = entry.getKey();
                                        if (!mapValueAt2.containsKey(key) || !j0.a(entry.getValue(), mapValueAt2.get(key))) {
                                            break;
                                        }
                                    }
                                }
                                return true;
                            }
                            if (sparseBooleanArray.indexOfKey(sparseBooleanArray2.keyAt(i10)) < 0) {
                                break;
                            }
                            i10++;
                        }
                    }
                }
            }
            return false;
        }

        @Override // com.google.android.exoplayer2.trackselection.TrackSelectionParameters
        public final int hashCode() {
            return ((((((((((((((((((((((super.hashCode() + 31) * 31) + (this.f9996x ? 1 : 0)) * 31) + (this.f9997y ? 1 : 0)) * 31) + (this.f9998z ? 1 : 0)) * 31) + (this.A ? 1 : 0)) * 31) + (this.B ? 1 : 0)) * 31) + (this.C ? 1 : 0)) * 31) + (this.D ? 1 : 0)) * 31) + this.f9995w) * 31) + (this.E ? 1 : 0)) * 31) + (this.F ? 1 : 0)) * 31) + (this.G ? 1 : 0);
        }

        @Override // com.google.android.exoplayer2.trackselection.TrackSelectionParameters, android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            int i11 = j0.f21513a;
            parcel.writeInt(this.f9996x ? 1 : 0);
            parcel.writeInt(this.f9997y ? 1 : 0);
            parcel.writeInt(this.f9998z ? 1 : 0);
            parcel.writeInt(this.A ? 1 : 0);
            parcel.writeInt(this.B ? 1 : 0);
            parcel.writeInt(this.C ? 1 : 0);
            parcel.writeInt(this.D ? 1 : 0);
            parcel.writeInt(this.f9995w);
            parcel.writeInt(this.E ? 1 : 0);
            parcel.writeInt(this.F ? 1 : 0);
            parcel.writeInt(this.G ? 1 : 0);
            SparseArray<Map<TrackGroupArray, SelectionOverride>> sparseArray = this.H;
            int size = sparseArray.size();
            parcel.writeInt(size);
            for (int i12 = 0; i12 < size; i12++) {
                int iKeyAt = sparseArray.keyAt(i12);
                Map<TrackGroupArray, SelectionOverride> mapValueAt = sparseArray.valueAt(i12);
                int size2 = mapValueAt.size();
                parcel.writeInt(iKeyAt);
                parcel.writeInt(size2);
                for (Map.Entry<TrackGroupArray, SelectionOverride> entry : mapValueAt.entrySet()) {
                    parcel.writeParcelable(entry.getKey(), 0);
                    parcel.writeParcelable(entry.getValue(), 0);
                }
            }
            parcel.writeSparseBooleanArray(this.I);
        }
    }

    public static final class SelectionOverride implements Parcelable {
        public static final Parcelable.Creator<SelectionOverride> CREATOR = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f9999a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int[] f10000b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f10001c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f10002d;

        public class a implements Parcelable.Creator<SelectionOverride> {
            @Override // android.os.Parcelable.Creator
            public final SelectionOverride createFromParcel(Parcel parcel) {
                return new SelectionOverride(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final SelectionOverride[] newArray(int i10) {
                return new SelectionOverride[i10];
            }
        }

        public SelectionOverride(int i10, int... iArr) {
            this.f9999a = i10;
            int[] iArrCopyOf = Arrays.copyOf(iArr, iArr.length);
            this.f10000b = iArrCopyOf;
            this.f10001c = iArr.length;
            this.f10002d = 0;
            Arrays.sort(iArrCopyOf);
        }

        public SelectionOverride(Parcel parcel) {
            this.f9999a = parcel.readInt();
            int i10 = parcel.readByte();
            this.f10001c = i10;
            int[] iArr = new int[i10];
            this.f10000b = iArr;
            parcel.readIntArray(iArr);
            this.f10002d = parcel.readInt();
        }

        @Override // android.os.Parcelable
        public final int describeContents() {
            return 0;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && SelectionOverride.class == obj.getClass()) {
                SelectionOverride selectionOverride = (SelectionOverride) obj;
                if (this.f9999a == selectionOverride.f9999a && Arrays.equals(this.f10000b, selectionOverride.f10000b) && this.f10002d == selectionOverride.f10002d) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            return ((Arrays.hashCode(this.f10000b) + (this.f9999a * 31)) * 31) + this.f10002d;
        }

        @Override // android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            parcel.writeInt(this.f9999a);
            int[] iArr = this.f10000b;
            parcel.writeInt(iArr.length);
            parcel.writeIntArray(iArr);
            parcel.writeInt(this.f10002d);
        }
    }

    public static final class a implements Comparable<a> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f10003a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f10004b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Parameters f10005c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean f10006d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f10007e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int f10008f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final int f10009g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final int f10010h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final int f10011i;
        public final boolean j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final int f10012k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final int f10013l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final int f10014m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public final int f10015n;

        public a(Format format, Parameters parameters, int i10) {
            r<String> rVar;
            int i11;
            int iC;
            int iC2;
            r<String> rVar2 = parameters.f10049m;
            this.f10005c = parameters;
            this.f10004b = DefaultTrackSelector.g(format.f9417c);
            this.f10006d = DefaultTrackSelector.e(i10, false);
            int i12 = 0;
            while (true) {
                rVar = parameters.f10053q;
                int size = rVar2.size();
                i11 = NetworkUtil.UNAVAILABLE;
                if (i12 >= size) {
                    i12 = NetworkUtil.UNAVAILABLE;
                    iC = 0;
                    break;
                } else {
                    iC = DefaultTrackSelector.c(format, rVar2.get(i12), false);
                    if (iC > 0) {
                        break;
                    } else {
                        i12++;
                    }
                }
            }
            this.f10008f = i12;
            this.f10007e = iC;
            this.f10009g = Integer.bitCount(format.f9419e & parameters.f10050n);
            boolean z10 = true;
            this.j = (format.f9418d & 1) != 0;
            int i13 = format.f9437y;
            this.f10012k = i13;
            this.f10013l = format.f9438z;
            int i14 = format.f9422h;
            this.f10014m = i14;
            if ((i14 != -1 && i14 > parameters.f10052p) || (i13 != -1 && i13 > parameters.f10051o)) {
                z10 = false;
            }
            this.f10003a = z10;
            String[] strArrZ = j0.z();
            int i15 = 0;
            while (true) {
                if (i15 >= strArrZ.length) {
                    i15 = NetworkUtil.UNAVAILABLE;
                    iC2 = 0;
                    break;
                } else {
                    iC2 = DefaultTrackSelector.c(format, strArrZ[i15], false);
                    if (iC2 > 0) {
                        break;
                    } else {
                        i15++;
                    }
                }
            }
            this.f10010h = i15;
            this.f10011i = iC2;
            for (int i16 = 0; i16 < rVar.size(); i16++) {
                String str = format.f9425l;
                if (str != null && str.equals(rVar.get(i16))) {
                    i11 = i16;
                    break;
                }
            }
            this.f10015n = i11;
        }

        @Override // java.lang.Comparable
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public final int compareTo(a aVar) {
            boolean z10 = this.f10006d;
            boolean z11 = this.f10003a;
            k0<Integer> k0VarK = (z11 && z10) ? DefaultTrackSelector.f9991g : DefaultTrackSelector.f9991g.k();
            boolean z12 = aVar.f10006d;
            int i10 = aVar.f10014m;
            n nVarC = n.f31560a.c(z10, z12);
            Integer numValueOf = Integer.valueOf(this.f10008f);
            Integer numValueOf2 = Integer.valueOf(aVar.f10008f);
            q9.j0.f31520a.getClass();
            o0 o0Var = o0.f31571a;
            n nVarB = nVarC.b(numValueOf, numValueOf2, o0Var).a(this.f10007e, aVar.f10007e).a(this.f10009g, aVar.f10009g).c(z11, aVar.f10003a).b(Integer.valueOf(this.f10015n), Integer.valueOf(aVar.f10015n), o0Var);
            int i11 = this.f10014m;
            n nVarB2 = nVarB.b(Integer.valueOf(i11), Integer.valueOf(i10), this.f10005c.u ? DefaultTrackSelector.f9991g.k() : DefaultTrackSelector.f9992h).c(this.j, aVar.j).b(Integer.valueOf(this.f10010h), Integer.valueOf(aVar.f10010h), o0Var).a(this.f10011i, aVar.f10011i).b(Integer.valueOf(this.f10012k), Integer.valueOf(aVar.f10012k), k0VarK).b(Integer.valueOf(this.f10013l), Integer.valueOf(aVar.f10013l), k0VarK);
            Integer numValueOf3 = Integer.valueOf(i11);
            Integer numValueOf4 = Integer.valueOf(i10);
            if (!j0.a(this.f10004b, aVar.f10004b)) {
                k0VarK = DefaultTrackSelector.f9992h;
            }
            return nVarB2.b(numValueOf3, numValueOf4, k0VarK).e();
        }
    }

    public static final class b implements Comparable<b> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f10016a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f10017b;

        public b(Format format, int i10) {
            this.f10016a = (format.f9418d & 1) != 0;
            this.f10017b = DefaultTrackSelector.e(i10, false);
        }

        @Override // java.lang.Comparable
        public final int compareTo(b bVar) {
            b bVar2 = bVar;
            return n.f31560a.c(this.f10017b, bVar2.f10017b).c(this.f10016a, bVar2.f10016a).e();
        }
    }

    public static final class c extends TrackSelectionParameters.b {
        public boolean A;
        public boolean B;
        public boolean C;
        public final int D;
        public boolean E;
        public boolean F;
        public boolean G;
        public final SparseArray<Map<TrackGroupArray, SelectionOverride>> H;
        public final SparseBooleanArray I;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        public boolean f10018w;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        public final boolean f10019x;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        public boolean f10020y;

        /* JADX INFO: renamed from: z, reason: collision with root package name */
        public boolean f10021z;

        @Deprecated
        public c() {
            this.H = new SparseArray<>();
            this.I = new SparseBooleanArray();
            this.f10018w = true;
            this.f10019x = false;
            this.f10020y = true;
            this.f10021z = true;
            this.A = false;
            this.B = false;
            this.C = false;
            this.D = 0;
            this.E = true;
            this.F = false;
            this.G = true;
        }

        public c(Context context) {
            CaptioningManager captioningManager;
            int i10 = j0.f21513a;
            if (i10 >= 19 && ((i10 >= 23 || Looper.myLooper() != null) && (captioningManager = (CaptioningManager) context.getSystemService("captioning")) != null && captioningManager.isEnabled())) {
                this.f10075s = 1088;
                Locale locale = captioningManager.getLocale();
                if (locale != null) {
                    this.f10074r = r.K(i10 >= 21 ? locale.toLanguageTag() : locale.toString());
                }
            }
            Point pointS = j0.s(context);
            b(pointS.x, pointS.y);
            this.H = new SparseArray<>();
            this.I = new SparseBooleanArray();
            this.f10018w = true;
            this.f10019x = false;
            this.f10020y = true;
            this.f10021z = true;
            this.A = false;
            this.B = false;
            this.C = false;
            this.D = 0;
            this.E = true;
            this.F = false;
            this.G = true;
        }

        public c(Parameters parameters) {
            this.f10058a = parameters.f10038a;
            this.f10059b = parameters.f10039b;
            this.f10060c = parameters.f10040c;
            this.f10061d = parameters.f10041d;
            this.f10062e = parameters.f10042e;
            this.f10063f = parameters.f10043f;
            this.f10064g = parameters.f10044g;
            this.f10065h = parameters.f10045h;
            this.f10066i = parameters.f10046i;
            this.j = parameters.j;
            this.f10067k = parameters.f10047k;
            this.f10068l = parameters.f10048l;
            this.f10069m = parameters.f10049m;
            this.f10070n = parameters.f10050n;
            this.f10071o = parameters.f10051o;
            this.f10072p = parameters.f10052p;
            this.f10073q = parameters.f10053q;
            this.f10074r = parameters.f10054r;
            this.f10075s = parameters.f10055s;
            this.f10076t = parameters.f10056t;
            this.u = parameters.u;
            this.f10077v = parameters.f10057v;
            this.D = parameters.f9995w;
            this.f10018w = parameters.f9996x;
            this.f10019x = parameters.f9997y;
            this.f10020y = parameters.f9998z;
            this.f10021z = parameters.A;
            this.A = parameters.B;
            this.B = parameters.C;
            this.C = parameters.D;
            this.E = parameters.E;
            this.F = parameters.F;
            this.G = parameters.G;
            SparseArray<Map<TrackGroupArray, SelectionOverride>> sparseArray = parameters.H;
            SparseArray<Map<TrackGroupArray, SelectionOverride>> sparseArray2 = new SparseArray<>();
            for (int i10 = 0; i10 < sparseArray.size(); i10++) {
                sparseArray2.put(sparseArray.keyAt(i10), new HashMap(sparseArray.valueAt(i10)));
            }
            this.H = sparseArray2;
            this.I = parameters.I.clone();
        }

        @Override // com.google.android.exoplayer2.trackselection.TrackSelectionParameters.b
        public final TrackSelectionParameters.b a(String[] strArr) {
            super.a(strArr);
            return this;
        }

        @Override // com.google.android.exoplayer2.trackselection.TrackSelectionParameters.b
        public final TrackSelectionParameters.b b(int i10, int i11) {
            super.b(i10, i11);
            return this;
        }

        public final void c(String... strArr) {
            super.a(strArr);
        }

        public final void d(int i10, TrackGroupArray trackGroupArray, SelectionOverride selectionOverride) {
            SparseArray<Map<TrackGroupArray, SelectionOverride>> sparseArray = this.H;
            Map<TrackGroupArray, SelectionOverride> map = sparseArray.get(i10);
            if (map == null) {
                map = new HashMap<>();
                sparseArray.put(i10, map);
            }
            if (map.containsKey(trackGroupArray) && j0.a(map.get(trackGroupArray), selectionOverride)) {
                return;
            }
            map.put(trackGroupArray, selectionOverride);
        }
    }

    public static final class d implements Comparable<d> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f10022a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f10023b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean f10024c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean f10025d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f10026e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int f10027f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final int f10028g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final int f10029h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final boolean f10030i;

        public d(Format format, Parameters parameters, int i10, String str) {
            int iC;
            boolean z10 = false;
            this.f10023b = DefaultTrackSelector.e(i10, false);
            int i11 = format.f9418d;
            int i12 = format.f9419e;
            int i13 = parameters.f9995w;
            r<String> rVar = parameters.f10054r;
            int i14 = i11 & (~i13);
            this.f10024c = (i14 & 1) != 0;
            this.f10025d = (i14 & 2) != 0;
            r<String> rVarK = rVar.isEmpty() ? r.K("") : rVar;
            int i15 = 0;
            while (true) {
                if (i15 >= rVarK.size()) {
                    i15 = NetworkUtil.UNAVAILABLE;
                    iC = 0;
                    break;
                } else {
                    iC = DefaultTrackSelector.c(format, rVarK.get(i15), parameters.f10056t);
                    if (iC > 0) {
                        break;
                    } else {
                        i15++;
                    }
                }
            }
            this.f10026e = i15;
            this.f10027f = iC;
            int iBitCount = Integer.bitCount(parameters.f10055s & i12);
            this.f10028g = iBitCount;
            this.f10030i = (i12 & 1088) != 0;
            int iC2 = DefaultTrackSelector.c(format, str, DefaultTrackSelector.g(str) == null);
            this.f10029h = iC2;
            if (iC > 0 || ((rVar.isEmpty() && iBitCount > 0) || this.f10024c || (this.f10025d && iC2 > 0))) {
                z10 = true;
            }
            this.f10022a = z10;
        }

        @Override // java.lang.Comparable
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public final int compareTo(d dVar) {
            n nVarC = n.f31560a.c(this.f10023b, dVar.f10023b);
            Integer numValueOf = Integer.valueOf(this.f10026e);
            Integer numValueOf2 = Integer.valueOf(dVar.f10026e);
            k0 k0Var = q9.j0.f31520a;
            k0Var.getClass();
            o0 o0Var = o0.f31571a;
            n nVarB = nVarC.b(numValueOf, numValueOf2, o0Var);
            int i10 = dVar.f10027f;
            int i11 = this.f10027f;
            n nVarA = nVarB.a(i11, i10);
            int i12 = dVar.f10028g;
            int i13 = this.f10028g;
            n nVarC2 = nVarA.a(i13, i12).c(this.f10024c, dVar.f10024c);
            Boolean boolValueOf = Boolean.valueOf(this.f10025d);
            Boolean boolValueOf2 = Boolean.valueOf(dVar.f10025d);
            if (i11 != 0) {
                k0Var = o0Var;
            }
            n nVarA2 = nVarC2.b(boolValueOf, boolValueOf2, k0Var).a(this.f10029h, dVar.f10029h);
            if (i13 == 0) {
                nVarA2 = nVarA2.d(this.f10030i, dVar.f10030i);
            }
            return nVarA2.e();
        }
    }

    public static final class e implements Comparable<e> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f10031a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Parameters f10032b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean f10033c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean f10034d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f10035e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int f10036f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final int f10037g;

        public e(Format format, Parameters parameters, int i10, boolean z10) {
            float f10 = format.f9432s;
            int i11 = format.f9422h;
            int i12 = format.f9431r;
            int i13 = format.f9430q;
            this.f10032b = parameters;
            boolean z11 = true;
            int i14 = 0;
            int i15 = -1;
            this.f10031a = z10 && (i13 == -1 || i13 <= parameters.f10038a) && ((i12 == -1 || i12 <= parameters.f10039b) && ((f10 == -1.0f || f10 <= ((float) parameters.f10040c)) && (i11 == -1 || i11 <= parameters.f10041d)));
            if (!z10 || ((i13 != -1 && i13 < parameters.f10042e) || ((i12 != -1 && i12 < parameters.f10043f) || ((f10 != -1.0f && f10 < parameters.f10044g) || (i11 != -1 && i11 < parameters.f10045h))))) {
                z11 = false;
            }
            this.f10033c = z11;
            this.f10034d = DefaultTrackSelector.e(i10, false);
            this.f10035e = i11;
            if (i13 != -1 && i12 != -1) {
                i15 = i13 * i12;
            }
            this.f10036f = i15;
            while (i14 < parameters.f10048l.size()) {
                String str = format.f9425l;
                if (str != null && str.equals(parameters.f10048l.get(i14))) {
                    this.f10037g = i14;
                }
                i14++;
            }
            i14 = NetworkUtil.UNAVAILABLE;
            this.f10037g = i14;
        }

        @Override // java.lang.Comparable
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public final int compareTo(e eVar) {
            boolean z10 = this.f10034d;
            boolean z11 = this.f10031a;
            k0<Integer> k0VarK = (z11 && z10) ? DefaultTrackSelector.f9991g : DefaultTrackSelector.f9991g.k();
            boolean z12 = eVar.f10034d;
            int i10 = eVar.f10035e;
            n nVarC = n.f31560a.c(z10, z12).c(z11, eVar.f10031a).c(this.f10033c, eVar.f10033c);
            Integer numValueOf = Integer.valueOf(this.f10037g);
            Integer numValueOf2 = Integer.valueOf(eVar.f10037g);
            q9.j0.f31520a.getClass();
            n nVarB = nVarC.b(numValueOf, numValueOf2, o0.f31571a);
            int i11 = this.f10035e;
            return nVarB.b(Integer.valueOf(i11), Integer.valueOf(i10), this.f10032b.u ? DefaultTrackSelector.f9991g.k() : DefaultTrackSelector.f9992h).b(Integer.valueOf(this.f10036f), Integer.valueOf(eVar.f10036f), k0VarK).b(Integer.valueOf(i11), Integer.valueOf(i10), k0VarK).e();
        }
    }

    public DefaultTrackSelector(Context context, com.google.android.exoplayer2.trackselection.a.b bVar) {
        Parcelable.Creator<Parameters> creator = Parameters.CREATOR;
        Parameters parameters = new Parameters(new c(context));
        this.f9993d = bVar;
        this.f9994e = new AtomicReference<>(parameters);
    }

    public static int c(Format format, String str, boolean z10) {
        if (!TextUtils.isEmpty(str) && str.equals(format.f9417c)) {
            return 4;
        }
        String strG = g(str);
        String strG2 = g(format.f9417c);
        if (strG2 == null || strG == null) {
            return (z10 && strG2 == null) ? 1 : 0;
        }
        if (strG2.startsWith(strG) || strG.startsWith(strG2)) {
            return 3;
        }
        int i10 = j0.f21513a;
        return strG2.split(aw.ky, 2)[0].equals(strG.split(aw.ky, 2)[0]) ? 2 : 0;
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0047  */
    public static ArrayList d(TrackGroup trackGroup, int i10, int i11, boolean z10) {
        int i12;
        int i13;
        int i14;
        int i15 = trackGroup.f9688a;
        Format[] formatArr = trackGroup.f9689b;
        ArrayList arrayList = new ArrayList(i15);
        for (int i16 = 0; i16 < i15; i16++) {
            arrayList.add(Integer.valueOf(i16));
        }
        if (i10 != Integer.MAX_VALUE && i11 != Integer.MAX_VALUE) {
            int i17 = 0;
            int i18 = NetworkUtil.UNAVAILABLE;
            while (true) {
                if (i17 >= i15) {
                    break;
                }
                Format format = formatArr[i17];
                int i19 = format.f9430q;
                int i20 = format.f9431r;
                if (i19 > 0 && i20 > 0) {
                    if (!z10) {
                        i13 = i10;
                        i14 = i11;
                    } else if ((i19 > i20) != (i10 > i11)) {
                        i14 = i10;
                        i13 = i11;
                    } else {
                        i13 = i10;
                        i14 = i11;
                    }
                    int i21 = i19 * i14;
                    int i22 = i20 * i13;
                    Point point = i21 >= i22 ? new Point(i13, j0.g(i22, i19)) : new Point(j0.g(i21, i20), i14);
                    int i23 = format.f9430q;
                    int i24 = i23 * i20;
                    if (i23 >= ((int) (point.x * 0.98f)) && i20 >= ((int) (point.y * 0.98f)) && i24 < i18) {
                        i18 = i24;
                    }
                }
                i17++;
            }
            if (i18 != Integer.MAX_VALUE) {
                for (int size = arrayList.size() - 1; size >= 0; size--) {
                    Format format2 = formatArr[((Integer) arrayList.get(size)).intValue()];
                    int i25 = format2.f9430q;
                    int i26 = (i25 == -1 || (i12 = format2.f9431r) == -1) ? -1 : i25 * i12;
                    if (i26 == -1 || i26 > i18) {
                        arrayList.remove(size);
                    }
                }
            }
        }
        return arrayList;
    }

    public static boolean e(int i10, boolean z10) {
        int i11 = i10 & 7;
        if (i11 != 4) {
            return z10 && i11 == 3;
        }
        return true;
    }

    public static boolean f(Format format, String str, int i10, int i11, int i12, int i13, int i14, int i15, int i16, int i17, int i18, int i19) {
        int i20;
        int i21;
        int i22;
        if ((format.f9419e & 16384) == 0 && e(i10, false) && (i10 & i11) != 0 && ((str == null || j0.a(format.f9425l, str)) && (((i20 = format.f9430q) == -1 || (i16 <= i20 && i20 <= i12)) && ((i21 = format.f9431r) == -1 || (i17 <= i21 && i21 <= i13))))) {
            float f10 = format.f9432s;
            if ((f10 == -1.0f || (i18 <= f10 && f10 <= i14)) && (i22 = format.f9422h) != -1 && i19 <= i22 && i22 <= i15) {
                return true;
            }
        }
        return false;
    }

    public static String g(String str) {
        if (TextUtils.isEmpty(str) || TextUtils.equals(str, "und")) {
            return null;
        }
        return str;
    }

    /* JADX WARN: Code duplicated, block: B:42:0x008e  */
    /* JADX WARN: Code duplicated, block: B:43:0x0090  */
    /* JADX WARN: Code duplicated, block: B:49:0x00a0  */
    /* JADX WARN: Code duplicated, block: B:54:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:60:0x00c5  */
    public Pair<com.google.android.exoplayer2.trackselection.b.a, a> h(TrackGroupArray trackGroupArray, int[][] iArr, int i10, Parameters parameters, boolean z10) throws c5.m {
        TrackGroup[] trackGroupArr;
        int i11;
        com.google.android.exoplayer2.trackselection.b.a aVar;
        int i12;
        String str;
        boolean z11 = false;
        a aVar2 = null;
        int i13 = 0;
        int i14 = -1;
        int i15 = -1;
        while (true) {
            int i16 = trackGroupArray.f9692a;
            trackGroupArr = trackGroupArray.f9693b;
            if (i13 >= i16) {
                break;
            }
            TrackGroup trackGroup = trackGroupArr[i13];
            int[] iArr2 = iArr[i13];
            for (int i17 = 0; i17 < trackGroup.f9688a; i17++) {
                if (e(iArr2[i17], parameters.E)) {
                    a aVar3 = new a(trackGroup.f9689b[i17], parameters, iArr2[i17]);
                    if ((aVar3.f10003a || parameters.A) && (aVar2 == null || aVar3.compareTo(aVar2) > 0)) {
                        i14 = i13;
                        i15 = i17;
                        aVar2 = aVar3;
                    }
                }
            }
            i13++;
        }
        if (i14 == -1) {
            return null;
        }
        TrackGroup trackGroup2 = trackGroupArr[i14];
        if (parameters.f10057v || parameters.u || !z10) {
            i11 = 0;
            aVar = null;
        } else {
            int[] iArr3 = iArr[i14];
            int i18 = parameters.f10052p;
            boolean z12 = parameters.B;
            boolean z13 = parameters.C;
            boolean z14 = parameters.D;
            Format format = trackGroup2.f9689b[i15];
            int i19 = trackGroup2.f9688a;
            int[] iArr4 = new int[i19];
            int i20 = 0;
            int i21 = 0;
            while (i20 < i19) {
                if (i20 != i15) {
                    Format format2 = trackGroup2.f9689b[i20];
                    if (e(iArr3[i20], z11)) {
                        int i22 = format2.f9422h;
                        if (i22 != -1 && i22 <= i18) {
                            if (!z14) {
                                int i23 = format2.f9437y;
                                if (i23 != -1) {
                                    if (i23 == format.f9437y) {
                                        if (!z12) {
                                        }
                                        if (!z13) {
                                            i12 = format2.f9438z;
                                            if (i12 != -1) {
                                            }
                                        }
                                        iArr4[i21] = i20;
                                        i21++;
                                    }
                                }
                            } else if (!z12 || ((str = format2.f9425l) != null && TextUtils.equals(str, format.f9425l))) {
                                if (!z13) {
                                    i12 = format2.f9438z;
                                    if (i12 != -1 || i12 != format.f9438z) {
                                    }
                                }
                                iArr4[i21] = i20;
                                i21++;
                            }
                        }
                    }
                } else {
                    iArr4[i21] = i20;
                    i21++;
                }
                i20++;
                z11 = false;
            }
            int[] iArrCopyOf = Arrays.copyOf(iArr4, i21);
            if (iArrCopyOf.length > 1) {
                i11 = 0;
                aVar = new com.google.android.exoplayer2.trackselection.b.a(trackGroup2, iArrCopyOf, 0);
            } else {
                i11 = 0;
                aVar = null;
            }
        }
        if (aVar == null) {
            aVar = new com.google.android.exoplayer2.trackselection.b.a(trackGroup2, new int[]{i15}, i11);
        }
        aVar2.getClass();
        return Pair.create(aVar, aVar2);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x005a  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r13v4, types: [com.google.android.exoplayer2.trackselection.DefaultTrackSelector$e] */
    /* JADX WARN: Type inference failed for: r2v23 */
    /* JADX WARN: Type inference failed for: r2v24 */
    /* JADX WARN: Type inference failed for: r2v25 */
    /* JADX WARN: Type inference failed for: r2v26 */
    /* JADX WARN: Type inference failed for: r2v4, types: [com.google.android.exoplayer2.source.TrackGroup] */
    /* JADX WARN: Type inference failed for: r2v5 */
    /* JADX WARN: Type inference failed for: r2v6 */
    /* JADX WARN: Type inference failed for: r2v7 */
    /* JADX WARN: Type inference failed for: r6v0 */
    /* JADX WARN: Type inference failed for: r6v1 */
    /* JADX WARN: Type inference failed for: r6v2, types: [com.google.android.exoplayer2.trackselection.DefaultTrackSelector$e] */
    /* JADX WARN: Type inference failed for: r6v23 */
    /* JADX WARN: Type inference failed for: r6v24 */
    /* JADX WARN: Type inference failed for: r6v25 */
    /* JADX WARN: Type inference failed for: r6v3 */
    /* JADX WARN: Type inference failed for: r6v4 */
    public com.google.android.exoplayer2.trackselection.b.a i(TrackGroupArray trackGroupArray, int[][] iArr, int i10, Parameters parameters) throws c5.m {
        com.google.android.exoplayer2.trackselection.b.a aVar;
        com.google.android.exoplayer2.trackselection.b.a aVar2;
        int i11;
        TrackGroup trackGroup;
        String str;
        int i12;
        HashSet hashSet;
        TrackGroup trackGroup2;
        int i13;
        int i14;
        TrackGroupArray trackGroupArray2 = trackGroupArray;
        Parameters parameters2 = parameters;
        boolean z10 = parameters2.f10057v;
        boolean z11 = parameters2.f10047k;
        int i15 = parameters2.j;
        int i16 = parameters2.f10046i;
        if (z10 || parameters2.u) {
            aVar = null;
            aVar2 = null;
            break;
        }
        int i17 = parameters2.f9998z ? 24 : 16;
        boolean z12 = parameters2.f9997y && (i10 & i17) != 0;
        int i18 = 0;
        while (true) {
            if (i18 >= trackGroupArray2.f9692a) {
                aVar = null;
                aVar2 = null;
                break;
            }
            TrackGroup trackGroup3 = trackGroupArray2.f9693b[i18];
            int[] iArr2 = iArr[i18];
            int i19 = parameters2.f10038a;
            int i20 = parameters2.f10039b;
            int i21 = parameters2.f10040c;
            int i22 = parameters2.f10041d;
            int i23 = parameters2.f10042e;
            aVar = null;
            int i24 = parameters2.f10043f;
            int i25 = parameters2.f10044g;
            boolean z13 = z12;
            int i26 = parameters2.f10045h;
            int i27 = trackGroup3.f9688a;
            Format[] formatArr = trackGroup3.f9689b;
            int[] iArrB = f9990f;
            if (i27 < 2) {
                i11 = i18;
                trackGroup = trackGroup3;
            } else {
                ArrayList arrayListD = d(trackGroup3, i16, i15, z11);
                if (arrayListD.size() < 2) {
                    i11 = i18;
                    trackGroup = trackGroup3;
                } else {
                    if (z13) {
                        i11 = i18;
                        trackGroup = trackGroup3;
                        str = null;
                    } else {
                        HashSet hashSet2 = new HashSet();
                        int i28 = i18;
                        String str2 = null;
                        int i29 = 0;
                        int i30 = 0;
                        while (i30 < arrayListD.size()) {
                            String str3 = formatArr[((Integer) arrayListD.get(i30)).intValue()].f9425l;
                            if (hashSet2.add(str3)) {
                                i12 = i30;
                                hashSet = hashSet2;
                                String str4 = str3;
                                int i31 = 0;
                                int i32 = 0;
                                while (i31 < arrayListD.size()) {
                                    int iIntValue = ((Integer) arrayListD.get(i31)).intValue();
                                    int i33 = i31;
                                    TrackGroup trackGroup4 = trackGroup3;
                                    String str5 = str4;
                                    int i34 = i28;
                                    int i35 = i23;
                                    if (f(formatArr[iIntValue], str5, iArr2[iIntValue], i17, i19, i20, i21, i22, i35, i24, i25, i26)) {
                                        i32++;
                                    }
                                    i23 = i35;
                                    i28 = i34;
                                    str4 = str5;
                                    trackGroup3 = trackGroup4;
                                    i31 = i33 + 1;
                                }
                                trackGroup2 = trackGroup3;
                                String str6 = str4;
                                i13 = i28;
                                i14 = i23;
                                if (i32 > i29) {
                                    i29 = i32;
                                    str2 = str6;
                                }
                            } else {
                                i12 = i30;
                                hashSet = hashSet2;
                                trackGroup2 = trackGroup3;
                                i13 = i28;
                                i14 = i23;
                            }
                            trackGroup3 = trackGroup2;
                            i30 = i12 + 1;
                            i23 = i14;
                            hashSet2 = hashSet;
                            i28 = i13;
                        }
                        trackGroup = trackGroup3;
                        i11 = i28;
                        str = str2;
                    }
                    int i36 = i23;
                    for (int size = arrayListD.size() - 1; size >= 0; size--) {
                        int iIntValue2 = ((Integer) arrayListD.get(size)).intValue();
                        if (!f(formatArr[iIntValue2], str, iArr2[iIntValue2], i17, i19, i20, i21, i22, i36, i24, i25, i26)) {
                            arrayListD.remove(size);
                        }
                    }
                    if (arrayListD.size() >= 2) {
                        iArrB = s9.a.b(arrayListD);
                    }
                }
            }
            int[] iArr3 = iArrB;
            if (iArr3.length > 0) {
                aVar2 = new com.google.android.exoplayer2.trackselection.b.a(trackGroup, iArr3, 0);
                break;
            }
            i18 = i11 + 1;
            z12 = z13;
            parameters2 = parameters;
        }
        if (aVar2 != null) {
            return aVar2;
        }
        int i37 = -1;
        com.google.android.exoplayer2.trackselection.b.a aVar3 = aVar;
        ?? r10 = aVar3;
        int i38 = 0;
        ?? r11 = aVar3;
        while (i38 < trackGroupArray2.f9692a) {
            TrackGroup trackGroup5 = trackGroupArray2.f9693b[i38];
            ArrayList arrayListD2 = d(trackGroup5, i16, i15, z11);
            int[] iArr4 = iArr[i38];
            int i39 = 0;
            ?? r12 = r11;
            ?? r13 = r10;
            while (i39 < trackGroup5.f9688a) {
                Format format = trackGroup5.f9689b[i39];
                if ((format.f9419e & 16384) == 0 && e(iArr4[i39], parameters.E)) {
                    ?? eVar = new e(format, parameters, iArr4[i39], arrayListD2.contains(Integer.valueOf(i39)));
                    if ((eVar.f10031a || parameters.f9996x) && (r13 == 0 || eVar.compareTo(r13) > 0)) {
                        r12 = trackGroup5;
                        i37 = i39;
                        r13 = eVar;
                    }
                }
                i39++;
                r12 = r12;
                r13 = r13;
            }
            i38++;
            trackGroupArray2 = trackGroupArray;
            r11 = r12;
            r10 = r13;
        }
        return r11 == 0 ? aVar : new com.google.android.exoplayer2.trackselection.b.a(r11, new int[]{i37}, 0);
    }

    public void j(Parameters parameters) {
        m0 m0Var;
        if (this.f9994e.getAndSet(parameters).equals(parameters) || (m0Var = this.f4559a) == null) {
            return;
        }
        m0Var.f5105g.k(10);
    }
}
