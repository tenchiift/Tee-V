package androidx.recyclerview.widget;

import android.content.Context;
import android.graphics.PointF;
import android.graphics.Rect;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import com.huawei.hms.framework.common.NetworkUtil;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.BitSet;
import java.util.WeakHashMap;
import t0.i0;
import t0.p0;

/* JADX INFO: loaded from: classes.dex */
public class StaggeredGridLayoutManager extends RecyclerView.o implements RecyclerView.y.b {
    public final LazySpanLookup B;
    public final int C;
    public boolean D;
    public boolean E;
    public SavedState F;
    public final Rect G;
    public final b H;
    public final boolean I;
    public int[] J;
    public final a K;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f3848p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final d[] f3849q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final t f3850r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final t f3851s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int f3852t;
    public int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final n f3853v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public boolean f3854w;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final BitSet f3856y;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f3855x = false;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f3857z = -1;
    public int A = Integer.MIN_VALUE;

    public static class LazySpanLookup {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int[] f3858a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public ArrayList f3859b;

        public static class FullSpanItem implements Parcelable {
            public static final Parcelable.Creator<FullSpanItem> CREATOR = new a();

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public int f3860a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public int f3861b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public int[] f3862c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public boolean f3863d;

            public class a implements Parcelable.Creator<FullSpanItem> {
                @Override // android.os.Parcelable.Creator
                public final FullSpanItem createFromParcel(Parcel parcel) {
                    FullSpanItem fullSpanItem = new FullSpanItem();
                    fullSpanItem.f3860a = parcel.readInt();
                    fullSpanItem.f3861b = parcel.readInt();
                    fullSpanItem.f3863d = parcel.readInt() == 1;
                    int i10 = parcel.readInt();
                    if (i10 > 0) {
                        int[] iArr = new int[i10];
                        fullSpanItem.f3862c = iArr;
                        parcel.readIntArray(iArr);
                    }
                    return fullSpanItem;
                }

                @Override // android.os.Parcelable.Creator
                public final FullSpanItem[] newArray(int i10) {
                    return new FullSpanItem[i10];
                }
            }

            @Override // android.os.Parcelable
            public final int describeContents() {
                return 0;
            }

            public final String toString() {
                return "FullSpanItem{mPosition=" + this.f3860a + ", mGapDir=" + this.f3861b + ", mHasUnwantedGapAfter=" + this.f3863d + ", mGapPerSpan=" + Arrays.toString(this.f3862c) + '}';
            }

            @Override // android.os.Parcelable
            public final void writeToParcel(Parcel parcel, int i10) {
                parcel.writeInt(this.f3860a);
                parcel.writeInt(this.f3861b);
                parcel.writeInt(this.f3863d ? 1 : 0);
                int[] iArr = this.f3862c;
                if (iArr == null || iArr.length <= 0) {
                    parcel.writeInt(0);
                } else {
                    parcel.writeInt(iArr.length);
                    parcel.writeIntArray(this.f3862c);
                }
            }
        }

        public final void a() {
            int[] iArr = this.f3858a;
            if (iArr != null) {
                Arrays.fill(iArr, -1);
            }
            this.f3859b = null;
        }

        public final void b(int i10) {
            int[] iArr = this.f3858a;
            if (iArr == null) {
                int[] iArr2 = new int[Math.max(i10, 10) + 1];
                this.f3858a = iArr2;
                Arrays.fill(iArr2, -1);
            } else if (i10 >= iArr.length) {
                int length = iArr.length;
                while (length <= i10) {
                    length *= 2;
                }
                int[] iArr3 = new int[length];
                this.f3858a = iArr3;
                System.arraycopy(iArr, 0, iArr3, 0, iArr.length);
                int[] iArr4 = this.f3858a;
                Arrays.fill(iArr4, iArr.length, iArr4.length, -1);
            }
        }

        public final void c(int i10, int i11) {
            int[] iArr = this.f3858a;
            if (iArr == null || i10 >= iArr.length) {
                return;
            }
            int i12 = i10 + i11;
            b(i12);
            int[] iArr2 = this.f3858a;
            System.arraycopy(iArr2, i10, iArr2, i12, (iArr2.length - i10) - i11);
            Arrays.fill(this.f3858a, i10, i12, -1);
            ArrayList arrayList = this.f3859b;
            if (arrayList == null) {
                return;
            }
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                FullSpanItem fullSpanItem = (FullSpanItem) this.f3859b.get(size);
                int i13 = fullSpanItem.f3860a;
                if (i13 >= i10) {
                    fullSpanItem.f3860a = i13 + i11;
                }
            }
        }

