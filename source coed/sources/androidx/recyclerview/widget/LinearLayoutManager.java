package androidx.recyclerview.widget;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.PointF;
import android.os.Build;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import com.huawei.hms.framework.common.NetworkUtil;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class LinearLayoutManager extends RecyclerView.o implements RecyclerView.y.b {
    public final a A;
    public final b B;
    public final int C;
    public final int[] D;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f3673p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public c f3674q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public t f3675r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f3676s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final boolean f3677t;
    public boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f3678v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final boolean f3679w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f3680x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f3681y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public SavedState f3682z;

    public static class SavedState implements Parcelable {
        public static final Parcelable.Creator<SavedState> CREATOR = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f3683a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f3684b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f3685c;

        public class a implements Parcelable.Creator<SavedState> {
            @Override // android.os.Parcelable.Creator
            public final SavedState createFromParcel(Parcel parcel) {
                SavedState savedState = new SavedState();
                savedState.f3683a = parcel.readInt();
                savedState.f3684b = parcel.readInt();
                savedState.f3685c = parcel.readInt() == 1;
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
            parcel.writeInt(this.f3683a);
            parcel.writeInt(this.f3684b);
            parcel.writeInt(this.f3685c ? 1 : 0);
        }
    }

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public t f3686a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f3687b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f3688c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f3689d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f3690e;

        public a() {
            d();
        }

        public final void a() {
            this.f3688c = this.f3689d ? this.f3686a.g() : this.f3686a.k();
        }

        public final void b(int i10, View view) {
            if (this.f3689d) {
                int iB = this.f3686a.b(view);
                t tVar = this.f3686a;
                this.f3688c = (Integer.MIN_VALUE == tVar.f4063b ? 0 : tVar.l() - tVar.f4063b) + iB;
            } else {
                this.f3688c = this.f3686a.e(view);
            }
            this.f3687b = i10;
        }

        public final void c(int i10, View view) {
            t tVar = this.f3686a;
            int iL = Integer.MIN_VALUE == tVar.f4063b ? 0 : tVar.l() - tVar.f4063b;
            if (iL >= 0) {
                b(i10, view);
                return;
            }
            this.f3687b = i10;
            if (!this.f3689d) {
                int iE = this.f3686a.e(view);
                int iK = iE - this.f3686a.k();
                this.f3688c = iE;
                if (iK > 0) {
                    int iG = (this.f3686a.g() - Math.min(0, (this.f3686a.g() - iL) - this.f3686a.b(view))) - (this.f3686a.c(view) + iE);
                    if (iG < 0) {
                        this.f3688c -= Math.min(iK, -iG);
                        return;
                    }
                    return;
                }
                return;
            }
            int iG2 = (this.f3686a.g() - iL) - this.f3686a.b(view);
            this.f3688c = this.f3686a.g() - iG2;
            if (iG2 > 0) {
                int iC = this.f3688c - this.f3686a.c(view);
                int iK2 = this.f3686a.k();
                int iMin = iC - (Math.min(this.f3686a.e(view) - iK2, 0) + iK2);
                if (iMin < 0) {
                    this.f3688c = Math.min(iG2, -iMin) + this.f3688c;
                }
            }
        }

        public final void d() {
            this.f3687b = -1;
            this.f3688c = Integer.MIN_VALUE;
            this.f3689d = false;
            this.f3690e = false;
        }

        public final String toString() {
            return "AnchorInfo{mPosition=" + this.f3687b + ", mCoordinate=" + this.f3688c + ", mLayoutFromEnd=" + this.f3689d + ", mValid=" + this.f3690e + '}';
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f3691a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f3692b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f3693c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f3694d;
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f3695a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f3696b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f3697c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f3698d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f3699e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f3700f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f3701g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f3702h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f3703i;
        public int j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public List<RecyclerView.d0> f3704k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public boolean f3705l;

        public final void a(View view) {
            int layoutPosition;
            int size = this.f3704k.size();
            View view2 = null;
            int i10 = NetworkUtil.UNAVAILABLE;
            for (int i11 = 0; i11 < size; i11++) {
                View view3 = this.f3704k.get(i11).itemView;
                RecyclerView.p pVar = (RecyclerView.p) view3.getLayoutParams();
                if (view3 != view && !pVar.f3798a.isRemoved() && (layoutPosition = (pVar.f3798a.getLayoutPosition() - this.f3698d) * this.f3699e) >= 0 && layoutPosition < i10) {
                    view2 = view3;
                    if (layoutPosition == 0) {
                        break;
                    } else {
                        i10 = layoutPosition;
                    }
                }
            }
            if (view2 == null) {
                this.f3698d = -1;
            } else {
                this.f3698d = ((RecyclerView.p) view2.getLayoutParams()).f3798a.getLayoutPosition();
            }
        }

        public final View b(RecyclerView.v vVar) {
            List<RecyclerView.d0> list = this.f3704k;
            if (list == null) {
                View viewD = vVar.d(this.f3698d);
                this.f3698d += this.f3699e;
                return viewD;
            }
            int size = list.size();
            for (int i10 = 0; i10 < size; i10++) {
                View view = this.f3704k.get(i10).itemView;
                RecyclerView.p pVar = (RecyclerView.p) view.getLayoutParams();
                if (!pVar.f3798a.isRemoved() && this.f3698d == pVar.f3798a.getLayoutPosition()) {
                    a(view);
                    return view;
                }
            }
            return null;
        }
    }

    public LinearLayoutManager() {
        this(1);
    }

    public LinearLayoutManager(int i10) {
        this.f3673p = 1;
        this.f3677t = false;
        this.u = false;
        this.f3678v = false;
        this.f3679w = true;
        this.f3680x = -1;
        this.f3681y = Integer.MIN_VALUE;
        this.f3682z = null;
        this.A = new a();
        this.B = new b();
        this.C = 2;
        this.D = new int[2];
        o1(i10);
        c(null);
        if (this.f3677t) {
            this.f3677t = false;
            A0();
        }
    }

    @SuppressLint({"UnknownNullness"})
    public LinearLayoutManager(Context context, AttributeSet attributeSet, int i10, int i11) {
        this.f3673p = 1;
        this.f3677t = false;
        this.u = false;
        this.f3678v = false;
        this.f3679w = true;
        this.f3680x = -1;
        this.f3681y = Integer.MIN_VALUE;
        this.f3682z = null;
        this.A = new a();
        this.B = new b();
        this.C = 2;
        this.D = new int[2];
        RecyclerView.o.c cVarM = RecyclerView.o.M(context, attributeSet, i10, i11);
        o1(cVarM.f3794a);
        boolean z10 = cVarM.f3796c;
        c(null);
        if (z10 != this.f3677t) {
            this.f3677t = z10;
            A0();
        }
        p1(cVarM.f3797d);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public int B0(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        if (this.f3673p == 1) {
            return 0;
        }
        return n1(i10, vVar, zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void C0(int i10) {
        this.f3680x = i10;
        this.f3681y = Integer.MIN_VALUE;
        SavedState savedState = this.f3682z;
        if (savedState != null) {
            savedState.f3683a = -1;
        }
        A0();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public int D0(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        if (this.f3673p == 0) {
            return 0;
        }
        return n1(i10, vVar, zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean K0() {
        if (this.f3789m != 1073741824 && this.f3788l != 1073741824) {
            int iW = w();
            for (int i10 = 0; i10 < iW; i10++) {
                ViewGroup.LayoutParams layoutParams = v(i10).getLayoutParams();
                if (layoutParams.width < 0 && layoutParams.height < 0) {
                    return true;
                }
            }
        }
        return false;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public void M0(RecyclerView recyclerView, int i10) {
        o oVar = new o(recyclerView.getContext());
        oVar.f3818a = i10;
        N0(oVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public boolean O0() {
        return this.f3682z == null && this.f3676s == this.f3678v;
    }

    public void P0(RecyclerView.z zVar, int[] iArr) {
        int i10;
        int iL = zVar.f3833a != -1 ? this.f3675r.l() : 0;
        if (this.f3674q.f3700f == -1) {
            i10 = 0;
        } else {
            i10 = iL;
            iL = 0;
        }
        iArr[0] = iL;
        iArr[1] = i10;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean Q() {
        return true;
    }

    public void Q0(RecyclerView.z zVar, c cVar, m.b bVar) {
        int i10 = cVar.f3698d;
        if (i10 < 0 || i10 >= zVar.b()) {
            return;
        }
        bVar.a(i10, Math.max(0, cVar.f3701g));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean R() {
        return this.f3677t;
    }

    public final int R0(RecyclerView.z zVar) {
        if (w() == 0) {
            return 0;
        }
        V0();
        t tVar = this.f3675r;
        boolean z10 = !this.f3679w;
        return y.a(zVar, tVar, Y0(z10), X0(z10), this, this.f3679w);
    }

    public final int S0(RecyclerView.z zVar) {
        if (w() == 0) {
            return 0;
        }
        V0();
        t tVar = this.f3675r;
        boolean z10 = !this.f3679w;
        return y.b(zVar, tVar, Y0(z10), X0(z10), this, this.f3679w, this.u);
    }

    public final int T0(RecyclerView.z zVar) {
        if (w() == 0) {
            return 0;
        }
        V0();
        t tVar = this.f3675r;
        boolean z10 = !this.f3679w;
        return y.c(zVar, tVar, Y0(z10), X0(z10), this, this.f3679w);
    }

    public final int U0(int i10) {
        if (i10 == 1) {
            return (this.f3673p != 1 && h1()) ? 1 : -1;
        }
        if (i10 == 2) {
            return (this.f3673p != 1 && h1()) ? -1 : 1;
        }
        if (i10 == 17) {
            return this.f3673p == 0 ? -1 : Integer.MIN_VALUE;
        }
        if (i10 == 33) {
            return this.f3673p == 1 ? -1 : Integer.MIN_VALUE;
        }
        if (i10 != 66) {
            return (i10 == 130 && this.f3673p == 1) ? 1 : Integer.MIN_VALUE;
        }
        return this.f3673p == 0 ? 1 : Integer.MIN_VALUE;
    }

    public final void V0() {
        if (this.f3674q == null) {
            c cVar = new c();
            cVar.f3695a = true;
            cVar.f3702h = 0;
            cVar.f3703i = 0;
            cVar.f3704k = null;
            this.f3674q = cVar;
        }
    }

    public final int W0(RecyclerView.v vVar, c cVar, RecyclerView.z zVar, boolean z10) {
        int i10;
        int i11 = cVar.f3697c;
        int i12 = cVar.f3701g;
        if (i12 != Integer.MIN_VALUE) {
            if (i11 < 0) {
                cVar.f3701g = i12 + i11;
            }
            k1(vVar, cVar);
        }
        int i13 = cVar.f3697c + cVar.f3702h;
        while (true) {
            if ((!cVar.f3705l && i13 <= 0) || (i10 = cVar.f3698d) < 0 || i10 >= zVar.b()) {
                break;
            }
            b bVar = this.B;
            bVar.f3691a = 0;
            bVar.f3692b = false;
            bVar.f3693c = false;
            bVar.f3694d = false;
            i1(vVar, zVar, cVar, bVar);
            if (!bVar.f3692b) {
                int i14 = cVar.f3696b;
                int i15 = bVar.f3691a;
                cVar.f3696b = (cVar.f3700f * i15) + i14;
                if (!bVar.f3693c || cVar.f3704k != null || !zVar.f3839g) {
                    cVar.f3697c -= i15;
                    i13 -= i15;
                }
                int i16 = cVar.f3701g;
                if (i16 != Integer.MIN_VALUE) {
                    int i17 = i16 + i15;
                    cVar.f3701g = i17;
                    int i18 = cVar.f3697c;
                    if (i18 < 0) {
                        cVar.f3701g = i17 + i18;
                    }
                    k1(vVar, cVar);
                }
                if (z10 && bVar.f3694d) {
                    break;
                }
            } else {
                break;
            }
        }
        return i11 - cVar.f3697c;
    }

    public final View X0(boolean z10) {
        return this.u ? b1(0, w(), z10) : b1(w() - 1, -1, z10);
    }

    public final View Y0(boolean z10) {
        return this.u ? b1(w() - 1, -1, z10) : b1(0, w(), z10);
    }

    public final int Z0() {
        View viewB1 = b1(w() - 1, -1, false);
        if (viewB1 == null) {
            return -1;
        }
        return RecyclerView.o.L(viewB1);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.y.b
    @SuppressLint({"UnknownNullness"})
    public final PointF a(int i10) {
        if (w() == 0) {
            return null;
        }
        int i11 = (i10 < RecyclerView.o.L(v(0))) != this.u ? -1 : 1;
        return this.f3673p == 0 ? new PointF(i11, 0.0f) : new PointF(0.0f, i11);
    }

    public final View a1(int i10, int i11) {
        int i12;
        int i13;
        V0();
        if (i11 <= i10 && i11 >= i10) {
            return v(i10);
        }
        if (this.f3675r.e(v(i10)) < this.f3675r.k()) {
            i12 = 16644;
            i13 = 16388;
        } else {
            i12 = 4161;
            i13 = 4097;
        }
        return this.f3673p == 0 ? this.f3780c.a(i10, i11, i12, i13) : this.f3781d.a(i10, i11, i12, i13);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public final void b0(RecyclerView recyclerView, RecyclerView.v vVar) {
    }

    public final View b1(int i10, int i11, boolean z10) {
        V0();
        int i12 = z10 ? 24579 : 320;
        return this.f3673p == 0 ? this.f3780c.a(i10, i11, i12, 320) : this.f3781d.a(i10, i11, i12, 320);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public final void c(String str) {
        if (this.f3682z == null) {
            super.c(str);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public View c0(View view, int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        int iU0;
        View viewA1;
        m1();
        if (w() != 0 && (iU0 = U0(i10)) != Integer.MIN_VALUE) {
            V0();
            q1(iU0, (int) (this.f3675r.l() * 0.33333334f), false, zVar);
            c cVar = this.f3674q;
            cVar.f3701g = Integer.MIN_VALUE;
            cVar.f3695a = false;
            W0(vVar, cVar, zVar, true);
            if (iU0 == -1) {
                viewA1 = this.u ? a1(w() - 1, -1) : a1(0, w());
            } else {
                viewA1 = this.u ? a1(0, w()) : a1(w() - 1, -1);
            }
            View viewG1 = iU0 == -1 ? g1() : f1();
            if (!viewG1.hasFocusable()) {
                return viewA1;
            }
            if (viewA1 != null) {
                return viewG1;
            }
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0075  */
    /* JADX WARN: Code duplicated, block: B:35:0x0079  */
    public View c1(RecyclerView.v vVar, RecyclerView.z zVar, boolean z10, boolean z11) {
        int i10;
        int iW;
        int i11;
        V0();
        int iW2 = w();
        if (z11) {
            iW = w() - 1;
            i10 = -1;
            i11 = -1;
        } else {
            i10 = iW2;
            iW = 0;
            i11 = 1;
        }
        int iB = zVar.b();
        int iK = this.f3675r.k();
        int iG = this.f3675r.g();
        View view = null;
        View view2 = null;
        View view3 = null;
        while (iW != i10) {
            View viewV = v(iW);
            int iL = RecyclerView.o.L(viewV);
            int iE = this.f3675r.e(viewV);
            int iB2 = this.f3675r.b(viewV);
            if (iL >= 0 && iL < iB) {
                if (!((RecyclerView.p) viewV.getLayoutParams()).f3798a.isRemoved()) {
                    boolean z12 = iB2 <= iK && iE < iK;
                    boolean z13 = iE >= iG && iB2 > iG;
                    if (!z12 && !z13) {
                        return viewV;
                    }
                    if (z10) {
                        if (z13) {
                            view2 = viewV;
                        } else if (view == null) {
                            view = viewV;
                        }
                    } else if (z12) {
                        view2 = viewV;
                    } else if (view == null) {
                        view = viewV;
                    }
                } else if (view3 == null) {
                    view3 = viewV;
                }
            }
            iW += i11;
        }
        if (view != null) {
            return view;
        }
        return view2 != null ? view2 : view3;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public final void d0(AccessibilityEvent accessibilityEvent) {
        super.d0(accessibilityEvent);
        if (w() > 0) {
            View viewB1 = b1(0, w(), false);
            accessibilityEvent.setFromIndex(viewB1 == null ? -1 : RecyclerView.o.L(viewB1));
            accessibilityEvent.setToIndex(Z0());
        }
    }

    public final int d1(int i10, RecyclerView.v vVar, RecyclerView.z zVar, boolean z10) {
        int iG;
        int iG2 = this.f3675r.g() - i10;
        if (iG2 <= 0) {
            return 0;
        }
        int i11 = -n1(-iG2, vVar, zVar);
        int i12 = i10 + i11;
        if (!z10 || (iG = this.f3675r.g() - i12) <= 0) {
            return i11;
        }
        this.f3675r.o(iG);
        return iG + i11;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public boolean e() {
        return this.f3673p == 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public void e0(RecyclerView.v vVar, RecyclerView.z zVar, u0.b bVar) {
        super.e0(vVar, zVar, bVar);
        RecyclerView.f fVar = this.f3779b.f3729m;
        if (fVar == null || fVar.getItemCount() <= 0 || Build.VERSION.SDK_INT < 23) {
            return;
        }
        bVar.b(u0.b.a.f34546k);
    }

    public final int e1(int i10, RecyclerView.v vVar, RecyclerView.z zVar, boolean z10) {
        int iK;
        int iK2 = i10 - this.f3675r.k();
        if (iK2 <= 0) {
            return 0;
        }
        int i11 = -n1(iK2, vVar, zVar);
        int i12 = i10 + i11;
        if (!z10 || (iK = i12 - this.f3675r.k()) <= 0) {
            return i11;
        }
        this.f3675r.o(-iK);
        return i11 - iK;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean f() {
        return this.f3673p == 1;
    }

    public final View f1() {
        return v(this.u ? 0 : w() - 1);
    }

    public final View g1() {
        return v(this.u ? w() - 1 : 0);
    }

    public final boolean h1() {
        return this.f3779b.getLayoutDirection() == 1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public final void i(int i10, int i11, RecyclerView.z zVar, m.b bVar) {
        if (this.f3673p != 0) {
            i10 = i11;
        }
        if (w() == 0 || i10 == 0) {
            return;
        }
        V0();
        q1(i10 > 0 ? 1 : -1, Math.abs(i10), true, zVar);
        Q0(zVar, this.f3674q, bVar);
    }

    public void i1(RecyclerView.v vVar, RecyclerView.z zVar, c cVar, b bVar) {
        int I;
        int i10;
        int i11;
        int iD;
        View viewB = cVar.b(vVar);
        if (viewB == null) {
            bVar.f3692b = true;
            return;
        }
        RecyclerView.p pVar = (RecyclerView.p) viewB.getLayoutParams();
        if (cVar.f3704k == null) {
            if (this.u == (cVar.f3700f == -1)) {
                b(viewB, -1, false);
            } else {
                b(viewB, 0, false);
            }
        } else {
            if (this.u == (cVar.f3700f == -1)) {
                b(viewB, -1, true);
            } else {
                b(viewB, 0, true);
            }
        }
        V(viewB);
        bVar.f3691a = this.f3675r.c(viewB);
        if (this.f3673p == 1) {
            if (h1()) {
                iD = this.f3790n - J();
                I = iD - this.f3675r.d(viewB);
            } else {
                I = I();
                iD = this.f3675r.d(viewB) + I;
            }
            if (cVar.f3700f == -1) {
                i10 = cVar.f3696b;
                i11 = i10 - bVar.f3691a;
            } else {
                i11 = cVar.f3696b;
                i10 = bVar.f3691a + i11;
            }
        } else {
            int iK = K();
            int iD2 = this.f3675r.d(viewB) + iK;
            if (cVar.f3700f == -1) {
                int i12 = cVar.f3696b;
                int i13 = i12 - bVar.f3691a;
                iD = i12;
                i10 = iD2;
                I = i13;
                i11 = iK;
            } else {
                int i14 = cVar.f3696b;
                int i15 = bVar.f3691a + i14;
                I = i14;
                i10 = iD2;
                i11 = iK;
                iD = i15;
            }
        }
        RecyclerView.o.U(viewB, I, i11, iD, i10);
        if (pVar.f3798a.isRemoved() || pVar.f3798a.isUpdated()) {
            bVar.f3693c = true;
        }
        bVar.f3694d = viewB.hasFocusable();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public final void j(int i10, m.b bVar) {
        boolean z10;
        int i11;
        SavedState savedState = this.f3682z;
        if (savedState == null || (i11 = savedState.f3683a) < 0) {
            m1();
            z10 = this.u;
            i11 = this.f3680x;
            if (i11 == -1) {
                i11 = z10 ? i10 - 1 : 0;
            }
        } else {
            z10 = savedState.f3685c;
        }
        int i12 = z10 ? -1 : 1;
        for (int i13 = 0; i13 < this.C && i11 >= 0 && i11 < i10; i13++) {
            bVar.a(i11, 0);
            i11 += i12;
        }
    }

    public void j1(RecyclerView.v vVar, RecyclerView.z zVar, a aVar, int i10) {
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public final int k(RecyclerView.z zVar) {
        return R0(zVar);
    }

    public final void k1(RecyclerView.v vVar, c cVar) {
        if (!cVar.f3695a || cVar.f3705l) {
            return;
        }
        int i10 = cVar.f3701g;
        int i11 = cVar.f3703i;
        if (cVar.f3700f == -1) {
            int iW = w();
            if (i10 < 0) {
                return;
            }
            int iF = (this.f3675r.f() - i10) + i11;
            if (this.u) {
                for (int i12 = 0; i12 < iW; i12++) {
                    View viewV = v(i12);
                    if (this.f3675r.e(viewV) < iF || this.f3675r.n(viewV) < iF) {
                        l1(vVar, 0, i12);
                        return;
                    }
                }
                return;
            }
            int i13 = iW - 1;
            for (int i14 = i13; i14 >= 0; i14--) {
                View viewV2 = v(i14);
                if (this.f3675r.e(viewV2) < iF || this.f3675r.n(viewV2) < iF) {
                    l1(vVar, i13, i14);
                    return;
                }
            }
            return;
        }
        if (i10 < 0) {
            return;
        }
        int i15 = i10 - i11;
        int iW2 = w();
        if (!this.u) {
            for (int i16 = 0; i16 < iW2; i16++) {
                View viewV3 = v(i16);
                if (this.f3675r.b(viewV3) > i15 || this.f3675r.m(viewV3) > i15) {
                    l1(vVar, 0, i16);
                    return;
                }
            }
            return;
        }
        int i17 = iW2 - 1;
        for (int i18 = i17; i18 >= 0; i18--) {
            View viewV4 = v(i18);
            if (this.f3675r.b(viewV4) > i15 || this.f3675r.m(viewV4) > i15) {
                l1(vVar, i17, i18);
                return;
            }
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public int l(RecyclerView.z zVar) {
        return S0(zVar);
    }

    public final void l1(RecyclerView.v vVar, int i10, int i11) {
        if (i10 == i11) {
            return;
        }
        if (i11 <= i10) {
            while (i10 > i11) {
                View viewV = v(i10);
                if (v(i10) != null) {
                    this.f3778a.j(i10);
                }
                vVar.i(viewV);
                i10--;
            }
            return;
        }
        for (int i12 = i11 - 1; i12 >= i10; i12--) {
            View viewV2 = v(i12);
            if (v(i12) != null) {
                this.f3778a.j(i12);
            }
            vVar.i(viewV2);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public int m(RecyclerView.z zVar) {
        return T0(zVar);
    }

    public final void m1() {
        if (this.f3673p == 1 || !h1()) {
            this.u = this.f3677t;
        } else {
            this.u = !this.f3677t;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public final int n(RecyclerView.z zVar) {
        return R0(zVar);
    }

    /* JADX WARN: Code duplicated, block: B:102:0x01a7  */
    /* JADX WARN: Code duplicated, block: B:104:0x01aa  */
    /* JADX WARN: Code duplicated, block: B:111:0x01d4  */
    /* JADX WARN: Code duplicated, block: B:114:0x01db  */
    /* JADX WARN: Code duplicated, block: B:118:0x01ee  */
    /* JADX WARN: Code duplicated, block: B:122:0x020e A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:124:0x0212  */
    /* JADX WARN: Code duplicated, block: B:126:0x0215 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:128:0x0219  */
    /* JADX WARN: Code duplicated, block: B:130:0x021c A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:131:0x021e  */
    /* JADX WARN: Code duplicated, block: B:133:0x0222  */
    /* JADX WARN: Code duplicated, block: B:135:0x0226  */
    /* JADX WARN: Code duplicated, block: B:137:0x022d  */
    /* JADX WARN: Code duplicated, block: B:138:0x0233  */
    /* JADX WARN: Code duplicated, block: B:95:0x0192  */
    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public void n0(RecyclerView.v vVar, RecyclerView.z zVar) {
        View focusedChild;
        int iB;
        RecyclerView recyclerView;
        View focusedChild2;
        boolean z10;
        boolean z11;
        View viewC1;
        int iE;
        int iB2;
        int iK;
        int iG;
        boolean z12;
        boolean z13;
        RecyclerView.p pVar;
        int i10;
        int iE2;
        int i11;
        int i12;
        List<RecyclerView.d0> list;
        int i13;
        int i14;
        int iD1;
        int i15;
        View viewR;
        int iE3;
        int iG2;
        int i16;
        int i17 = -1;
        if (!(this.f3682z == null && this.f3680x == -1) && zVar.b() == 0) {
            v0(vVar);
            return;
        }
        SavedState savedState = this.f3682z;
        if (savedState != null && (i16 = savedState.f3683a) >= 0) {
            this.f3680x = i16;
        }
        V0();
        this.f3674q.f3695a = false;
        m1();
        RecyclerView recyclerView2 = this.f3779b;
        if (recyclerView2 == null || (focusedChild = recyclerView2.getFocusedChild()) == null || this.f3778a.f3923c.contains(focusedChild)) {
            focusedChild = null;
        }
        a aVar = this.A;
        if (!aVar.f3690e || this.f3680x != -1 || this.f3682z != null) {
            aVar.d();
            aVar.f3689d = this.u ^ this.f3678v;
            if (zVar.f3839g || (i10 = this.f3680x) == -1) {
                if (w() != 0) {
                    recyclerView = this.f3779b;
                    if (recyclerView != null || (focusedChild2 = recyclerView.getFocusedChild()) == null || this.f3778a.f3923c.contains(focusedChild2)) {
                        focusedChild2 = null;
                    }
                    if (focusedChild2 != null) {
                        pVar = (RecyclerView.p) focusedChild2.getLayoutParams();
                        if (!pVar.f3798a.isRemoved() || pVar.f3798a.getLayoutPosition() < 0 || pVar.f3798a.getLayoutPosition() >= zVar.b()) {
                            z10 = this.f3676s;
                            z11 = this.f3678v;
                            if (z10 == z11 || (viewC1 = c1(vVar, zVar, aVar.f3689d, z11)) == null) {
                                aVar.a();
                                if (this.f3678v) {
                                    iB = zVar.b() - 1;
                                } else {
                                    iB = 0;
                                }
                                aVar.f3687b = iB;
                            } else {
                                aVar.b(RecyclerView.o.L(viewC1), viewC1);
                                if (!zVar.f3839g && O0()) {
                                    iE = this.f3675r.e(viewC1);
                                    iB2 = this.f3675r.b(viewC1);
                                    iK = this.f3675r.k();
                                    iG = this.f3675r.g();
                                    if (iB2 <= iK || iE >= iK) {
                                        z12 = false;
                                    } else {
                                        z12 = true;
                                    }
                                    if (iE >= iG || iB2 <= iG) {
                                        z13 = false;
                                    } else {
                                        z13 = true;
                                    }
                                    if (z12 || z13) {
                                        if (aVar.f3689d) {
                                            iK = iG;
                                        }
                                        aVar.f3688c = iK;
                                    }
                                }
                            }
                        } else {
                            aVar.c(RecyclerView.o.L(focusedChild2), focusedChild2);
                        }
                    } else {
                        z10 = this.f3676s;
                        z11 = this.f3678v;
                        if (z10 == z11) {
                            aVar.a();
                            if (this.f3678v) {
                                iB = zVar.b() - 1;
                            } else {
                                iB = 0;
                            }
                            aVar.f3687b = iB;
                        } else {
                            aVar.b(RecyclerView.o.L(viewC1), viewC1);
                            if (!zVar.f3839g) {
                                iE = this.f3675r.e(viewC1);
                                iB2 = this.f3675r.b(viewC1);
                                iK = this.f3675r.k();
                                iG = this.f3675r.g();
                                if (iB2 <= iK) {
                                    z12 = false;
                                } else {
                                    z12 = false;
                                }
                                if (iE >= iG) {
                                    z13 = false;
                                } else {
                                    z13 = false;
                                }
                                if (z12) {
                                    if (aVar.f3689d) {
                                        iK = iG;
                                    }
                                    aVar.f3688c = iK;
                                } else {
                                    if (aVar.f3689d) {
                                        iK = iG;
                                    }
                                    aVar.f3688c = iK;
                                }
                            }
                        }
                    }
                } else {
                    aVar.a();
                    if (this.f3678v) {
                        iB = zVar.b() - 1;
                    } else {
                        iB = 0;
                    }
                    aVar.f3687b = iB;
                }
            } else if (i10 < 0 || i10 >= zVar.b()) {
                this.f3680x = -1;
                this.f3681y = Integer.MIN_VALUE;
                if (w() != 0) {
                    recyclerView = this.f3779b;
                    if (recyclerView != null) {
                        focusedChild2 = null;
                    } else {
                        focusedChild2 = null;
                    }
                    if (focusedChild2 != null) {
                        pVar = (RecyclerView.p) focusedChild2.getLayoutParams();
                        if (pVar.f3798a.isRemoved()) {
                            z10 = this.f3676s;
                            z11 = this.f3678v;
                            if (z10 == z11) {
                                aVar.a();
                                if (this.f3678v) {
                                    iB = zVar.b() - 1;
                                } else {
                                    iB = 0;
                                }
                                aVar.f3687b = iB;
                            } else {
                                aVar.b(RecyclerView.o.L(viewC1), viewC1);
                                if (!zVar.f3839g) {
                                    iE = this.f3675r.e(viewC1);
                                    iB2 = this.f3675r.b(viewC1);
                                    iK = this.f3675r.k();
                                    iG = this.f3675r.g();
                                    if (iB2 <= iK) {
                                        z12 = false;
                                    } else {
                                        z12 = false;
                                    }
                                    if (iE >= iG) {
                                        z13 = false;
                                    } else {
                                        z13 = false;
                                    }
                                    if (z12) {
                                        if (aVar.f3689d) {
                                            iK = iG;
                                        }
                                        aVar.f3688c = iK;
                                    } else {
                                        if (aVar.f3689d) {
                                            iK = iG;
                                        }
                                        aVar.f3688c = iK;
                                    }
                                }
                            }
                        } else {
                            z10 = this.f3676s;
                            z11 = this.f3678v;
                            if (z10 == z11) {
                                aVar.a();
                                if (this.f3678v) {
                                    iB = zVar.b() - 1;
                                } else {
                                    iB = 0;
                                }
                                aVar.f3687b = iB;
                            } else {
                                aVar.b(RecyclerView.o.L(viewC1), viewC1);
                                if (!zVar.f3839g) {
                                    iE = this.f3675r.e(viewC1);
                                    iB2 = this.f3675r.b(viewC1);
                                    iK = this.f3675r.k();
                                    iG = this.f3675r.g();
                                    if (iB2 <= iK) {
                                        z12 = false;
                                    } else {
                                        z12 = false;
                                    }
                                    if (iE >= iG) {
                                        z13 = false;
                                    } else {
                                        z13 = false;
                                    }
                                    if (z12) {
                                        if (aVar.f3689d) {
                                            iK = iG;
                                        }
                                        aVar.f3688c = iK;
                                    } else {
                                        if (aVar.f3689d) {
                                            iK = iG;
                                        }
                                        aVar.f3688c = iK;
                                    }
                                }
                            }
                        }
                    } else {
                        z10 = this.f3676s;
                        z11 = this.f3678v;
                        if (z10 == z11) {
                            aVar.a();
                            if (this.f3678v) {
                                iB = zVar.b() - 1;
                            } else {
                                iB = 0;
                            }
                            aVar.f3687b = iB;
                        } else {
                            aVar.b(RecyclerView.o.L(viewC1), viewC1);
                            if (!zVar.f3839g) {
                                iE = this.f3675r.e(viewC1);
                                iB2 = this.f3675r.b(viewC1);
                                iK = this.f3675r.k();
                                iG = this.f3675r.g();
                                if (iB2 <= iK) {
                                    z12 = false;
                                } else {
                                    z12 = false;
                                }
                                if (iE >= iG) {
                                    z13 = false;
                                } else {
                                    z13 = false;
                                }
                                if (z12) {
                                    if (aVar.f3689d) {
                                        iK = iG;
                                    }
                                    aVar.f3688c = iK;
                                } else {
                                    if (aVar.f3689d) {
                                        iK = iG;
                                    }
                                    aVar.f3688c = iK;
                                }
                            }
                        }
                    }
                } else {
                    aVar.a();
                    if (this.f3678v) {
                        iB = zVar.b() - 1;
                    } else {
                        iB = 0;
                    }
                    aVar.f3687b = iB;
                }
            } else {
                int i18 = this.f3680x;
                aVar.f3687b = i18;
                SavedState savedState2 = this.f3682z;
                if (savedState2 != null && savedState2.f3683a >= 0) {
                    boolean z14 = savedState2.f3685c;
                    aVar.f3689d = z14;
                    if (z14) {
                        aVar.f3688c = this.f3675r.g() - this.f3682z.f3684b;
                    } else {
                        aVar.f3688c = this.f3675r.k() + this.f3682z.f3684b;
                    }
                } else if (this.f3681y == Integer.MIN_VALUE) {
                    View viewR2 = r(i18);
                    if (viewR2 == null) {
                        if (w() > 0) {
                            aVar.f3689d = (this.f3680x < RecyclerView.o.L(v(0))) == this.u;
                        }
                        aVar.a();
                    } else if (this.f3675r.c(viewR2) > this.f3675r.l()) {
                        aVar.a();
                    } else if (this.f3675r.e(viewR2) - this.f3675r.k() < 0) {
                        aVar.f3688c = this.f3675r.k();
                        aVar.f3689d = false;
                    } else if (this.f3675r.g() - this.f3675r.b(viewR2) < 0) {
                        aVar.f3688c = this.f3675r.g();
                        aVar.f3689d = true;
                    } else {
                        if (aVar.f3689d) {
                            int iB3 = this.f3675r.b(viewR2);
                            t tVar = this.f3675r;
                            iE2 = (Integer.MIN_VALUE == tVar.f4063b ? 0 : tVar.l() - tVar.f4063b) + iB3;
                        } else {
                            iE2 = this.f3675r.e(viewR2);
                        }
                        aVar.f3688c = iE2;
                    }
                } else {
                    boolean z15 = this.u;
                    aVar.f3689d = z15;
                    if (z15) {
                        aVar.f3688c = this.f3675r.g() - this.f3681y;
                    } else {
                        aVar.f3688c = this.f3675r.k() + this.f3681y;
                    }
                }
            }
            aVar.f3690e = true;
        } else if (focusedChild != null && (this.f3675r.e(focusedChild) >= this.f3675r.g() || this.f3675r.b(focusedChild) <= this.f3675r.k())) {
            aVar.c(RecyclerView.o.L(focusedChild), focusedChild);
        }
        c cVar = this.f3674q;
        cVar.f3700f = cVar.j >= 0 ? 1 : -1;
        int[] iArr = this.D;
        iArr[0] = 0;
        iArr[1] = 0;
        P0(zVar, iArr);
        int iK2 = this.f3675r.k() + Math.max(0, iArr[0]);
        int iH = this.f3675r.h() + Math.max(0, iArr[1]);
        if (zVar.f3839g && (i15 = this.f3680x) != -1 && this.f3681y != Integer.MIN_VALUE && (viewR = r(i15)) != null) {
            if (this.u) {
                iG2 = this.f3675r.g() - this.f3675r.b(viewR);
                iE3 = this.f3681y;
            } else {
                iE3 = this.f3675r.e(viewR) - this.f3675r.k();
                iG2 = this.f3681y;
            }
            int i19 = iG2 - iE3;
            if (i19 > 0) {
                iK2 += i19;
            } else {
                iH -= i19;
            }
        }
        if (!aVar.f3689d ? !this.u : this.u) {
            i17 = 1;
        }
        j1(vVar, zVar, aVar, i17);
        q(vVar);
        this.f3674q.f3705l = this.f3675r.i() == 0 && this.f3675r.f() == 0;
        this.f3674q.getClass();
        this.f3674q.f3703i = 0;
        if (aVar.f3689d) {
            s1(aVar.f3687b, aVar.f3688c);
            c cVar2 = this.f3674q;
            cVar2.f3702h = iK2;
            W0(vVar, cVar2, zVar, false);
            c cVar3 = this.f3674q;
            i12 = cVar3.f3696b;
            int i20 = cVar3.f3698d;
            int i21 = cVar3.f3697c;
            if (i21 > 0) {
                iH += i21;
            }
            r1(aVar.f3687b, aVar.f3688c);
            c cVar4 = this.f3674q;
            cVar4.f3702h = iH;
            cVar4.f3698d += cVar4.f3699e;
            W0(vVar, cVar4, zVar, false);
            c cVar5 = this.f3674q;
            i11 = cVar5.f3696b;
            int i22 = cVar5.f3697c;
            if (i22 > 0) {
                s1(i20, i12);
                c cVar6 = this.f3674q;
                cVar6.f3702h = i22;
                W0(vVar, cVar6, zVar, false);
                i12 = this.f3674q.f3696b;
            }
        } else {
            r1(aVar.f3687b, aVar.f3688c);
            c cVar7 = this.f3674q;
            cVar7.f3702h = iH;
            W0(vVar, cVar7, zVar, false);
            c cVar8 = this.f3674q;
            i11 = cVar8.f3696b;
            int i23 = cVar8.f3698d;
            int i24 = cVar8.f3697c;
            if (i24 > 0) {
                iK2 += i24;
            }
            s1(aVar.f3687b, aVar.f3688c);
            c cVar9 = this.f3674q;
            cVar9.f3702h = iK2;
            cVar9.f3698d += cVar9.f3699e;
            W0(vVar, cVar9, zVar, false);
            c cVar10 = this.f3674q;
            int i25 = cVar10.f3696b;
            int i26 = cVar10.f3697c;
            if (i26 > 0) {
                r1(i23, i11);
                c cVar11 = this.f3674q;
                cVar11.f3702h = i26;
                W0(vVar, cVar11, zVar, false);
                i11 = this.f3674q.f3696b;
            }
            i12 = i25;
        }
        if (w() > 0) {
            if (this.u ^ this.f3678v) {
                int iD2 = d1(i11, vVar, zVar, true);
                i13 = i12 + iD2;
                i14 = i11 + iD2;
                iD1 = e1(i13, vVar, zVar, false);
            } else {
                int iE1 = e1(i12, vVar, zVar, true);
                i13 = i12 + iE1;
                i14 = i11 + iE1;
                iD1 = d1(i14, vVar, zVar, false);
            }
            i12 = i13 + iD1;
            i11 = i14 + iD1;
        }
        if (zVar.f3842k && w() != 0 && !zVar.f3839g && O0()) {
            List<RecyclerView.d0> list2 = vVar.f3812d;
            int size = list2.size();
            int iL = RecyclerView.o.L(v(0));
            int iC = 0;
            int iC2 = 0;
            for (int i27 = 0; i27 < size; i27++) {
                RecyclerView.d0 d0Var = list2.get(i27);
                if (!d0Var.isRemoved()) {
                    if ((d0Var.getLayoutPosition() < iL) != this.u) {
                        iC += this.f3675r.c(d0Var.itemView);
                    } else {
                        iC2 += this.f3675r.c(d0Var.itemView);
                    }
                }
            }
            this.f3674q.f3704k = list2;
            if (iC > 0) {
                s1(RecyclerView.o.L(g1()), i12);
                c cVar12 = this.f3674q;
                cVar12.f3702h = iC;
                cVar12.f3697c = 0;
                cVar12.a(null);
                W0(vVar, this.f3674q, zVar, false);
            }
            if (iC2 > 0) {
                r1(RecyclerView.o.L(f1()), i11);
                c cVar13 = this.f3674q;
                cVar13.f3702h = iC2;
                cVar13.f3697c = 0;
                list = null;
                cVar13.a(null);
                W0(vVar, this.f3674q, zVar, false);
            } else {
                list = null;
            }
            this.f3674q.f3704k = list;
        }
        if (zVar.f3839g) {
            aVar.d();
        } else {
            t tVar2 = this.f3675r;
            tVar2.f4063b = tVar2.l();
        }
        this.f3676s = this.f3678v;
    }

    public final int n1(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        if (w() != 0 && i10 != 0) {
            V0();
            this.f3674q.f3695a = true;
            int i11 = i10 > 0 ? 1 : -1;
            int iAbs = Math.abs(i10);
            q1(i11, iAbs, true, zVar);
            c cVar = this.f3674q;
            int iW0 = W0(vVar, cVar, zVar, false) + cVar.f3701g;
            if (iW0 >= 0) {
                if (iAbs > iW0) {
                    i10 = i11 * iW0;
                }
                this.f3675r.o(-i10);
                this.f3674q.j = i10;
                return i10;
            }
        }
        return 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public int o(RecyclerView.z zVar) {
        return S0(zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public void o0(RecyclerView.z zVar) {
        this.f3682z = null;
        this.f3680x = -1;
        this.f3681y = Integer.MIN_VALUE;
        this.A.d();
    }

    public final void o1(int i10) {
        if (i10 != 0 && i10 != 1) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "invalid orientation:"));
        }
        c(null);
        if (i10 != this.f3673p || this.f3675r == null) {
            t tVarA = t.a(this, i10);
            this.f3675r = tVarA;
            this.A.f3686a = tVarA;
            this.f3673p = i10;
            A0();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public int p(RecyclerView.z zVar) {
        return T0(zVar);
    }

    public void p1(boolean z10) {
        c(null);
        if (this.f3678v == z10) {
            return;
        }
        this.f3678v = z10;
        A0();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public final void q0(Parcelable parcelable) {
        if (parcelable instanceof SavedState) {
            SavedState savedState = (SavedState) parcelable;
            this.f3682z = savedState;
            if (this.f3680x != -1) {
                savedState.f3683a = -1;
            }
            A0();
        }
    }

    public final void q1(int i10, int i11, boolean z10, RecyclerView.z zVar) {
        int iK;
        this.f3674q.f3705l = this.f3675r.i() == 0 && this.f3675r.f() == 0;
        this.f3674q.f3700f = i10;
        int[] iArr = this.D;
        iArr[0] = 0;
        iArr[1] = 0;
        P0(zVar, iArr);
        int iMax = Math.max(0, iArr[0]);
        int iMax2 = Math.max(0, iArr[1]);
        boolean z11 = i10 == 1;
        c cVar = this.f3674q;
        int i12 = z11 ? iMax2 : iMax;
        cVar.f3702h = i12;
        if (!z11) {
            iMax = iMax2;
        }
        cVar.f3703i = iMax;
        if (z11) {
            cVar.f3702h = this.f3675r.h() + i12;
            View viewF1 = f1();
            c cVar2 = this.f3674q;
            cVar2.f3699e = this.u ? -1 : 1;
            int iL = RecyclerView.o.L(viewF1);
            c cVar3 = this.f3674q;
            cVar2.f3698d = iL + cVar3.f3699e;
            cVar3.f3696b = this.f3675r.b(viewF1);
            iK = this.f3675r.b(viewF1) - this.f3675r.g();
        } else {
            View viewG1 = g1();
            c cVar4 = this.f3674q;
            cVar4.f3702h = this.f3675r.k() + cVar4.f3702h;
            c cVar5 = this.f3674q;
            cVar5.f3699e = this.u ? 1 : -1;
            int iL2 = RecyclerView.o.L(viewG1);
            c cVar6 = this.f3674q;
            cVar5.f3698d = iL2 + cVar6.f3699e;
            cVar6.f3696b = this.f3675r.e(viewG1);
            iK = (-this.f3675r.e(viewG1)) + this.f3675r.k();
        }
        c cVar7 = this.f3674q;
        cVar7.f3697c = i11;
        if (z10) {
            cVar7.f3697c = i11 - iK;
        }
        cVar7.f3701g = iK;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public final View r(int i10) {
        int iW = w();
        if (iW == 0) {
            return null;
        }
        int iL = i10 - RecyclerView.o.L(v(0));
        if (iL >= 0 && iL < iW) {
            View viewV = v(iL);
            if (RecyclerView.o.L(viewV) == i10) {
                return viewV;
            }
        }
        return super.r(i10);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public final Parcelable r0() {
        SavedState savedState = this.f3682z;
        if (savedState != null) {
            SavedState savedState2 = new SavedState();
            savedState2.f3683a = savedState.f3683a;
            savedState2.f3684b = savedState.f3684b;
            savedState2.f3685c = savedState.f3685c;
            return savedState2;
        }
        SavedState savedState3 = new SavedState();
        if (w() <= 0) {
            savedState3.f3683a = -1;
            return savedState3;
        }
        V0();
        boolean z10 = this.f3676s ^ this.u;
        savedState3.f3685c = z10;
        if (z10) {
            View viewF1 = f1();
            savedState3.f3684b = this.f3675r.g() - this.f3675r.b(viewF1);
            savedState3.f3683a = RecyclerView.o.L(viewF1);
            return savedState3;
        }
        View viewG1 = g1();
        savedState3.f3683a = RecyclerView.o.L(viewG1);
        savedState3.f3684b = this.f3675r.e(viewG1) - this.f3675r.k();
        return savedState3;
    }

    public final void r1(int i10, int i11) {
        this.f3674q.f3697c = this.f3675r.g() - i11;
        c cVar = this.f3674q;
        cVar.f3699e = this.u ? -1 : 1;
        cVar.f3698d = i10;
        cVar.f3700f = 1;
        cVar.f3696b = i11;
        cVar.f3701g = Integer.MIN_VALUE;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    @SuppressLint({"UnknownNullness"})
    public RecyclerView.p s() {
        return new RecyclerView.p(-2, -2);
    }

    public final void s1(int i10, int i11) {
        this.f3674q.f3697c = i11 - this.f3675r.k();
        c cVar = this.f3674q;
        cVar.f3698d = i10;
        cVar.f3699e = this.u ? 1 : -1;
        cVar.f3700f = -1;
        cVar.f3696b = i11;
        cVar.f3701g = Integer.MIN_VALUE;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0048  */
    /* JADX WARN: Code duplicated, block: B:21:0x0050  */
    @Override // androidx.recyclerview.widget.RecyclerView.o
    public boolean t0(int i10, Bundle bundle) {
        int iMin;
        SavedState savedState;
        if (super.t0(i10, bundle)) {
            return true;
        }
        if (i10 == 16908343 && bundle != null) {
            if (this.f3673p == 1) {
                int i11 = bundle.getInt("android.view.accessibility.action.ARGUMENT_ROW_INT", -1);
                if (i11 >= 0) {
                    RecyclerView recyclerView = this.f3779b;
                    iMin = Math.min(i11, N(recyclerView.f3710c, recyclerView.f3723i0) - 1);
                    if (iMin >= 0) {
                        this.f3680x = iMin;
                        this.f3681y = 0;
                        savedState = this.f3682z;
                        if (savedState != null) {
                            savedState.f3683a = -1;
                        }
                        A0();
                        return true;
                    }
                }
            } else {
                int i12 = bundle.getInt("android.view.accessibility.action.ARGUMENT_COLUMN_INT", -1);
                if (i12 >= 0) {
                    RecyclerView recyclerView2 = this.f3779b;
                    iMin = Math.min(i12, y(recyclerView2.f3710c, recyclerView2.f3723i0) - 1);
                    if (iMin >= 0) {
                        this.f3680x = iMin;
                        this.f3681y = 0;
                        savedState = this.f3682z;
                        if (savedState != null) {
                            savedState.f3683a = -1;
                        }
                        A0();
                        return true;
                    }
                }
            }
        }
        return false;
    }
}