        public final void d(int i10, int i11) {
            int[] iArr = this.f3858a;
            if (iArr == null || i10 >= iArr.length) {
                return;
            }
            int i12 = i10 + i11;
            b(i12);
            int[] iArr2 = this.f3858a;
            System.arraycopy(iArr2, i12, iArr2, i10, (iArr2.length - i10) - i11);
            int[] iArr3 = this.f3858a;
            Arrays.fill(iArr3, iArr3.length - i11, iArr3.length, -1);
            ArrayList arrayList = this.f3859b;
            if (arrayList == null) {
                return;
            }
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                FullSpanItem fullSpanItem = (FullSpanItem) this.f3859b.get(size);
                int i13 = fullSpanItem.f3860a;
                if (i13 >= i10) {
                    if (i13 < i12) {
                        this.f3859b.remove(size);
                    } else {
                        fullSpanItem.f3860a = i13 - i11;
                    }
                }
            }
        }
    }

    public static class SavedState implements Parcelable {
        public static final Parcelable.Creator<SavedState> CREATOR = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f3864a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f3865b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f3866c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int[] f3867d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f3868e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int[] f3869f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public ArrayList f3870g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f3871h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f3872i;
        public boolean j;

        public class a implements Parcelable.Creator<SavedState> {
            @Override // android.os.Parcelable.Creator
            public final SavedState createFromParcel(Parcel parcel) {
                SavedState savedState = new SavedState();
                savedState.f3864a = parcel.readInt();
                savedState.f3865b = parcel.readInt();
                int i10 = parcel.readInt();
                savedState.f3866c = i10;
                if (i10 > 0) {
                    int[] iArr = new int[i10];
                    savedState.f3867d = iArr;
                    parcel.readIntArray(iArr);
                }
                int i11 = parcel.readInt();
                savedState.f3868e = i11;
                if (i11 > 0) {
                    int[] iArr2 = new int[i11];
                    savedState.f3869f = iArr2;
                    parcel.readIntArray(iArr2);
                }
                savedState.f3871h = parcel.readInt() == 1;
                savedState.f3872i = parcel.readInt() == 1;
                savedState.j = parcel.readInt() == 1;
                savedState.f3870g = parcel.readArrayList(LazySpanLookup.FullSpanItem.class.getClassLoader());
                return savedState;
            }

            @Override // android.os.Parcelable.Creator
            public final SavedState[] newArray(int i10) {
                return new SavedState[i10];
            }
        }

        @Override // android.os.Parcelable
        public final int describeContents() {
            return 0;
        }

        @Override // android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            parcel.writeInt(this.f3864a);
            parcel.writeInt(this.f3865b);
            parcel.writeInt(this.f3866c);
            if (this.f3866c > 0) {
                parcel.writeIntArray(this.f3867d);
            }
            parcel.writeInt(this.f3868e);
            if (this.f3868e > 0) {
                parcel.writeIntArray(this.f3869f);
            }
            parcel.writeInt(this.f3871h ? 1 : 0);
            parcel.writeInt(this.f3872i ? 1 : 0);
            parcel.writeInt(this.j ? 1 : 0);
            parcel.writeList(this.f3870g);
        }
    }

    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            StaggeredGridLayoutManager.this.P0();
        }
    }

    public class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f3874a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f3875b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f3876c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f3877d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f3878e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int[] f3879f;

        public b() {
            a();
        }

        public final void a() {
            this.f3874a = -1;
            this.f3875b = Integer.MIN_VALUE;
            this.f3876c = false;
            this.f3877d = false;
            this.f3878e = false;
            int[] iArr = this.f3879f;
            if (iArr != null) {
                Arrays.fill(iArr, -1);
            }
        }
    }

    public static class c extends RecyclerView.p {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public d f3881e;
    }

    public class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ArrayList<View> f3882a = new ArrayList<>();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f3883b = Integer.MIN_VALUE;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f3884c = Integer.MIN_VALUE;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f3885d = 0;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f3886e;

        public d(int i10) {
            this.f3886e = i10;
        }

        public final void a() {
            View view = (View) a9.b.b(1, this.f3882a);
            c cVar = (c) view.getLayoutParams();
            this.f3884c = StaggeredGridLayoutManager.this.f3850r.b(view);
            cVar.getClass();
        }

        public final void b() {
            this.f3882a.clear();
            this.f3883b = Integer.MIN_VALUE;
            this.f3884c = Integer.MIN_VALUE;
            this.f3885d = 0;
        }

        public final int c() {
            boolean z10 = StaggeredGridLayoutManager.this.f3854w;
            ArrayList<View> arrayList = this.f3882a;
            return z10 ? e(arrayList.size() - 1, -1) : e(0, arrayList.size());
        }

        public final int d() {
            boolean z10 = StaggeredGridLayoutManager.this.f3854w;
            ArrayList<View> arrayList = this.f3882a;
            return z10 ? e(0, arrayList.size()) : e(arrayList.size() - 1, -1);
        }

        public final int e(int i10, int i11) {
            StaggeredGridLayoutManager staggeredGridLayoutManager = StaggeredGridLayoutManager.this;
            int iK = staggeredGridLayoutManager.f3850r.k();
            int iG = staggeredGridLayoutManager.f3850r.g();
            int i12 = i11 > i10 ? 1 : -1;
            while (i10 != i11) {
                View view = this.f3882a.get(i10);
                int iE = staggeredGridLayoutManager.f3850r.e(view);
                int iB = staggeredGridLayoutManager.f3850r.b(view);
                boolean z10 = iE <= iG;
                boolean z11 = iB >= iK;
                if (z10 && z11 && (iE < iK || iB > iG)) {
                    return RecyclerView.o.L(view);
                }
                i10 += i12;
            }
            return -1;
        }

        public final int f(int i10) {
            int i11 = this.f3884c;
            if (i11 != Integer.MIN_VALUE) {
                return i11;
            }
            if (this.f3882a.size() == 0) {
                return i10;
            }
            a();
            return this.f3884c;
        }

        public final View g(int i10, int i11) {
            StaggeredGridLayoutManager staggeredGridLayoutManager = StaggeredGridLayoutManager.this;
            ArrayList<View> arrayList = this.f3882a;
            View view = null;
            if (i11 != -1) {
                int size = arrayList.size() - 1;
                while (size >= 0) {
                    View view2 = arrayList.get(size);
                    if ((staggeredGridLayoutManager.f3854w && RecyclerView.o.L(view2) >= i10) || ((!staggeredGridLayoutManager.f3854w && RecyclerView.o.L(view2) <= i10) || !view2.hasFocusable())) {
                        break;
                    }
                    size--;
                    view = view2;
                }
                return view;
            }
            int size2 = arrayList.size();
            int i12 = 0;
            while (i12 < size2) {
                View view3 = arrayList.get(i12);
                if ((staggeredGridLayoutManager.f3854w && RecyclerView.o.L(view3) <= i10) || ((!staggeredGridLayoutManager.f3854w && RecyclerView.o.L(view3) >= i10) || !view3.hasFocusable())) {
                    break;
                }
                i12++;
                view = view3;
            }
            return view;
        }

        public final int h(int i10) {
            int i11 = this.f3883b;
            if (i11 != Integer.MIN_VALUE) {
                return i11;
            }
            ArrayList<View> arrayList = this.f3882a;
            if (arrayList.size() == 0) {
                return i10;
            }
            View view = arrayList.get(0);
            c cVar = (c) view.getLayoutParams();
            this.f3883b = StaggeredGridLayoutManager.this.f3850r.e(view);
            cVar.getClass();
            return this.f3883b;
        }
    }

    public StaggeredGridLayoutManager(Context context, AttributeSet attributeSet, int i10, int i11) {
        this.f3848p = -1;
        this.f3854w = false;
        LazySpanLookup lazySpanLookup = new LazySpanLookup();
        this.B = lazySpanLookup;
        this.C = 2;
        this.G = new Rect();
        this.H = new b();
        this.I = true;
        this.K = new a();
        RecyclerView.o.c cVarM = RecyclerView.o.M(context, attributeSet, i10, i11);
        int i12 = cVarM.f3794a;
        if (i12 != 0 && i12 != 1) {
            throw new IllegalArgumentException("invalid orientation.");
        }
        c(null);
        if (i12 != this.f3852t) {
            this.f3852t = i12;
            t tVar = this.f3850r;
            this.f3850r = this.f3851s;
            this.f3851s = tVar;
            A0();
        }
        int i13 = cVarM.f3795b;
        c(null);
        if (i13 != this.f3848p) {
            lazySpanLookup.a();
            A0();
            this.f3848p = i13;
            this.f3856y = new BitSet(this.f3848p);
            this.f3849q = new d[this.f3848p];
            for (int i14 = 0; i14 < this.f3848p; i14++) {
                this.f3849q[i14] = new d(i14);
            }
            A0();
        }
        boolean z10 = cVarM.f3796c;
        c(null);
        SavedState savedState = this.F;
        if (savedState != null && savedState.f3871h != z10) {
            savedState.f3871h = z10;
        }
        this.f3854w = z10;
        A0();
        n nVar = new n();
        nVar.f4043a = true;
        nVar.f4048f = 0;
        nVar.f4049g = 0;
        this.f3853v = nVar;
        this.f3850r = t.a(this, this.f3852t);
        this.f3851s = t.a(this, 1 - this.f3852t);
    }

    public static int p1(int i10, int i11, int i12) {
        int mode;
        return (!(i11 == 0 && i12 == 0) && ((mode = View.MeasureSpec.getMode(i10)) == Integer.MIN_VALUE || mode == 1073741824)) ? View.MeasureSpec.makeMeasureSpec(Math.max(0, (View.MeasureSpec.getSize(i10) - i11) - i12), mode) : i10;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int B0(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        return l1(i10, vVar, zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void C0(int i10) {
        SavedState savedState = this.F;
        if (savedState != null && savedState.f3864a != i10) {
            savedState.f3867d = null;
            savedState.f3866c = 0;
            savedState.f3864a = -1;
            savedState.f3865b = -1;
        }
        this.f3857z = i10;
        this.A = Integer.MIN_VALUE;
        A0();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int D0(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        return l1(i10, vVar, zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void G0(Rect rect, int i10, int i11) {
        int iH;
        int iH2;
        int iJ = J() + I();
        int iH3 = H() + K();
        int i12 = this.f3852t;
        int i13 = this.f3848p;
        if (i12 == 1) {
            int iHeight = rect.height() + iH3;
            RecyclerView recyclerView = this.f3779b;
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            iH2 = RecyclerView.o.h(i11, iHeight, recyclerView.getMinimumHeight());
            iH = RecyclerView.o.h(i10, (this.u * i13) + iJ, this.f3779b.getMinimumWidth());
        } else {
            int iWidth = rect.width() + iJ;
            RecyclerView recyclerView2 = this.f3779b;
            WeakHashMap<View, p0> weakHashMap2 = i0.f33904a;
            iH = RecyclerView.o.h(i10, iWidth, recyclerView2.getMinimumWidth());
            iH2 = RecyclerView.o.h(i11, (this.u * i13) + iH3, this.f3779b.getMinimumHeight());
        }
        this.f3779b.setMeasuredDimension(iH, iH2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void M0(RecyclerView recyclerView, int i10) {
        o oVar = new o(recyclerView.getContext());
        oVar.f3818a = i10;
        N0(oVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int N(RecyclerView.v vVar, RecyclerView.z zVar) {
        if (this.f3852t == 0) {
            return Math.min(this.f3848p, zVar.b());
        }
        return -1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean O0() {
        return this.F == null;
    }

    public final boolean P0() {
        int iW0;
        if (w() != 0 && this.C != 0 && this.f3784g) {
            if (this.f3855x) {
                iW0 = X0();
                W0();
            } else {
                iW0 = W0();
                X0();
            }
            if (iW0 == 0 && b1() != null) {
                this.B.a();
                this.f3783f = true;
                A0();
                return true;
            }
        }
        return false;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean Q() {
        return this.C != 0;
    }

    public final int Q0(RecyclerView.z zVar) {
        if (w() == 0) {
            return 0;
        }
        boolean z10 = !this.I;
        return y.b(zVar, this.f3850r, T0(z10), S0(z10), this, this.I, this.f3855x);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean R() {
        return this.f3854w;
    }

    /* JADX WARN: Type inference failed for: r8v2 */
    /* JADX WARN: Type inference failed for: r8v24 */
    /* JADX WARN: Type inference failed for: r8v3, types: [boolean, int] */
    public final int R0(RecyclerView.v vVar, n nVar, RecyclerView.z zVar) {
        d dVar;
        ?? r10;
        int iH;
        int iC;
        int iK;
        int iC2;
        int i10;
        int i11;
        int i12;
        int i13 = 1;
        this.f3856y.set(0, this.f3848p, true);
        n nVar2 = this.f3853v;
        int i14 = nVar2.f4051i ? nVar.f4047e == 1 ? NetworkUtil.UNAVAILABLE : Integer.MIN_VALUE : nVar.f4047e == 1 ? nVar.f4049g + nVar.f4044b : nVar.f4048f - nVar.f4044b;
        int i15 = nVar.f4047e;
        for (int i16 = 0; i16 < this.f3848p; i16++) {
            if (!this.f3849q[i16].f3882a.isEmpty()) {
                o1(this.f3849q[i16], i15, i14);
            }
        }
        int iG = this.f3855x ? this.f3850r.g() : this.f3850r.k();
        boolean z10 = false;
        while (true) {
            int i17 = nVar.f4045c;
            if (i17 < 0 || i17 >= zVar.b() || (!nVar2.f4051i && this.f3856y.isEmpty())) {
                break;
            }
            View viewD = vVar.d(nVar.f4045c);
            nVar.f4045c += nVar.f4046d;
            c cVar = (c) viewD.getLayoutParams();
            int layoutPosition = cVar.f3798a.getLayoutPosition();
            LazySpanLookup lazySpanLookup = this.B;
            int[] iArr = lazySpanLookup.f3858a;
            int i18 = (iArr == null || layoutPosition >= iArr.length) ? -1 : iArr[layoutPosition];
            if (i18 == -1) {
                if (f1(nVar.f4047e)) {
                    i11 = this.f3848p - i13;
                    i10 = -1;
                    i12 = -1;
                } else {
                    i10 = this.f3848p;
                    i11 = 0;
                    i12 = 1;
                }
                d dVar2 = null;
                if (nVar.f4047e == i13) {
                    int iK2 = this.f3850r.k();
                    int i19 = NetworkUtil.UNAVAILABLE;
                    while (i11 != i10) {
                        d dVar3 = this.f3849q[i11];
                        int iF = dVar3.f(iK2);
                        if (iF < i19) {
                            i19 = iF;
                            dVar2 = dVar3;
                        }
                        i11 += i12;
                    }
                } else {
                    int iG2 = this.f3850r.g();
                    int i20 = Integer.MIN_VALUE;
                    while (i11 != i10) {
                        d dVar4 = this.f3849q[i11];
                        int iH2 = dVar4.h(iG2);
                        if (iH2 > i20) {
                            dVar2 = dVar4;
                            i20 = iH2;
                        }
                        i11 += i12;
                    }
                }
                dVar = dVar2;
                lazySpanLookup.b(layoutPosition);
                lazySpanLookup.f3858a[layoutPosition] = dVar.f3886e;
            } else {
                dVar = this.f3849q[i18];
            }
            cVar.f3881e = dVar;
            if (nVar.f4047e == 1) {
                r10 = 0;
                b(viewD, -1, false);
            } else {
                r10 = 0;
                b(viewD, 0, false);
            }
            if (this.f3852t == 1) {
                d1(viewD, RecyclerView.o.x(this.u, this.f3788l, r10, ((ViewGroup.MarginLayoutParams) cVar).width, r10), RecyclerView.o.x(this.f3791o, this.f3789m, H() + K(), ((ViewGroup.MarginLayoutParams) cVar).height, true));
            } else {
                d1(viewD, RecyclerView.o.x(this.f3790n, this.f3788l, J() + I(), ((ViewGroup.MarginLayoutParams) cVar).width, true), RecyclerView.o.x(this.u, this.f3789m, 0, ((ViewGroup.MarginLayoutParams) cVar).height, false));
            }
            if (nVar.f4047e == 1) {
                iC = dVar.f(iG);
                iH = this.f3850r.c(viewD) + iC;
            } else {
                iH = dVar.h(iG);
                iC = iH - this.f3850r.c(viewD);
            }
            if (nVar.f4047e == 1) {
                d dVar5 = cVar.f3881e;
                dVar5.getClass();
                c cVar2 = (c) viewD.getLayoutParams();
                cVar2.f3881e = dVar5;
                ArrayList<View> arrayList = dVar5.f3882a;
                arrayList.add(viewD);
                dVar5.f3884c = Integer.MIN_VALUE;
                if (arrayList.size() == 1) {
                    dVar5.f3883b = Integer.MIN_VALUE;
                }
                if (cVar2.f3798a.isRemoved() || cVar2.f3798a.isUpdated()) {
                    dVar5.f3885d = StaggeredGridLayoutManager.this.f3850r.c(viewD) + dVar5.f3885d;
                }
            } else {
                d dVar6 = cVar.f3881e;
                dVar6.getClass();
                c cVar3 = (c) viewD.getLayoutParams();
                cVar3.f3881e = dVar6;
                ArrayList<View> arrayList2 = dVar6.f3882a;
                arrayList2.add(0, viewD);
                dVar6.f3883b = Integer.MIN_VALUE;
                if (arrayList2.size() == 1) {
                    dVar6.f3884c = Integer.MIN_VALUE;
                }
                if (cVar3.f3798a.isRemoved() || cVar3.f3798a.isUpdated()) {
                    dVar6.f3885d = StaggeredGridLayoutManager.this.f3850r.c(viewD) + dVar6.f3885d;
                }
            }
            if (c1() && this.f3852t == 1) {
                iC2 = this.f3851s.g() - (((this.f3848p - 1) - dVar.f3886e) * this.u);
                iK = iC2 - this.f3851s.c(viewD);
            } else {
                iK = this.f3851s.k() + (dVar.f3886e * this.u);
                iC2 = this.f3851s.c(viewD) + iK;
            }
            if (this.f3852t == 1) {
                RecyclerView.o.U(viewD, iK, iC, iC2, iH);
            } else {
                RecyclerView.o.U(viewD, iC, iK, iH, iC2);
            }
            o1(dVar, nVar2.f4047e, i14);
            h1(vVar, nVar2);
            if (nVar2.f4050h && viewD.hasFocusable()) {
                this.f3856y.set(dVar.f3886e, false);
            }
            i13 = 1;
            z10 = true;
        }
        if (!z10) {
            h1(vVar, nVar2);
        }
        int iK3 = nVar2.f4047e == -1 ? this.f3850r.k() - Z0(this.f3850r.k()) : Y0(this.f3850r.g()) - this.f3850r.g();
        if (iK3 > 0) {
            return Math.min(nVar.f4044b, iK3);
        }
        return 0;
    }

    public final View S0(boolean z10) {
        int iK = this.f3850r.k();
        int iG = this.f3850r.g();
        View view = null;
        for (int iW = w() - 1; iW >= 0; iW--) {
            View viewV = v(iW);
            int iE = this.f3850r.e(viewV);
            int iB = this.f3850r.b(viewV);
            if (iB > iK && iE < iG) {
                if (iB <= iG || !z10) {
                    return viewV;
                }
                if (view == null) {
                    view = viewV;
                }
            }
        }
        return view;
    }

    public final View T0(boolean z10) {
        int iK = this.f3850r.k();
        int iG = this.f3850r.g();
        int iW = w();
        View view = null;
        for (int i10 = 0; i10 < iW; i10++) {
            View viewV = v(i10);
            int iE = this.f3850r.e(viewV);
            if (this.f3850r.b(viewV) > iK && iE < iG) {
                if (iE >= iK || !z10) {
                    return viewV;
                }
                if (view == null) {
                    view = viewV;
                }
            }
        }
        return view;
    }

    public final void U0(RecyclerView.v vVar, RecyclerView.z zVar, boolean z10) {
        int iG;
        int iY0 = Y0(Integer.MIN_VALUE);
        if (iY0 != Integer.MIN_VALUE && (iG = this.f3850r.g() - iY0) > 0) {
            int i10 = iG - (-l1(-iG, vVar, zVar));
            if (!z10 || i10 <= 0) {
                return;
            }
            this.f3850r.o(i10);
        }
    }

    public final void V0(RecyclerView.v vVar, RecyclerView.z zVar, boolean z10) {
        int iK;
        int iZ0 = Z0(NetworkUtil.UNAVAILABLE);
        if (iZ0 != Integer.MAX_VALUE && (iK = iZ0 - this.f3850r.k()) > 0) {
            int iL1 = iK - l1(iK, vVar, zVar);
            if (!z10 || iL1 <= 0) {
                return;
            }
            this.f3850r.o(-iL1);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void W(int i10) {
        super.W(i10);
        for (int i11 = 0; i11 < this.f3848p; i11++) {
            d dVar = this.f3849q[i11];
            int i12 = dVar.f3883b;
            if (i12 != Integer.MIN_VALUE) {
                dVar.f3883b = i12 + i10;
            }
            int i13 = dVar.f3884c;
            if (i13 != Integer.MIN_VALUE) {
                dVar.f3884c = i13 + i10;
            }
        }
    }

    public final int W0() {
        if (w() == 0) {
            return 0;
        }
        return RecyclerView.o.L(v(0));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void X(int i10) {
        super.X(i10);
        for (int i11 = 0; i11 < this.f3848p; i11++) {
            d dVar = this.f3849q[i11];
            int i12 = dVar.f3883b;
            if (i12 != Integer.MIN_VALUE) {
                dVar.f3883b = i12 + i10;
            }
            int i13 = dVar.f3884c;
            if (i13 != Integer.MIN_VALUE) {
                dVar.f3884c = i13 + i10;
            }
        }
    }

    public final int X0() {
        int iW = w();
        if (iW == 0) {
            return 0;
        }
        return RecyclerView.o.L(v(iW - 1));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void Y(RecyclerView.f fVar) {
        this.B.a();
        for (int i10 = 0; i10 < this.f3848p; i10++) {
            this.f3849q[i10].b();
        }
    }

    public final int Y0(int i10) {
        int iF = this.f3849q[0].f(i10);
        for (int i11 = 1; i11 < this.f3848p; i11++) {
            int iF2 = this.f3849q[i11].f(i10);
            if (iF2 > iF) {
                iF = iF2;
            }
        }
        return iF;
    }

    public final int Z0(int i10) {
        int iH = this.f3849q[0].h(i10);
        for (int i11 = 1; i11 < this.f3848p; i11++) {
            int iH2 = this.f3849q[i11].h(i10);
            if (iH2 < iH) {
                iH = iH2;
            }
        }
        return iH;
    }

    /* JADX WARN: Code duplicated, block: B:6:0x000c  */
    @Override // androidx.recyclerview.widget.RecyclerView.y.b
    public final PointF a(int i10) {
        int i11 = -1;
        if (w() != 0) {
            if ((i10 < W0()) == this.f3855x) {
                i11 = 1;
            }
        } else if (this.f3855x) {
            i11 = 1;
        }
        PointF pointF = new PointF();
        if (i11 == 0) {
            return null;
        }
        if (this.f3852t == 0) {
            pointF.x = i11;
            pointF.y = 0.0f;
            return pointF;
        }
        pointF.x = 0.0f;
        pointF.y = i11;
        return pointF;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0030  */
    /* JADX WARN: Code duplicated, block: B:22:0x0032 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:24:0x0035  */
    /* JADX WARN: Code duplicated, block: B:26:0x003d  */
    /* JADX WARN: Code duplicated, block: B:29:0x004a A[LOOP:0: B:25:0x003b->B:29:0x004a, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:30:0x004d A[EDGE_INSN: B:30:0x004d->B:31:0x004e BREAK  A[LOOP:0: B:25:0x003b->B:29:0x004a]] */
    /* JADX WARN: Code duplicated, block: B:32:0x0050  */
    /* JADX WARN: Code duplicated, block: B:35:0x005e  */
    /* JADX WARN: Code duplicated, block: B:38:0x006b A[LOOP:1: B:34:0x005c->B:38:0x006b, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:41:0x0071  */
    /* JADX WARN: Code duplicated, block: B:43:0x0082  */
    /* JADX WARN: Code duplicated, block: B:44:0x008c  */
    /* JADX WARN: Code duplicated, block: B:47:0x009d  */
    /* JADX WARN: Code duplicated, block: B:49:0x00a0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:51:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:52:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:53:0x00ae  */
    /* JADX WARN: Code duplicated, block: B:56:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:58:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:59:0x00bd  */
    /* JADX WARN: Code duplicated, block: B:61:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:63:0x004d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:64:0x004e A[EDGE_INSN: B:64:0x004e->B:31:0x004e BREAK  A[LOOP:0: B:25:0x003b->B:29:0x004a], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:65:0x006e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:66:0x006f A[EDGE_INSN: B:66:0x006f->B:40:0x006f BREAK  A[LOOP:1: B:34:0x005c->B:38:0x006b], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:67:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:68:? A[RETURN, SYNTHETIC] */
    public final void a1(int i10, int i11, int i12) {
        int i13;
        int i14;
        LazySpanLookup lazySpanLookup;
        int[] iArr;
        int iX0;
        ArrayList arrayList;
        LazySpanLookup.FullSpanItem fullSpanItem;
        int size;
        int i15;
        int i16;
        int size2;
        int iX1 = this.f3855x ? X0() : W0();
        if (i12 == 8) {
            if (i10 < i11) {
                i13 = i11 + 1;
            } else {
                i13 = i10 + 1;
                i14 = i11;
            }
            lazySpanLookup = this.B;
            iArr = lazySpanLookup.f3858a;
            if (iArr != null && i14 < iArr.length) {
                arrayList = lazySpanLookup.f3859b;
                if (arrayList != null) {
                    if (arrayList == null) {
                        size2 = arrayList.size() - 1;
                        while (true) {
                            if (size2 >= 0) {
                                fullSpanItem = null;
                                break;
                            }
                            fullSpanItem = (LazySpanLookup.FullSpanItem) lazySpanLookup.f3859b.get(size2);
                            if (fullSpanItem.f3860a == i14) {
                                break;
                            } else {
                                size2--;
                            }
                        }
                    } else {
                        fullSpanItem = null;
                        break;
                    }
                    if (fullSpanItem != null) {
                        lazySpanLookup.f3859b.remove(fullSpanItem);
                    }
                    size = lazySpanLookup.f3859b.size();
                    i15 = 0;
                    while (true) {
                        if (i15 < size) {
                            i15 = -1;
                            break;
                        } else if (((LazySpanLookup.FullSpanItem) lazySpanLookup.f3859b.get(i15)).f3860a >= i14) {
                            break;
                        } else {
                            i15++;
                        }
                    }
                    if (i15 != -1) {
                        LazySpanLookup.FullSpanItem fullSpanItem2 = (LazySpanLookup.FullSpanItem) lazySpanLookup.f3859b.get(i15);
                        lazySpanLookup.f3859b.remove(i15);
                        i16 = fullSpanItem2.f3860a;
                    } else {
                        i16 = -1;
                    }
                } else {
                    i16 = -1;
                }
                if (i16 == -1) {
                    int[] iArr2 = lazySpanLookup.f3858a;
                    Arrays.fill(iArr2, i14, iArr2.length, -1);
                    int length = lazySpanLookup.f3858a.length;
                } else {
                    Arrays.fill(lazySpanLookup.f3858a, i14, Math.min(i16 + 1, lazySpanLookup.f3858a.length), -1);
                }
            }
            if (i12 != 1) {
                lazySpanLookup.c(i10, i11);
            } else if (i12 != 2) {
                lazySpanLookup.d(i10, i11);
            } else if (i12 == 8) {
                lazySpanLookup.d(i10, 1);
                lazySpanLookup.c(i11, 1);
            }
            if (i13 <= iX1) {
                return;
            }
            if (this.f3855x) {
                iX0 = W0();
            } else {
                iX0 = X0();
            }
            if (i14 <= iX0) {
                A0();
            }
        }
        i13 = i10 + i11;
        i14 = i10;
        lazySpanLookup = this.B;
        iArr = lazySpanLookup.f3858a;
        if (iArr != null) {
            arrayList = lazySpanLookup.f3859b;
            if (arrayList != null) {
                if (arrayList == null) {
                    size2 = arrayList.size() - 1;
                    while (true) {
                        if (size2 >= 0) {
                            fullSpanItem = null;
                            break;
                        }
                        fullSpanItem = (LazySpanLookup.FullSpanItem) lazySpanLookup.f3859b.get(size2);
                        if (fullSpanItem.f3860a == i14) {
                            break;
                            break;
                        }
                        size2--;
                    }
                } else {
                    fullSpanItem = null;
                    break;
                }
                if (fullSpanItem != null) {
                    lazySpanLookup.f3859b.remove(fullSpanItem);
                }
                size = lazySpanLookup.f3859b.size();
                i15 = 0;
                while (true) {
                    if (i15 < size) {
                        i15 = -1;
                        break;
                    } else {
                        if (((LazySpanLookup.FullSpanItem) lazySpanLookup.f3859b.get(i15)).f3860a >= i14) {
                            break;
                            break;
                        }
                        i15++;
                    }
                }
                if (i15 != -1) {
                    LazySpanLookup.FullSpanItem fullSpanItem3 = (LazySpanLookup.FullSpanItem) lazySpanLookup.f3859b.get(i15);
                    lazySpanLookup.f3859b.remove(i15);
                    i16 = fullSpanItem3.f3860a;
                } else {
                    i16 = -1;
                }
            } else {
                i16 = -1;
            }
            if (i16 == -1) {
                int[] iArr3 = lazySpanLookup.f3858a;
                Arrays.fill(iArr3, i14, iArr3.length, -1);
                int length2 = lazySpanLookup.f3858a.length;
            } else {
                Arrays.fill(lazySpanLookup.f3858a, i14, Math.min(i16 + 1, lazySpanLookup.f3858a.length), -1);
            }
        }
        if (i12 != 1) {
            lazySpanLookup.c(i10, i11);
        } else if (i12 != 2) {
            lazySpanLookup.d(i10, i11);
        } else if (i12 == 8) {
            lazySpanLookup.d(i10, 1);
            lazySpanLookup.c(i11, 1);
        }
        if (i13 <= iX1) {
            return;
        }
        if (this.f3855x) {
            iX0 = W0();
        } else {
            iX0 = X0();
        }
        if (i14 <= iX0) {
            A0();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void b0(RecyclerView recyclerView, RecyclerView.v vVar) {
        RecyclerView recyclerView2 = this.f3779b;
        if (recyclerView2 != null) {
            recyclerView2.removeCallbacks(this.K);
        }
        for (int i10 = 0; i10 < this.f3848p; i10++) {
            this.f3849q[i10].b();
        }
        recyclerView.requestLayout();
    }

    /* JADX WARN: Code duplicated, block: B:51:0x00ee  */
    /* JADX WARN: Code duplicated, block: B:52:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:54:0x00f3  */
    /* JADX WARN: Code duplicated, block: B:55:0x00f5  */
    /* JADX WARN: Code duplicated, block: B:68:0x00f8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:74:0x002c A[SYNTHETIC] */
    public final View b1() {
        boolean z10;
        boolean z11;
        int iW = w();
        int i10 = iW - 1;
        BitSet bitSet = new BitSet(this.f3848p);
        bitSet.set(0, this.f3848p, true);
        byte b10 = (this.f3852t == 1 && c1()) ? (byte) 1 : (byte) -1;
        if (this.f3855x) {
            iW = -1;
        } else {
            i10 = 0;
        }
        int i11 = i10 < iW ? 1 : -1;
        while (i10 != iW) {
            View viewV = v(i10);
            c cVar = (c) viewV.getLayoutParams();
            if (bitSet.get(cVar.f3881e.f3886e)) {
                d dVar = cVar.f3881e;
                if (this.f3855x) {
                    int i12 = dVar.f3884c;
                    if (i12 == Integer.MIN_VALUE) {
                        dVar.a();
                        i12 = dVar.f3884c;
                    }
                    if (i12 < this.f3850r.g()) {
                        ((c) ((View) a9.b.b(1, dVar.f3882a)).getLayoutParams()).getClass();
                        return viewV;
                    }
                } else {
                    int i13 = dVar.f3883b;
                    ArrayList<View> arrayList = dVar.f3882a;
                    if (i13 == Integer.MIN_VALUE) {
                        View view = arrayList.get(0);
                        c cVar2 = (c) view.getLayoutParams();
                        dVar.f3883b = StaggeredGridLayoutManager.this.f3850r.e(view);
                        cVar2.getClass();
                        i13 = dVar.f3883b;
                    }
                    if (i13 > this.f3850r.k()) {
                        ((c) arrayList.get(0).getLayoutParams()).getClass();
                        return viewV;
                    }
                }
                bitSet.clear(cVar.f3881e.f3886e);
            }
            i10 += i11;
            if (i10 != iW) {
                View viewV2 = v(i10);
                if (this.f3855x) {
                    int iB = this.f3850r.b(viewV);
                    int iB2 = this.f3850r.b(viewV2);
                    if (iB >= iB2) {
                        if (iB == iB2) {
                            if (cVar.f3881e.f3886e - ((c) viewV2.getLayoutParams()).f3881e.f3886e < 0) {
                                z10 = true;
                            } else {
                                z10 = false;
                            }
                            if (b10 < 0) {
                                z11 = true;
                            } else {
                                z11 = false;
                            }
                            if (z10 != z11) {
                            }
                        } else {
                            continue;
                        }
                    }
                    return viewV;
                }
                int iE = this.f3850r.e(viewV);
                int iE2 = this.f3850r.e(viewV2);
                if (iE <= iE2) {
                    if (iE == iE2) {
                        if (cVar.f3881e.f3886e - ((c) viewV2.getLayoutParams()).f3881e.f3886e < 0) {
                            z10 = true;
                        } else {
                            z10 = false;
                        }
                        if (b10 < 0) {
                            z11 = true;
                        } else {
                            z11 = false;
                        }
                        if (z10 != z11) {
                        }
                    } else {
                        continue;
                    }
                }
                return viewV;
            }
        }
        return null;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void c(String str) {
        if (this.F == null) {
            super.c(str);
        }
    }

    /* JADX WARN: Code duplicated, block: B:31:0x0047  */
    /* JADX WARN: Code duplicated, block: B:37:0x0052  */
    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final View c0(View view, int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        View viewE;
        int i11;
        if (w() != 0) {
            RecyclerView recyclerView = this.f3779b;
            if (recyclerView == null || (viewE = recyclerView.E(view)) == null || this.f3778a.f3923c.contains(viewE)) {
                viewE = null;
            }
            if (viewE != null) {
                k1();
                if (i10 != 1) {
                    if (i10 != 2) {
                        if (i10 != 17) {
                            if (i10 != 33) {
                                if (i10 == 66 ? this.f3852t == 0 : !(i10 != 130 || this.f3852t != 1)) {
                                    i11 = 1;
                                }
                            } else if (this.f3852t == 1) {
                                i11 = -1;
                            }
                            i11 = Integer.MIN_VALUE;
                        } else if (this.f3852t == 0) {
                            i11 = -1;
                        } else {
                            i11 = Integer.MIN_VALUE;
                        }
                    } else if (this.f3852t != 1 && c1()) {
                        i11 = -1;
                    } else {
                        i11 = 1;
                    }
                } else if (this.f3852t != 1 && c1()) {
                    i11 = 1;
                } else {
                    i11 = -1;
                }
                if (i11 != Integer.MIN_VALUE) {
                    c cVar = (c) viewE.getLayoutParams();
                    cVar.getClass();
                    d dVar = cVar.f3881e;
                    int iX0 = i11 == 1 ? X0() : W0();
                    n1(iX0, zVar);
                    m1(i11);
                    n nVar = this.f3853v;
                    nVar.f4045c = nVar.f4046d + iX0;
                    nVar.f4044b = (int) (this.f3850r.l() * 0.33333334f);
                    nVar.f4050h = true;
                    nVar.f4043a = false;
                    R0(vVar, nVar, zVar);
                    this.D = this.f3855x;
                    View viewG = dVar.g(iX0, i11);
                    if (viewG != null && viewG != viewE) {
                        return viewG;
                    }
                    if (f1(i11)) {
                        for (int i12 = this.f3848p - 1; i12 >= 0; i12--) {
                            View viewG2 = this.f3849q[i12].g(iX0, i11);
                            if (viewG2 != null && viewG2 != viewE) {
                                return viewG2;
                            }
                        }
                    } else {
                        for (int i13 = 0; i13 < this.f3848p; i13++) {
                            View viewG3 = this.f3849q[i13].g(iX0, i11);
                            if (viewG3 != null && viewG3 != viewE) {
                                return viewG3;
                            }
                        }
                    }
                    boolean z10 = (this.f3854w ^ true) == (i11 == -1);
                    View viewR = r(z10 ? dVar.c() : dVar.d());
                    if (viewR != null && viewR != viewE) {
                        return viewR;
                    }
                    if (f1(i11)) {
                        for (int i14 = this.f3848p - 1; i14 >= 0; i14--) {
                            if (i14 != dVar.f3886e) {
                                View viewR2 = r(z10 ? this.f3849q[i14].c() : this.f3849q[i14].d());
                                if (viewR2 != null && viewR2 != viewE) {
                                    return viewR2;
                                }
                            }
                        }
                    } else {
                        for (int i15 = 0; i15 < this.f3848p; i15++) {
                            View viewR3 = r(z10 ? this.f3849q[i15].c() : this.f3849q[i15].d());
                            if (viewR3 != null && viewR3 != viewE) {
                                return viewR3;
                            }
                        }
                    }
                }
            }
        }
        return null;
    }

    public final boolean c1() {
        return this.f3779b.getLayoutDirection() == 1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void d0(AccessibilityEvent accessibilityEvent) {
        super.d0(accessibilityEvent);
        if (w() > 0) {
            View viewT0 = T0(false);
            View viewS0 = S0(false);
            if (viewT0 == null || viewS0 == null) {
                return;
            }
            int iL = RecyclerView.o.L(viewT0);
            int iL2 = RecyclerView.o.L(viewS0);
            if (iL < iL2) {
                accessibilityEvent.setFromIndex(iL);
                accessibilityEvent.setToIndex(iL2);
            } else {
                accessibilityEvent.setFromIndex(iL2);
                accessibilityEvent.setToIndex(iL);
            }
        }
    }

    public final void d1(View view, int i10, int i11) {
        Rect rect = this.G;
        d(rect, view);
        c cVar = (c) view.getLayoutParams();
        int iP1 = p1(i10, ((ViewGroup.MarginLayoutParams) cVar).leftMargin + rect.left, ((ViewGroup.MarginLayoutParams) cVar).rightMargin + rect.right);
        int iP2 = p1(i11, ((ViewGroup.MarginLayoutParams) cVar).topMargin + rect.top, ((ViewGroup.MarginLayoutParams) cVar).bottomMargin + rect.bottom);
        if (J0(view, iP1, iP2, cVar)) {
            view.measure(iP1, iP2);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean e() {
        return this.f3852t == 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void e0(RecyclerView.v vVar, RecyclerView.z zVar, u0.b bVar) {
        super.e0(vVar, zVar, bVar);
        bVar.j("androidx.recyclerview.widget.StaggeredGridLayoutManager");
    }

    /* JADX WARN: Code duplicated, block: B:108:0x01a8  */
    /* JADX WARN: Code duplicated, block: B:109:0x01aa  */
    /* JADX WARN: Code duplicated, block: B:123:0x01e1  */
    /* JADX WARN: Code duplicated, block: B:125:0x01ec  */
    /* JADX WARN: Code duplicated, block: B:131:0x01fe  */
    /* JADX WARN: Code duplicated, block: B:133:0x0209  */
    /* JADX WARN: Code duplicated, block: B:254:0x041c  */
    /* JADX WARN: Code duplicated, block: B:265:0x01fc A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:269:0x01fc A[SYNTHETIC] */
    public final void e1(RecyclerView.v vVar, RecyclerView.z zVar, boolean z10) {
        boolean z11;
        SavedState savedState;
        int iW;
        int i10;
        int iL;
        int iL2;
        int iW2;
        int i11;
        boolean z12;
        SavedState savedState2 = this.F;
        b bVar = this.H;
        if (!(savedState2 == null && this.f3857z == -1) && zVar.b() == 0) {
            v0(vVar);
            bVar.a();
            return;
        }
        boolean z13 = bVar.f3878e;
        StaggeredGridLayoutManager staggeredGridLayoutManager = StaggeredGridLayoutManager.this;
        boolean z14 = (z13 && this.f3857z == -1 && this.F == null) ? false : true;
        LazySpanLookup lazySpanLookup = this.B;
        if (z14) {
            bVar.a();
            SavedState savedState3 = this.F;
            if (savedState3 != null) {
                int i12 = savedState3.f3866c;
                if (i12 > 0) {
                    if (i12 == this.f3848p) {
                        for (int i13 = 0; i13 < this.f3848p; i13++) {
                            this.f3849q[i13].b();
                            SavedState savedState4 = this.F;
                            int iG = savedState4.f3867d[i13];
                            if (iG != Integer.MIN_VALUE) {
                                iG += savedState4.f3872i ? this.f3850r.g() : this.f3850r.k();
                            }
                            d dVar = this.f3849q[i13];
                            dVar.f3883b = iG;
                            dVar.f3884c = iG;
                        }
                    } else {
                        savedState3.f3867d = null;
                        savedState3.f3866c = 0;
                        savedState3.f3868e = 0;
                        savedState3.f3869f = null;
                        savedState3.f3870g = null;
                        savedState3.f3864a = savedState3.f3865b;
                    }
                }
                SavedState savedState5 = this.F;
                this.E = savedState5.j;
                boolean z15 = savedState5.f3871h;
                c(null);
                SavedState savedState6 = this.F;
                if (savedState6 != null && savedState6.f3871h != z15) {
                    savedState6.f3871h = z15;
                }
                this.f3854w = z15;
                A0();
                k1();
                SavedState savedState7 = this.F;
                int i14 = savedState7.f3864a;
                if (i14 != -1) {
                    this.f3857z = i14;
                    bVar.f3876c = savedState7.f3872i;
                } else {
                    bVar.f3876c = this.f3855x;
                }
                if (savedState7.f3868e > 1) {
                    lazySpanLookup.f3858a = savedState7.f3869f;
                    lazySpanLookup.f3859b = savedState7.f3870g;
                }
            } else {
                k1();
                bVar.f3876c = this.f3855x;
            }
            if (zVar.f3839g || (i11 = this.f3857z) == -1) {
                if (this.D) {
                    int iB = zVar.b();
                    iW2 = w() - 1;
                    while (true) {
                        if (iW2 < 0) {
                            iL2 = 0;
                            break;
                        }
                        iL2 = RecyclerView.o.L(v(iW2));
                        if (iL2 < 0 && iL2 < iB) {
                            break;
                        } else {
                            iW2--;
                        }
                    }
                } else {
                    int iB2 = zVar.b();
                    iW = w();
                    i10 = 0;
                    while (true) {
                        if (i10 >= iW) {
                            iL2 = 0;
                            break;
                        }
                        iL = RecyclerView.o.L(v(i10));
                        if (iL < 0 && iL < iB2) {
                            iL2 = iL;
                            break;
                        }
                        i10++;
                    }
                }
                bVar.f3874a = iL2;
                bVar.f3875b = Integer.MIN_VALUE;
            } else if (i11 < 0 || i11 >= zVar.b()) {
                this.f3857z = -1;
                this.A = Integer.MIN_VALUE;
                if (this.D) {
                    int iB3 = zVar.b();
                    iW2 = w() - 1;
                    while (true) {
                        if (iW2 < 0) {
                            iL2 = 0;
                            break;
                        } else {
                            iL2 = RecyclerView.o.L(v(iW2));
                            if (iL2 < 0) {
                            }
                            iW2--;
                        }
                    }
                } else {
                    int iB4 = zVar.b();
                    iW = w();
                    i10 = 0;
                    while (true) {
                        if (i10 >= iW) {
                            iL2 = 0;
                            break;
                        } else {
                            iL = RecyclerView.o.L(v(i10));
                            if (iL < 0) {
                            }
                            i10++;
                        }
                    }
                }
                bVar.f3874a = iL2;
                bVar.f3875b = Integer.MIN_VALUE;
            } else {
                SavedState savedState8 = this.F;
                if (savedState8 == null || savedState8.f3864a == -1 || savedState8.f3866c < 1) {
                    View viewR = r(this.f3857z);
                    if (viewR != null) {
                        bVar.f3874a = this.f3855x ? X0() : W0();
                        if (this.A != Integer.MIN_VALUE) {
                            if (bVar.f3876c) {
                                bVar.f3875b = (this.f3850r.g() - this.A) - this.f3850r.b(viewR);
                            } else {
                                bVar.f3875b = (this.f3850r.k() + this.A) - this.f3850r.e(viewR);
                            }
                        } else if (this.f3850r.c(viewR) > this.f3850r.l()) {
                            bVar.f3875b = bVar.f3876c ? this.f3850r.g() : this.f3850r.k();
                        } else {
                            int iE = this.f3850r.e(viewR) - this.f3850r.k();
                            if (iE < 0) {
                                bVar.f3875b = -iE;
                            } else {
                                int iG2 = this.f3850r.g() - this.f3850r.b(viewR);
                                if (iG2 < 0) {
                                    bVar.f3875b = iG2;
                                } else {
                                    bVar.f3875b = Integer.MIN_VALUE;
                                }
                            }
                        }
                    } else {
                        int i15 = this.f3857z;
                        bVar.f3874a = i15;
                        int i16 = this.A;
                        if (i16 == Integer.MIN_VALUE) {
                            if (w() != 0) {
                                if ((i15 < W0()) != this.f3855x) {
                                    z12 = false;
                                } else {
                                    z12 = true;
                                }
                            } else if (this.f3855x) {
                                z12 = true;
                            } else {
                                z12 = false;
                            }
                            bVar.f3876c = z12;
                            bVar.f3875b = z12 ? staggeredGridLayoutManager.f3850r.g() : staggeredGridLayoutManager.f3850r.k();
                        } else if (bVar.f3876c) {
                            bVar.f3875b = staggeredGridLayoutManager.f3850r.g() - i16;
                        } else {
                            bVar.f3875b = staggeredGridLayoutManager.f3850r.k() + i16;
                        }
                        bVar.f3877d = true;
                    }
                } else {
                    bVar.f3875b = Integer.MIN_VALUE;
                    bVar.f3874a = this.f3857z;
                }
            }
            bVar.f3878e = true;
        }
        if (this.F == null && this.f3857z == -1 && (bVar.f3876c != this.D || c1() != this.E)) {
            lazySpanLookup.a();
            bVar.f3877d = true;
        }
        if (w() > 0 && ((savedState = this.F) == null || savedState.f3866c < 1)) {
            if (bVar.f3877d) {
                for (int i17 = 0; i17 < this.f3848p; i17++) {
                    this.f3849q[i17].b();
                    int i18 = bVar.f3875b;
                    if (i18 != Integer.MIN_VALUE) {
                        d dVar2 = this.f3849q[i17];
                        dVar2.f3883b = i18;
                        dVar2.f3884c = i18;
                    }
                }
            } else if (z14 || bVar.f3879f == null) {
                for (int i19 = 0; i19 < this.f3848p; i19++) {
                    d dVar3 = this.f3849q[i19];
                    boolean z16 = this.f3855x;
                    int i20 = bVar.f3875b;
                    StaggeredGridLayoutManager staggeredGridLayoutManager2 = StaggeredGridLayoutManager.this;
                    int iF = z16 ? dVar3.f(Integer.MIN_VALUE) : dVar3.h(Integer.MIN_VALUE);
                    dVar3.b();
                    if (iF != Integer.MIN_VALUE && ((!z16 || iF >= staggeredGridLayoutManager2.f3850r.g()) && (z16 || iF <= staggeredGridLayoutManager2.f3850r.k()))) {
                        if (i20 != Integer.MIN_VALUE) {
                            iF += i20;
                        }
                        dVar3.f3884c = iF;
                        dVar3.f3883b = iF;
                    }
                }
                d[] dVarArr = this.f3849q;
                int length = dVarArr.length;
                int[] iArr = bVar.f3879f;
                if (iArr == null || iArr.length < length) {
                    bVar.f3879f = new int[staggeredGridLayoutManager.f3849q.length];
                }
                for (int i21 = 0; i21 < length; i21++) {
                    bVar.f3879f[i21] = dVarArr[i21].h(Integer.MIN_VALUE);
                }
            } else {
                for (int i22 = 0; i22 < this.f3848p; i22++) {
                    d dVar4 = this.f3849q[i22];
                    dVar4.b();
                    int i23 = bVar.f3879f[i22];
                    dVar4.f3883b = i23;
                    dVar4.f3884c = i23;
                }
            }
        }
        q(vVar);
        n nVar = this.f3853v;
        nVar.f4043a = false;
        int iL3 = this.f3851s.l();
        this.u = iL3 / this.f3848p;
        View.MeasureSpec.makeMeasureSpec(iL3, this.f3851s.i());
        n1(bVar.f3874a, zVar);
        if (bVar.f3876c) {
            m1(-1);
            R0(vVar, nVar, zVar);
            m1(1);
            nVar.f4045c = bVar.f3874a + nVar.f4046d;
            R0(vVar, nVar, zVar);
        } else {
            m1(1);
            R0(vVar, nVar, zVar);
            m1(-1);
            nVar.f4045c = bVar.f3874a + nVar.f4046d;
            R0(vVar, nVar, zVar);
        }
        if (this.f3851s.i() != 1073741824) {
            int iW3 = w();
            float fMax = 0.0f;
            for (int i24 = 0; i24 < iW3; i24++) {
                View viewV = v(i24);
                float fC = this.f3851s.c(viewV);
                if (fC >= fMax) {
                    ((c) viewV.getLayoutParams()).getClass();
                    fMax = Math.max(fMax, fC);
                }
            }
            int i25 = this.u;
            int iRound = Math.round(fMax * this.f3848p);
            if (this.f3851s.i() == Integer.MIN_VALUE) {
                iRound = Math.min(iRound, this.f3851s.l());
            }
            this.u = iRound / this.f3848p;
            View.MeasureSpec.makeMeasureSpec(iRound, this.f3851s.i());
            if (this.u != i25) {
                for (int i26 = 0; i26 < iW3; i26++) {
                    View viewV2 = v(i26);
                    c cVar = (c) viewV2.getLayoutParams();
                    cVar.getClass();
                    if (c1() && this.f3852t == 1) {
                        int i27 = -((this.f3848p - 1) - cVar.f3881e.f3886e);
                        viewV2.offsetLeftAndRight((this.u * i27) - (i27 * i25));
                    } else {
                        int i28 = cVar.f3881e.f3886e;
                        int i29 = this.u * i28;
                        int i30 = i28 * i25;
                        if (this.f3852t == 1) {
                            viewV2.offsetLeftAndRight(i29 - i30);
                        } else {
                            viewV2.offsetTopAndBottom(i29 - i30);
                        }
                    }
                }
            }
        }
        if (w() > 0) {
            if (this.f3855x) {
                U0(vVar, zVar, true);
                V0(vVar, zVar, false);
            } else {
                V0(vVar, zVar, true);
                U0(vVar, zVar, false);
            }
        }
        if (z10 && !zVar.f3839g && this.C != 0 && w() > 0 && b1() != null) {
            RecyclerView recyclerView = this.f3779b;
            if (recyclerView != null) {
                recyclerView.removeCallbacks(this.K);
            }
            z11 = P0();
        }
        if (zVar.f3839g) {
            bVar.a();
        }
        this.D = bVar.f3876c;
        this.E = c1();
        if (z11) {
            bVar.a();
            e1(vVar, zVar, false);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean f() {
        return this.f3852t == 1;
    }

    public final boolean f1(int i10) {
        if (this.f3852t == 0) {
            return (i10 == -1) != this.f3855x;
        }
        return ((i10 == -1) == this.f3855x) == c1();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean g(RecyclerView.p pVar) {
        return pVar instanceof c;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void g0(RecyclerView.v vVar, RecyclerView.z zVar, View view, u0.b bVar) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (!(layoutParams instanceof c)) {
            f0(view, bVar);
            return;
        }
        c cVar = (c) layoutParams;
        if (this.f3852t == 0) {
            d dVar = cVar.f3881e;
            bVar.l(u0.b.g.a(dVar == null ? -1 : dVar.f3886e, 1, -1, -1, false));
        } else {
            d dVar2 = cVar.f3881e;
            bVar.l(u0.b.g.a(-1, -1, dVar2 == null ? -1 : dVar2.f3886e, 1, false));
        }
    }

    public final void g1(int i10, RecyclerView.z zVar) {
        int iW0;
        int i11;
        if (i10 > 0) {
            iW0 = X0();
            i11 = 1;
        } else {
            iW0 = W0();
            i11 = -1;
        }
        n nVar = this.f3853v;
        nVar.f4043a = true;
        n1(iW0, zVar);
        m1(i11);
        nVar.f4045c = iW0 + nVar.f4046d;
        nVar.f4044b = Math.abs(i10);
    }

    public final void h1(RecyclerView.v vVar, n nVar) {
        int iMin;
        if (!nVar.f4043a || nVar.f4051i) {
            return;
        }
        if (nVar.f4044b == 0) {
            if (nVar.f4047e == -1) {
                i1(vVar, nVar.f4049g);
                return;
            } else {
                j1(vVar, nVar.f4048f);
                return;
            }
        }
        int i10 = 1;
        if (nVar.f4047e == -1) {
            int i11 = nVar.f4048f;
            int iH = this.f3849q[0].h(i11);
            while (i10 < this.f3848p) {
                int iH2 = this.f3849q[i10].h(i11);
                if (iH2 > iH) {
                    iH = iH2;
                }
                i10++;
            }
            int i12 = i11 - iH;
            i1(vVar, i12 < 0 ? nVar.f4049g : nVar.f4049g - Math.min(i12, nVar.f4044b));
            return;
        }
        int i13 = nVar.f4049g;
        int iF = this.f3849q[0].f(i13);
        while (i10 < this.f3848p) {
            int iF2 = this.f3849q[i10].f(i13);
            if (iF2 < iF) {
                iF = iF2;
            }
            i10++;
        }
        int i14 = iF - nVar.f4049g;
        if (i14 < 0) {
            iMin = nVar.f4048f;
        } else {
            iMin = Math.min(i14, nVar.f4044b) + nVar.f4048f;
        }
        j1(vVar, iMin);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void i(int i10, int i11, RecyclerView.z zVar, m.b bVar) {
        n nVar;
        int iF;
        int iH;
        if (this.f3852t != 0) {
            i10 = i11;
        }
        if (w() == 0 || i10 == 0) {
            return;
        }
        g1(i10, zVar);
        int[] iArr = this.J;
        if (iArr == null || iArr.length < this.f3848p) {
            this.J = new int[this.f3848p];
        }
        int i12 = 0;
        int i13 = 0;
        while (true) {
            int i14 = this.f3848p;
            nVar = this.f3853v;
            if (i12 >= i14) {
                break;
            }
            if (nVar.f4046d == -1) {
                iF = nVar.f4048f;
                iH = this.f3849q[i12].h(iF);
            } else {
                iF = this.f3849q[i12].f(nVar.f4049g);
                iH = nVar.f4049g;
            }
            int i15 = iF - iH;
            if (i15 >= 0) {
                this.J[i13] = i15;
                i13++;
            }
            i12++;
        }
        Arrays.sort(this.J, 0, i13);
        for (int i16 = 0; i16 < i13; i16++) {
            int i17 = nVar.f4045c;
            if (i17 < 0 || i17 >= zVar.b()) {
                return;
            }
            bVar.a(nVar.f4045c, this.J[i16]);
            nVar.f4045c += nVar.f4046d;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void i0(int i10, int i11) {
        a1(i10, i11, 1);
    }

    public final void i1(RecyclerView.v vVar, int i10) {
        for (int iW = w() - 1; iW >= 0; iW--) {
            View viewV = v(iW);
            if (this.f3850r.e(viewV) < i10 || this.f3850r.n(viewV) < i10) {
                return;
            }
            c cVar = (c) viewV.getLayoutParams();
            cVar.getClass();
            if (cVar.f3881e.f3882a.size() == 1) {
                return;
            }
            d dVar = cVar.f3881e;
            ArrayList<View> arrayList = dVar.f3882a;
            int size = arrayList.size();
            View viewRemove = arrayList.remove(size - 1);
            c cVar2 = (c) viewRemove.getLayoutParams();
            cVar2.f3881e = null;
            if (cVar2.f3798a.isRemoved() || cVar2.f3798a.isUpdated()) {
                dVar.f3885d -= StaggeredGridLayoutManager.this.f3850r.c(viewRemove);
            }
            if (size == 1) {
                dVar.f3883b = Integer.MIN_VALUE;
            }
            dVar.f3884c = Integer.MIN_VALUE;
            x0(viewV, vVar);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void j0() {
        this.B.a();
        A0();
    }

    public final void j1(RecyclerView.v vVar, int i10) {
        while (w() > 0) {
            View viewV = v(0);
            if (this.f3850r.b(viewV) > i10 || this.f3850r.m(viewV) > i10) {
                return;
            }
            c cVar = (c) viewV.getLayoutParams();
            cVar.getClass();
            if (cVar.f3881e.f3882a.size() == 1) {
                return;
            }
            d dVar = cVar.f3881e;
            ArrayList<View> arrayList = dVar.f3882a;
            View viewRemove = arrayList.remove(0);
            c cVar2 = (c) viewRemove.getLayoutParams();
            cVar2.f3881e = null;
            if (arrayList.size() == 0) {
                dVar.f3884c = Integer.MIN_VALUE;
            }
            if (cVar2.f3798a.isRemoved() || cVar2.f3798a.isUpdated()) {
                dVar.f3885d -= StaggeredGridLayoutManager.this.f3850r.c(viewRemove);
            }
            dVar.f3883b = Integer.MIN_VALUE;
            x0(viewV, vVar);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int k(RecyclerView.z zVar) {
        if (w() == 0) {
            return 0;
        }
        boolean z10 = !this.I;
        return y.a(zVar, this.f3850r, T0(z10), S0(z10), this, this.I);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void k0(int i10, int i11) {
        a1(i10, i11, 8);
    }

    public final void k1() {
        if (this.f3852t == 1 || !c1()) {
            this.f3855x = this.f3854w;
        } else {
            this.f3855x = !this.f3854w;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int l(RecyclerView.z zVar) {
        return Q0(zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void l0(int i10, int i11) {
        a1(i10, i11, 2);
    }

    public final int l1(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        if (w() == 0 || i10 == 0) {
            return 0;
        }
        g1(i10, zVar);
        n nVar = this.f3853v;
        int iR0 = R0(vVar, nVar, zVar);
        if (nVar.f4044b >= iR0) {
            i10 = i10 < 0 ? -iR0 : iR0;
        }
        this.f3850r.o(-i10);
        this.D = this.f3855x;
        nVar.f4044b = 0;
        h1(vVar, nVar);
        return i10;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int m(RecyclerView.z zVar) {
        if (w() == 0) {
            return 0;
        }
        boolean z10 = !this.I;
        return y.c(zVar, this.f3850r, T0(z10), S0(z10), this, this.I);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void m0(int i10, int i11) {
        a1(i10, i11, 4);
    }

    public final void m1(int i10) {
        n nVar = this.f3853v;
        nVar.f4047e = i10;
        nVar.f4046d = this.f3855x != (i10 == -1) ? -1 : 1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int n(RecyclerView.z zVar) {
        if (w() == 0) {
            return 0;
        }
        boolean z10 = !this.I;
        return y.a(zVar, this.f3850r, T0(z10), S0(z10), this, this.I);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void n0(RecyclerView.v vVar, RecyclerView.z zVar) {
        e1(vVar, zVar, true);
    }

    /* JADX WARN: Code duplicated, block: B:20:0x004a  */
    public final void n1(int i10, RecyclerView.z zVar) {
        int iL;
        int iL2;
        RecyclerView recyclerView;
        int i11;
        n nVar = this.f3853v;
        boolean z10 = false;
        nVar.f4044b = 0;
        nVar.f4045c = i10;
        if (T() && (i11 = zVar.f3833a) != -1) {
            if (this.f3855x == (i11 < i10)) {
                iL = this.f3850r.l();
            } else {
                iL2 = this.f3850r.l();
                iL = 0;
            }
            recyclerView = this.f3779b;
            if (recyclerView == null && recyclerView.f3720h) {
                nVar.f4048f = this.f3850r.k() - iL2;
                nVar.f4049g = this.f3850r.g() + iL;
            } else {
                nVar.f4049g = this.f3850r.f() + iL;
                nVar.f4048f = -iL2;
            }
            nVar.f4050h = false;
            nVar.f4043a = true;
            if (this.f3850r.i() == 0 && this.f3850r.f() == 0) {
                z10 = true;
            }
            nVar.f4051i = z10;
        }
        iL = 0;
        iL2 = 0;
        recyclerView = this.f3779b;
        if (recyclerView == null) {
            nVar.f4049g = this.f3850r.f() + iL;
            nVar.f4048f = -iL2;
        } else {
            nVar.f4049g = this.f3850r.f() + iL;
            nVar.f4048f = -iL2;
        }
        nVar.f4050h = false;
        nVar.f4043a = true;
        if (this.f3850r.i() == 0) {
            z10 = true;
        }
        nVar.f4051i = z10;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int o(RecyclerView.z zVar) {
        return Q0(zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void o0(RecyclerView.z zVar) {
        this.f3857z = -1;
        this.A = Integer.MIN_VALUE;
        this.F = null;
        this.H.a();
    }

    public final void o1(d dVar, int i10, int i11) {
        int i12 = dVar.f3885d;
        int i13 = dVar.f3886e;
        if (i10 != -1) {
            int i14 = dVar.f3884c;
            if (i14 == Integer.MIN_VALUE) {
                dVar.a();
                i14 = dVar.f3884c;
            }
            if (i14 - i12 >= i11) {
                this.f3856y.set(i13, false);
                return;
            }
            return;
        }
        int i15 = dVar.f3883b;
        if (i15 == Integer.MIN_VALUE) {
            View view = dVar.f3882a.get(0);
            c cVar = (c) view.getLayoutParams();
            dVar.f3883b = StaggeredGridLayoutManager.this.f3850r.e(view);
            cVar.getClass();
            i15 = dVar.f3883b;
        }
        if (i15 + i12 <= i11) {
            this.f3856y.set(i13, false);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int p(RecyclerView.z zVar) {
        if (w() == 0) {
            return 0;
        }
        boolean z10 = !this.I;
        return y.c(zVar, this.f3850r, T0(z10), S0(z10), this, this.I);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void q0(Parcelable parcelable) {
        if (parcelable instanceof SavedState) {
            SavedState savedState = (SavedState) parcelable;
            this.F = savedState;
            if (this.f3857z != -1) {
                savedState.f3864a = -1;
                savedState.f3865b = -1;
                savedState.f3867d = null;
                savedState.f3866c = 0;
                savedState.f3868e = 0;
                savedState.f3869f = null;
                savedState.f3870g = null;
            }
            A0();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final Parcelable r0() {
        int iH;
        int iK;
        int[] iArr;
        SavedState savedState = this.F;
        if (savedState != null) {
            SavedState savedState2 = new SavedState();
            savedState2.f3866c = savedState.f3866c;
            savedState2.f3864a = savedState.f3864a;
            savedState2.f3865b = savedState.f3865b;
            savedState2.f3867d = savedState.f3867d;
            savedState2.f3868e = savedState.f3868e;
            savedState2.f3869f = savedState.f3869f;
            savedState2.f3871h = savedState.f3871h;
            savedState2.f3872i = savedState.f3872i;
            savedState2.j = savedState.j;
            savedState2.f3870g = savedState.f3870g;
            return savedState2;
        }
        SavedState savedState3 = new SavedState();
        savedState3.f3871h = this.f3854w;
        savedState3.f3872i = this.D;
        savedState3.j = this.E;
        LazySpanLookup lazySpanLookup = this.B;
        if (lazySpanLookup == null || (iArr = lazySpanLookup.f3858a) == null) {
            savedState3.f3868e = 0;
        } else {
            savedState3.f3869f = iArr;
            savedState3.f3868e = iArr.length;
            savedState3.f3870g = lazySpanLookup.f3859b;
        }
        if (w() <= 0) {
            savedState3.f3864a = -1;
            savedState3.f3865b = -1;
            savedState3.f3866c = 0;
            return savedState3;
        }
        savedState3.f3864a = this.D ? X0() : W0();
        View viewS0 = this.f3855x ? S0(true) : T0(true);
        savedState3.f3865b = viewS0 != null ? RecyclerView.o.L(viewS0) : -1;
        int i10 = this.f3848p;
        savedState3.f3866c = i10;
        savedState3.f3867d = new int[i10];
        for (int i11 = 0; i11 < this.f3848p; i11++) {
            if (this.D) {
                iH = this.f3849q[i11].f(Integer.MIN_VALUE);
                if (iH != Integer.MIN_VALUE) {
                    iK = this.f3850r.g();
                    iH -= iK;
                }
            } else {
                iH = this.f3849q[i11].h(Integer.MIN_VALUE);
                if (iH != Integer.MIN_VALUE) {
                    iK = this.f3850r.k();
                    iH -= iK;
                }
            }
            savedState3.f3867d[i11] = iH;
        }
        return savedState3;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final RecyclerView.p s() {
        return this.f3852t == 0 ? new c(-2, -1) : new c(-1, -2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void s0(int i10) {
        if (i10 == 0) {
            P0();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final RecyclerView.p t(Context context, AttributeSet attributeSet) {
        return new c(context, attributeSet);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final RecyclerView.p u(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof ViewGroup.MarginLayoutParams ? new c((ViewGroup.MarginLayoutParams) layoutParams) : new c(layoutParams);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int y(RecyclerView.v vVar, RecyclerView.z zVar) {
        if (this.f3852t == 1) {
            return Math.min(this.f3848p, zVar.b());
        }
        return -1;
    }
}
