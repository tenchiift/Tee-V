package androidx.recyclerview.widget;

import android.content.Context;
import android.graphics.Rect;
import android.os.Bundle;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.GridView;
import j$.util.DesugarCollections;
import j$.util.Objects;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;
import java.util.TreeMap;
import java.util.WeakHashMap;
import t0.i0;
import t0.p0;

/* JADX INFO: loaded from: classes.dex */
public class GridLayoutManager extends LinearLayoutManager {
    public static final Set<Integer> P = DesugarCollections.unmodifiableSet(new HashSet(Arrays.asList(17, 66, 33, 130)));
    public boolean E;
    public int F;
    public int[] G;
    public View[] H;
    public final SparseIntArray I;
    public final SparseIntArray J;
    public final a K;
    public final Rect L;
    public int M;
    public int N;
    public int O;

    public static final class a extends c {
    }

    public static class b extends RecyclerView.p {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f3669e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f3670f;

        public b(int i10, int i11) {
            super(i10, i11);
            this.f3669e = -1;
            this.f3670f = 0;
        }
    }

    public static abstract class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final SparseIntArray f3671a = new SparseIntArray();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final SparseIntArray f3672b = new SparseIntArray();

        public static int a(int i10, int i11) {
            int i12 = 0;
            int i13 = 0;
            for (int i14 = 0; i14 < i10; i14++) {
                i12++;
                if (i12 == i11) {
                    i13++;
                    i12 = 0;
                } else if (i12 > i11) {
                    i13++;
                    i12 = 1;
                }
            }
            return i12 + 1 > i11 ? i13 + 1 : i13;
        }

        public final void b() {
            this.f3671a.clear();
        }
    }

    public GridLayoutManager(int i10, int i11) {
        super(i11);
        this.E = false;
        this.F = -1;
        this.I = new SparseIntArray();
        this.J = new SparseIntArray();
        this.K = new a();
        this.L = new Rect();
        this.M = -1;
        this.N = -1;
        this.O = -1;
        E1(i10);
    }

    public GridLayoutManager(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.E = false;
        this.F = -1;
        this.I = new SparseIntArray();
        this.J = new SparseIntArray();
        this.K = new a();
        this.L = new Rect();
        this.M = -1;
        this.N = -1;
        this.O = -1;
        E1(RecyclerView.o.M(context, attributeSet, i10, i11).f3795b);
    }

    public final int A1(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        boolean z10 = zVar.f3839g;
        a aVar = this.K;
        if (!z10) {
            int i11 = this.F;
            aVar.getClass();
            return c.a(i10, i11);
        }
        int iB = vVar.b(i10);
        if (iB != -1) {
            int i12 = this.F;
            aVar.getClass();
            return c.a(iB, i12);
        }
        Log.w("GridLayoutManager", "Cannot find span size for pre layout position. " + i10);
        return 0;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.o
    public final int B0(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        F1();
        u1();
        return super.B0(i10, vVar, zVar);
    }

    public final int B1(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        boolean z10 = zVar.f3839g;
        a aVar = this.K;
        if (!z10) {
            int i11 = this.F;
            aVar.getClass();
            return i10 % i11;
        }
        int i12 = this.J.get(i10, -1);
        if (i12 != -1) {
            return i12;
        }
        int iB = vVar.b(i10);
        if (iB != -1) {
            int i13 = this.F;
            aVar.getClass();
            return iB % i13;
        }
        Log.w("GridLayoutManager", "Cannot find span size for pre layout position. It is not cached, not in the adapter. Pos:" + i10);
        return 0;
    }

    public final int C1(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        boolean z10 = zVar.f3839g;
        a aVar = this.K;
        if (!z10) {
            aVar.getClass();
            return 1;
        }
        int i11 = this.I.get(i10, -1);
        if (i11 != -1) {
            return i11;
        }
        if (vVar.b(i10) != -1) {
            aVar.getClass();
            return 1;
        }
        Log.w("GridLayoutManager", "Cannot find span size for pre layout position. It is not cached, not in the adapter. Pos:" + i10);
        return 1;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.o
    public final int D0(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        F1();
        u1();
        return super.D0(i10, vVar, zVar);
    }

    public final void D1(View view, int i10, boolean z10) {
        int iX;
        int iX2;
        b bVar = (b) view.getLayoutParams();
        Rect rect = bVar.f3799b;
        int i11 = rect.top + rect.bottom + ((ViewGroup.MarginLayoutParams) bVar).topMargin + ((ViewGroup.MarginLayoutParams) bVar).bottomMargin;
        int i12 = rect.left + rect.right + ((ViewGroup.MarginLayoutParams) bVar).leftMargin + ((ViewGroup.MarginLayoutParams) bVar).rightMargin;
        int iZ1 = z1(bVar.f3669e, bVar.f3670f);
        if (this.f3673p == 1) {
            iX2 = RecyclerView.o.x(iZ1, i10, i12, ((ViewGroup.MarginLayoutParams) bVar).width, false);
            iX = RecyclerView.o.x(this.f3675r.l(), this.f3789m, i11, ((ViewGroup.MarginLayoutParams) bVar).height, true);
        } else {
            int iX3 = RecyclerView.o.x(iZ1, i10, i11, ((ViewGroup.MarginLayoutParams) bVar).height, false);
            int iX4 = RecyclerView.o.x(this.f3675r.l(), this.f3788l, i12, ((ViewGroup.MarginLayoutParams) bVar).width, true);
            iX = iX3;
            iX2 = iX4;
        }
        RecyclerView.p pVar = (RecyclerView.p) view.getLayoutParams();
        if (z10 ? L0(view, iX2, iX, pVar) : J0(view, iX2, iX, pVar)) {
            view.measure(iX2, iX);
        }
    }

    public final void E1(int i10) {
        if (i10 == this.F) {
            return;
        }
        this.E = true;
        if (i10 < 1) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "Span count should be at least 1. Provided "));
        }
        this.F = i10;
        this.K.b();
        A0();
    }

    public final void F1() {
        int iH;
        int iK;
        if (this.f3673p == 1) {
            iH = this.f3790n - J();
            iK = I();
        } else {
            iH = this.f3791o - H();
            iK = K();
        }
        t1(iH - iK);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void G0(Rect rect, int i10, int i11) {
        int iH;
        int iH2;
        if (this.G == null) {
            super.G0(rect, i10, i11);
        }
        int iJ = J() + I();
        int iH3 = H() + K();
        if (this.f3673p == 1) {
            int iHeight = rect.height() + iH3;
            RecyclerView recyclerView = this.f3779b;
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            iH2 = RecyclerView.o.h(i11, iHeight, recyclerView.getMinimumHeight());
            int[] iArr = this.G;
            iH = RecyclerView.o.h(i10, iArr[iArr.length - 1] + iJ, this.f3779b.getMinimumWidth());
        } else {
            int iWidth = rect.width() + iJ;
            RecyclerView recyclerView2 = this.f3779b;
            WeakHashMap<View, p0> weakHashMap2 = i0.f33904a;
            iH = RecyclerView.o.h(i10, iWidth, recyclerView2.getMinimumWidth());
            int[] iArr2 = this.G;
            iH2 = RecyclerView.o.h(i11, iArr2[iArr2.length - 1] + iH3, this.f3779b.getMinimumHeight());
        }
        this.f3779b.setMeasuredDimension(iH, iH2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int N(RecyclerView.v vVar, RecyclerView.z zVar) {
        if (this.f3673p == 0) {
            return Math.min(this.F, G());
        }
        if (zVar.b() < 1) {
            return 0;
        }
        return A1(zVar.b() - 1, vVar, zVar) + 1;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.o
    public final boolean O0() {
        return this.f3682z == null && !this.E;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager
    public final void Q0(RecyclerView.z zVar, LinearLayoutManager.c cVar, m.b bVar) {
        int i10;
        int i11 = this.F;
        for (int i12 = 0; i12 < this.F && (i10 = cVar.f3698d) >= 0 && i10 < zVar.b() && i11 > 0; i12++) {
            bVar.a(cVar.f3698d, Math.max(0, cVar.f3701g));
            this.K.getClass();
            i11--;
            cVar.f3698d += cVar.f3699e;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:62:0x00e0, code lost:
    
        if (r13 == (r2 > r15)) goto L57;
     */
    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.o
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final android.view.View c0(android.view.View r23, int r24, androidx.recyclerview.widget.RecyclerView.v r25, androidx.recyclerview.widget.RecyclerView.z r26) {
        /*
            Method dump skipped, instruction units count: 324
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: androidx.recyclerview.widget.GridLayoutManager.c0(android.view.View, int, androidx.recyclerview.widget.RecyclerView$v, androidx.recyclerview.widget.RecyclerView$z):android.view.View");
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager
    public final View c1(RecyclerView.v vVar, RecyclerView.z zVar, boolean z10, boolean z11) {
        int i10;
        int iW;
        int iW2 = w();
        int i11 = 1;
        if (z11) {
            iW = w() - 1;
            i10 = -1;
            i11 = -1;
        } else {
            i10 = iW2;
            iW = 0;
        }
        int iB = zVar.b();
        V0();
        int iK = this.f3675r.k();
        int iG = this.f3675r.g();
        View view = null;
        View view2 = null;
        while (iW != i10) {
            View viewV = v(iW);
            int iL = RecyclerView.o.L(viewV);
            if (iL >= 0 && iL < iB && B1(iL, vVar, zVar) == 0) {
                if (((RecyclerView.p) viewV.getLayoutParams()).f3798a.isRemoved()) {
                    if (view2 == null) {
                        view2 = viewV;
                    }
                } else {
                    if (this.f3675r.e(viewV) < iG && this.f3675r.b(viewV) >= iK) {
                        return viewV;
                    }
                    if (view == null) {
                        view = viewV;
                    }
                }
            }
            iW += i11;
        }
        return view != null ? view : view2;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.o
    public final void e0(RecyclerView.v vVar, RecyclerView.z zVar, u0.b bVar) {
        super.e0(vVar, zVar, bVar);
        bVar.j(GridView.class.getName());
        RecyclerView.f fVar = this.f3779b.f3729m;
        if (fVar == null || fVar.getItemCount() <= 1) {
            return;
        }
        bVar.b(u0.b.a.f34551p);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean g(RecyclerView.p pVar) {
        return pVar instanceof b;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void g0(RecyclerView.v vVar, RecyclerView.z zVar, View view, u0.b bVar) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (!(layoutParams instanceof b)) {
            f0(view, bVar);
            return;
        }
        b bVar2 = (b) layoutParams;
        int iA1 = A1(bVar2.f3798a.getLayoutPosition(), vVar, zVar);
        if (this.f3673p == 0) {
            bVar.l(u0.b.g.a(bVar2.f3669e, bVar2.f3670f, iA1, 1, false));
        } else {
            bVar.l(u0.b.g.a(iA1, 1, bVar2.f3669e, bVar2.f3670f, false));
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void i0(int i10, int i11) {
        a aVar = this.K;
        aVar.b();
        aVar.f3672b.clear();
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager
    public final void i1(RecyclerView.v vVar, RecyclerView.z zVar, LinearLayoutManager.c cVar, LinearLayoutManager.b bVar) {
        int i10;
        int i11;
        int i12;
        int iD;
        int I;
        int iK;
        int iD2;
        int iX;
        int iX2;
        boolean z10;
        int i13;
        View viewB;
        int iJ = this.f3675r.j();
        boolean z11 = iJ != 1073741824;
        int i14 = w() > 0 ? this.G[this.F] : 0;
        if (z11) {
            F1();
        }
        boolean z12 = cVar.f3699e == 1;
        int iB1 = this.F;
        if (!z12) {
            iB1 = B1(cVar.f3698d, vVar, zVar) + C1(cVar.f3698d, vVar, zVar);
        }
        int i15 = 0;
        while (i15 < this.F && (i13 = cVar.f3698d) >= 0 && i13 < zVar.b() && iB1 > 0) {
            int i16 = cVar.f3698d;
            int iC1 = C1(i16, vVar, zVar);
            if (iC1 > this.F) {
                throw new IllegalArgumentException(a0.g.c(androidx.appcompat.widget.z.f("Item at position ", i16, " requires ", iC1, " spans but GridLayoutManager has only "), this.F, " spans."));
            }
            iB1 -= iC1;
            if (iB1 < 0 || (viewB = cVar.b(vVar)) == null) {
                break;
            }
            this.H[i15] = viewB;
            i15++;
        }
        if (i15 == 0) {
            bVar.f3692b = true;
            return;
        }
        if (z12) {
            i11 = i15;
            i10 = 0;
            i12 = 1;
        } else {
            i10 = i15 - 1;
            i11 = -1;
            i12 = -1;
        }
        int i17 = 0;
        while (i10 != i11) {
            View view = this.H[i10];
            b bVar2 = (b) view.getLayoutParams();
            int iC2 = C1(RecyclerView.o.L(view), vVar, zVar);
            bVar2.f3670f = iC2;
            bVar2.f3669e = i17;
            i17 += iC2;
            i10 += i12;
        }
        float f10 = 0.0f;
        int i18 = 0;
        for (int i19 = 0; i19 < i15; i19++) {
            View view2 = this.H[i19];
            if (cVar.f3704k != null) {
                z10 = false;
                if (z12) {
                    b(view2, -1, true);
                } else {
                    b(view2, 0, true);
                }
            } else if (z12) {
                z10 = false;
                b(view2, -1, false);
            } else {
                z10 = false;
                b(view2, 0, false);
            }
            d(this.L, view2);
            D1(view2, iJ, z10);
            int iC = this.f3675r.c(view2);
            if (iC > i18) {
                i18 = iC;
            }
            float fD = (this.f3675r.d(view2) * 1.0f) / ((b) view2.getLayoutParams()).f3670f;
            if (fD > f10) {
                f10 = fD;
            }
        }
        if (z11) {
            t1(Math.max(Math.round(f10 * this.F), i14));
            i18 = 0;
            for (int i20 = 0; i20 < i15; i20++) {
                View view3 = this.H[i20];
                D1(view3, 1073741824, true);
                int iC3 = this.f3675r.c(view3);
                if (iC3 > i18) {
                    i18 = iC3;
                }
            }
        }
        for (int i21 = 0; i21 < i15; i21++) {
            View view4 = this.H[i21];
            if (this.f3675r.c(view4) != i18) {
                b bVar3 = (b) view4.getLayoutParams();
                Rect rect = bVar3.f3799b;
                int i22 = rect.top + rect.bottom + ((ViewGroup.MarginLayoutParams) bVar3).topMargin + ((ViewGroup.MarginLayoutParams) bVar3).bottomMargin;
                int i23 = rect.left + rect.right + ((ViewGroup.MarginLayoutParams) bVar3).leftMargin + ((ViewGroup.MarginLayoutParams) bVar3).rightMargin;
                int iZ1 = z1(bVar3.f3669e, bVar3.f3670f);
                if (this.f3673p == 1) {
                    iX2 = RecyclerView.o.x(iZ1, 1073741824, i23, ((ViewGroup.MarginLayoutParams) bVar3).width, false);
                    iX = View.MeasureSpec.makeMeasureSpec(i18 - i22, 1073741824);
                } else {
                    int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(i18 - i23, 1073741824);
                    iX = RecyclerView.o.x(iZ1, 1073741824, i22, ((ViewGroup.MarginLayoutParams) bVar3).height, false);
                    iX2 = iMakeMeasureSpec;
                }
                if (L0(view4, iX2, iX, (RecyclerView.p) view4.getLayoutParams())) {
                    view4.measure(iX2, iX);
                }
            }
        }
        bVar.f3691a = i18;
        if (this.f3673p != 1) {
            if (cVar.f3700f == -1) {
                int i24 = cVar.f3696b;
                I = i24 - i18;
                iD = i24;
            } else {
                int i25 = cVar.f3696b;
                iD = i25 + i18;
                I = i25;
            }
            iK = 0;
            iD2 = 0;
        } else if (cVar.f3700f == -1) {
            iD2 = cVar.f3696b;
            iK = iD2 - i18;
            I = 0;
            iD = 0;
        } else {
            int i26 = cVar.f3696b;
            iK = i26;
            iD = 0;
            iD2 = i26 + i18;
            I = 0;
        }
        for (int i27 = 0; i27 < i15; i27++) {
            View view5 = this.H[i27];
            b bVar4 = (b) view5.getLayoutParams();
            if (this.f3673p != 1) {
                iK = K() + this.G[bVar4.f3669e];
                iD2 = this.f3675r.d(view5) + iK;
            } else if (h1()) {
                int I2 = I() + this.G[this.F - bVar4.f3669e];
                iD = I2;
                I = I2 - this.f3675r.d(view5);
            } else {
                I = I() + this.G[bVar4.f3669e];
                iD = this.f3675r.d(view5) + I;
            }
            RecyclerView.o.U(view5, I, iK, iD, iD2);
            if (bVar4.f3798a.isRemoved() || bVar4.f3798a.isUpdated()) {
                bVar.f3693c = true;
            }
            bVar.f3694d = view5.hasFocusable() | bVar.f3694d;
        }
        Arrays.fill(this.H, (Object) null);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void j0() {
        a aVar = this.K;
        aVar.b();
        aVar.f3672b.clear();
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager
    public final void j1(RecyclerView.v vVar, RecyclerView.z zVar, LinearLayoutManager.a aVar, int i10) {
        F1();
        if (zVar.b() > 0 && !zVar.f3839g) {
            boolean z10 = i10 == 1;
            int iB1 = B1(aVar.f3687b, vVar, zVar);
            if (z10) {
                while (iB1 > 0) {
                    int i11 = aVar.f3687b;
                    if (i11 <= 0) {
                        break;
                    }
                    int i12 = i11 - 1;
                    aVar.f3687b = i12;
                    iB1 = B1(i12, vVar, zVar);
                }
            } else {
                int iB = zVar.b() - 1;
                int i13 = aVar.f3687b;
                while (i13 < iB) {
                    int i14 = i13 + 1;
                    int iB2 = B1(i14, vVar, zVar);
                    if (iB2 <= iB1) {
                        break;
                    }
                    i13 = i14;
                    iB1 = iB2;
                }
                aVar.f3687b = i13;
            }
        }
        u1();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void k0(int i10, int i11) {
        a aVar = this.K;
        aVar.b();
        aVar.f3672b.clear();
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.o
    public final int l(RecyclerView.z zVar) {
        return S0(zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void l0(int i10, int i11) {
        a aVar = this.K;
        aVar.b();
        aVar.f3672b.clear();
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.o
    public final int m(RecyclerView.z zVar) {
        return T0(zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void m0(int i10, int i11) {
        a aVar = this.K;
        aVar.b();
        aVar.f3672b.clear();
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.o
    public final void n0(RecyclerView.v vVar, RecyclerView.z zVar) {
        boolean z10 = zVar.f3839g;
        SparseIntArray sparseIntArray = this.J;
        SparseIntArray sparseIntArray2 = this.I;
        if (z10) {
            int iW = w();
            for (int i10 = 0; i10 < iW; i10++) {
                b bVar = (b) v(i10).getLayoutParams();
                int layoutPosition = bVar.f3798a.getLayoutPosition();
                sparseIntArray2.put(layoutPosition, bVar.f3670f);
                sparseIntArray.put(layoutPosition, bVar.f3669e);
            }
        }
        super.n0(vVar, zVar);
        sparseIntArray2.clear();
        sparseIntArray.clear();
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.o
    public final int o(RecyclerView.z zVar) {
        return S0(zVar);
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.o
    public final void o0(RecyclerView.z zVar) {
        View viewR;
        super.o0(zVar);
        this.E = false;
        int i10 = this.M;
        if (i10 == -1 || (viewR = r(i10)) == null) {
            return;
        }
        viewR.sendAccessibilityEvent(67108864);
        this.M = -1;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.o
    public final int p(RecyclerView.z zVar) {
        return T0(zVar);
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager
    public final void p1(boolean z10) {
        if (z10) {
            throw new UnsupportedOperationException("GridLayoutManager does not support stack from end. Consider using reverse layout");
        }
        super.p1(false);
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.o
    public final RecyclerView.p s() {
        return this.f3673p == 0 ? new b(-2, -1) : new b(-1, -2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final RecyclerView.p t(Context context, AttributeSet attributeSet) {
        b bVar = new b(context, attributeSet);
        bVar.f3669e = -1;
        bVar.f3670f = 0;
        return bVar;
    }

    /* JADX WARN: Code duplicated, block: B:118:0x01a1  */
    /* JADX WARN: Code duplicated, block: B:121:0x01a7  */
    /* JADX WARN: Code duplicated, block: B:122:0x01a9 A[EDGE_INSN: B:122:0x01a9->B:166:0x027b BREAK  A[LOOP:2: B:126:0x01b9->B:135:0x01e2, LOOP_LABEL: LOOP:2: B:126:0x01b9->B:135:0x01e2]] */
    /* JADX WARN: Code duplicated, block: B:123:0x01ac A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:128:0x01bf  */
    /* JADX WARN: Code duplicated, block: B:131:0x01cd  */
    /* JADX WARN: Code duplicated, block: B:134:0x01da A[LOOP:3: B:129:0x01c7->B:134:0x01da, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:139:0x01f3  */
    /* JADX WARN: Code duplicated, block: B:142:0x0212  */
    /* JADX WARN: Code duplicated, block: B:143:0x0214  */
    /* JADX WARN: Code duplicated, block: B:145:0x0217 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:150:0x0226  */
    /* JADX WARN: Code duplicated, block: B:153:0x0234  */
    /* JADX WARN: Code duplicated, block: B:156:0x0242  */
    /* JADX WARN: Code duplicated, block: B:163:0x0261  */
    /* JADX WARN: Code duplicated, block: B:167:0x027d  */
    /* JADX WARN: Code duplicated, block: B:209:0x01a9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:210:0x01e5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:211:0x01e2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:212:0x01a9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:213:0x01ff A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:214:? A[LOOP:4: B:137:0x01ed->B:214:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:215:0x0253 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:216:0x01a9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:217:0x0250 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:218:0x0248 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:220:0x022e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:222:0x01a9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:223:0x026d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:224:? A[LOOP:7: B:161:0x025b->B:224:?, LOOP_END, SYNTHETIC] */
    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.RecyclerView.o
    public final boolean t0(int i10, Bundle bundle) {
        View viewV;
        RecyclerView.d0 d0VarN;
        int iIntValue;
        int i11;
        TreeMap treeMap;
        int i12;
        Iterator it;
        Integer num;
        int iIntValue2;
        Iterator it2;
        Integer num2;
        TreeMap treeMap2;
        int i13;
        Iterator it3;
        Integer num3;
        int iIntValue3;
        Iterator it4;
        Integer num4;
        if (i10 == u0.b.a.f34551p.a() && i10 != -1) {
            int i14 = 0;
            while (true) {
                if (i14 >= w()) {
                    viewV = null;
                    break;
                }
                View viewV2 = v(i14);
                Objects.requireNonNull(viewV2);
                if (viewV2.isAccessibilityFocused()) {
                    viewV = v(i14);
                    break;
                }
                i14++;
            }
            if (viewV != null && bundle != null) {
                int i15 = bundle.getInt("android.view.accessibility.action.ARGUMENT_DIRECTION_INT", -1);
                if (P.contains(Integer.valueOf(i15)) && (d0VarN = this.f3779b.N(viewV)) != null) {
                    int absoluteAdapterPosition = d0VarN.getAbsoluteAdapterPosition();
                    int iW1 = w1(absoluteAdapterPosition);
                    int iV1 = v1(absoluteAdapterPosition);
                    if (iW1 >= 0 && iV1 >= 0) {
                        if (!x1(absoluteAdapterPosition).contains(Integer.valueOf(this.N)) || !y1(v1(absoluteAdapterPosition), absoluteAdapterPosition).contains(Integer.valueOf(this.O))) {
                            this.N = iW1;
                            this.O = iV1;
                        }
                        int i16 = this.N;
                        if (i16 == -1) {
                            i16 = iW1;
                        }
                        int i17 = this.O;
                        if (i17 != -1) {
                            iV1 = i17;
                        }
                        if (i15 == 17) {
                            iIntValue = absoluteAdapterPosition - 1;
                            while (true) {
                                if (iIntValue >= 0) {
                                    int iW2 = w1(iIntValue);
                                    int iV2 = v1(iIntValue);
                                    if (iW2 >= 0 && iV2 >= 0) {
                                        if (this.f3673p != 1) {
                                            if (x1(iIntValue).contains(Integer.valueOf(i16)) && iV2 < iV1) {
                                                this.O = iV2;
                                                break;
                                            }
                                            iIntValue--;
                                        } else {
                                            if ((iW2 == i16 && iV2 < iV1) || iW2 < i16) {
                                                this.N = iW2;
                                                this.O = iV2;
                                                break;
                                            }
                                            iIntValue--;
                                        }
                                    }
                                }
                                iIntValue = -1;
                                break;
                            }
                            if (iIntValue == -1) {
                                if (i15 == 17) {
                                    if (i15 == 66) {
                                        if (iW1 < 0) {
                                            treeMap = new TreeMap();
                                            i12 = 0;
                                            loop5: while (true) {
                                                if (i12 < G()) {
                                                    it2 = x1(i12).iterator();
                                                    while (true) {
                                                        if (it2.hasNext()) {
                                                            num2 = (Integer) it2.next();
                                                            if (num2.intValue() < 0) {
                                                                if (!treeMap.containsKey(num2)) {
                                                                    treeMap.put(num2, Integer.valueOf(i12));
                                                                }
                                                            }
                                                        } else {
                                                            i12++;
                                                        }
                                                    }
                                                } else {
                                                    it = treeMap.keySet().iterator();
                                                    while (true) {
                                                        if (it.hasNext()) {
                                                            num = (Integer) it.next();
                                                            iIntValue2 = num.intValue();
                                                            if (iIntValue2 > iW1) {
                                                                iIntValue = ((Integer) treeMap.get(num)).intValue();
                                                                this.N = iIntValue2;
                                                                this.O = 0;
                                                                break;
                                                            }
                                                        }
                                                    }
                                                }
                                                iIntValue = -1;
                                                break loop2;
                                            }
                                        }
                                        iIntValue = -1;
                                        break loop2;
                                    }
                                } else {
                                    if (iW1 < 0) {
                                        treeMap2 = new TreeMap(Collections.reverseOrder());
                                        i13 = 0;
                                        loop2: while (true) {
                                            if (i13 < G()) {
                                                it4 = x1(i13).iterator();
                                                while (true) {
                                                    if (it4.hasNext()) {
                                                        num4 = (Integer) it4.next();
                                                        if (num4.intValue() < 0) {
                                                            treeMap2.put(num4, Integer.valueOf(i13));
                                                        }
                                                    } else {
                                                        i13++;
                                                    }
                                                }
                                            } else {
                                                it3 = treeMap2.keySet().iterator();
                                                while (true) {
                                                    if (it3.hasNext()) {
                                                        num3 = (Integer) it3.next();
                                                        iIntValue3 = num3.intValue();
                                                        if (iIntValue3 < iW1) {
                                                            iIntValue = ((Integer) treeMap2.get(num3)).intValue();
                                                            this.N = iIntValue3;
                                                            this.O = v1(iIntValue);
                                                            break;
                                                        }
                                                    }
                                                }
                                            }
                                            iIntValue = -1;
                                            break loop2;
                                        }
                                    }
                                    iIntValue = -1;
                                    break loop2;
                                }
                            }
                            if (iIntValue != -1) {
                                C0(iIntValue);
                                this.M = iIntValue;
                                return true;
                            }
                        } else if (i15 == 33) {
                            iIntValue = absoluteAdapterPosition - 1;
                            while (true) {
                                if (iIntValue >= 0) {
                                    int iW3 = w1(iIntValue);
                                    int iV3 = v1(iIntValue);
                                    if (iW3 >= 0 && iV3 >= 0) {
                                        if (this.f3673p != 1) {
                                            if (iW3 < i16 && iV3 == iV1) {
                                                this.N = ((Integer) Collections.max(x1(iIntValue))).intValue();
                                                break;
                                            }
                                            iIntValue--;
                                        } else {
                                            if (iW3 < i16 && y1(v1(iIntValue), iIntValue).contains(Integer.valueOf(iV1))) {
                                                this.N = iW3;
                                                break;
                                            }
                                            iIntValue--;
                                        }
                                    }
                                }
                                iIntValue = -1;
                                break;
                            }
                            if (iIntValue == -1) {
                                if (i15 == 17) {
                                    if (i15 == 66) {
                                        if (iW1 < 0) {
                                            treeMap = new TreeMap();
                                            i12 = 0;
                                            loop5: while (true) {
                                                if (i12 < G()) {
                                                    it2 = x1(i12).iterator();
                                                    while (true) {
                                                        if (it2.hasNext()) {
                                                            num2 = (Integer) it2.next();
                                                            if (num2.intValue() < 0) {
                                                                if (!treeMap.containsKey(num2)) {
                                                                    treeMap.put(num2, Integer.valueOf(i12));
                                                                }
                                                            }
                                                        } else {
                                                            i12++;
                                                        }
                                                    }
                                                } else {
                                                    it = treeMap.keySet().iterator();
                                                    while (true) {
                                                        if (it.hasNext()) {
                                                            num = (Integer) it.next();
                                                            iIntValue2 = num.intValue();
                                                            if (iIntValue2 > iW1) {
                                                                iIntValue = ((Integer) treeMap.get(num)).intValue();
                                                                this.N = iIntValue2;
                                                                this.O = 0;
                                                                break;
                                                            }
                                                        }
                                                    }
                                                }
                                                iIntValue = -1;
                                                break loop2;
                                            }
                                        }
                                        iIntValue = -1;
                                        break loop2;
                                    }
                                } else {
                                    if (iW1 < 0) {
                                        treeMap2 = new TreeMap(Collections.reverseOrder());
                                        i13 = 0;
                                        loop2: while (true) {
                                            if (i13 < G()) {
                                                it4 = x1(i13).iterator();
                                                while (true) {
                                                    if (it4.hasNext()) {
                                                        num4 = (Integer) it4.next();
                                                        if (num4.intValue() < 0) {
                                                            treeMap2.put(num4, Integer.valueOf(i13));
                                                        }
                                                    } else {
                                                        i13++;
                                                    }
                                                }
                                            } else {
                                                it3 = treeMap2.keySet().iterator();
                                                while (true) {
                                                    if (it3.hasNext()) {
                                                        num3 = (Integer) it3.next();
                                                        iIntValue3 = num3.intValue();
                                                        if (iIntValue3 < iW1) {
                                                            iIntValue = ((Integer) treeMap2.get(num3)).intValue();
                                                            this.N = iIntValue3;
                                                            this.O = v1(iIntValue);
                                                            break;
                                                        }
                                                    }
                                                }
                                            }
                                            iIntValue = -1;
                                            break loop2;
                                        }
                                    }
                                    iIntValue = -1;
                                    break loop2;
                                }
                            }
                            if (iIntValue != -1) {
                                C0(iIntValue);
                                this.M = iIntValue;
                                return true;
                            }
                        } else if (i15 == 66) {
                            iIntValue = absoluteAdapterPosition + 1;
                            while (true) {
                                if (iIntValue < G()) {
                                    int iW4 = w1(iIntValue);
                                    int iV4 = v1(iIntValue);
                                    if (iW4 >= 0 && iV4 >= 0) {
                                        if (this.f3673p != 1) {
                                            if (iV4 > iV1 && x1(iIntValue).contains(Integer.valueOf(i16))) {
                                                this.O = iV4;
                                                break;
                                            }
                                            iIntValue++;
                                        } else {
                                            if ((iW4 == i16 && iV4 > iV1) || iW4 > i16) {
                                                this.N = iW4;
                                                this.O = iV4;
                                                break;
                                            }
                                            iIntValue++;
                                        }
                                    }
                                }
                                iIntValue = -1;
                                break;
                            }
                            if (iIntValue == -1) {
                                if (i15 == 17) {
                                    if (i15 == 66) {
                                        if (iW1 < 0) {
                                            treeMap = new TreeMap();
                                            i12 = 0;
                                            loop5: while (true) {
                                                if (i12 < G()) {
                                                    it2 = x1(i12).iterator();
                                                    while (true) {
                                                        if (it2.hasNext()) {
                                                            num2 = (Integer) it2.next();
                                                            if (num2.intValue() < 0) {
                                                                if (!treeMap.containsKey(num2)) {
                                                                    treeMap.put(num2, Integer.valueOf(i12));
                                                                }
                                                            }
                                                        } else {
                                                            i12++;
                                                        }
                                                    }
                                                } else {
                                                    it = treeMap.keySet().iterator();
                                                    while (true) {
                                                        if (it.hasNext()) {
                                                            num = (Integer) it.next();
                                                            iIntValue2 = num.intValue();
                                                            if (iIntValue2 > iW1) {
                                                                iIntValue = ((Integer) treeMap.get(num)).intValue();
                                                                this.N = iIntValue2;
                                                                this.O = 0;
                                                                break;
                                                            }
                                                        }
                                                    }
                                                }
                                                iIntValue = -1;
                                                break loop2;
                                            }
                                        }
                                        iIntValue = -1;
                                        break loop2;
                                    }
                                } else {
                                    if (iW1 < 0) {
                                        treeMap2 = new TreeMap(Collections.reverseOrder());
                                        i13 = 0;
                                        loop2: while (true) {
                                            if (i13 < G()) {
                                                it4 = x1(i13).iterator();
                                                while (true) {
                                                    if (it4.hasNext()) {
                                                        num4 = (Integer) it4.next();
                                                        if (num4.intValue() < 0) {
                                                            treeMap2.put(num4, Integer.valueOf(i13));
                                                        }
                                                    } else {
                                                        i13++;
                                                    }
                                                }
                                            } else {
                                                it3 = treeMap2.keySet().iterator();
                                                while (true) {
                                                    if (it3.hasNext()) {
                                                        num3 = (Integer) it3.next();
                                                        iIntValue3 = num3.intValue();
                                                        if (iIntValue3 < iW1) {
                                                            iIntValue = ((Integer) treeMap2.get(num3)).intValue();
                                                            this.N = iIntValue3;
                                                            this.O = v1(iIntValue);
                                                            break;
                                                        }
                                                    }
                                                }
                                            }
                                            iIntValue = -1;
                                            break loop2;
                                        }
                                    }
                                    iIntValue = -1;
                                    break loop2;
                                }
                            }
                            if (iIntValue != -1) {
                                C0(iIntValue);
                                this.M = iIntValue;
                                return true;
                            }
                        } else if (i15 == 130) {
                            iIntValue = absoluteAdapterPosition + 1;
                            while (true) {
                                if (iIntValue < G()) {
                                    int iW5 = w1(iIntValue);
                                    int iV5 = v1(iIntValue);
                                    if (iW5 >= 0 && iV5 >= 0) {
                                        if (this.f3673p != 1) {
                                            if (iW5 > i16 && iV5 == iV1) {
                                                this.N = w1(iIntValue);
                                                break;
                                            }
                                            iIntValue++;
                                        } else {
                                            if (iW5 > i16 && (iV5 == iV1 || y1(v1(iIntValue), iIntValue).contains(Integer.valueOf(iV1)))) {
                                                this.N = iW5;
                                                break;
                                            }
                                            iIntValue++;
                                        }
                                    }
                                }
                                iIntValue = -1;
                                break;
                            }
                            if (iIntValue == -1 && (i11 = this.f3673p) == 0) {
                                if (i15 == 17) {
                                    if (i15 == 66) {
                                        if (iW1 < 0 || i11 == 1) {
                                            iIntValue = -1;
                                            break loop2;
                                        }
                                        treeMap = new TreeMap();
                                        i12 = 0;
                                        loop5: while (true) {
                                            if (i12 < G()) {
                                                it2 = x1(i12).iterator();
                                                while (true) {
                                                    if (it2.hasNext()) {
                                                        num2 = (Integer) it2.next();
                                                        if (num2.intValue() < 0) {
                                                            if (!treeMap.containsKey(num2)) {
                                                                treeMap.put(num2, Integer.valueOf(i12));
                                                            }
                                                        }
                                                    } else {
                                                        i12++;
                                                    }
                                                }
                                            } else {
                                                it = treeMap.keySet().iterator();
                                                while (true) {
                                                    if (it.hasNext()) {
                                                        num = (Integer) it.next();
                                                        iIntValue2 = num.intValue();
                                                        if (iIntValue2 > iW1) {
                                                            iIntValue = ((Integer) treeMap.get(num)).intValue();
                                                            this.N = iIntValue2;
                                                            this.O = 0;
                                                            break;
                                                        }
                                                    }
                                                }
                                            }
                                            iIntValue = -1;
                                            break loop2;
                                        }
                                    }
                                } else {
                                    if (iW1 < 0 || i11 == 1) {
                                        iIntValue = -1;
                                        break loop2;
                                    }
                                    treeMap2 = new TreeMap(Collections.reverseOrder());
                                    i13 = 0;
                                    loop2: while (true) {
                                        if (i13 < G()) {
                                            it4 = x1(i13).iterator();
                                            while (true) {
                                                if (it4.hasNext()) {
                                                    num4 = (Integer) it4.next();
                                                    if (num4.intValue() < 0) {
                                                        treeMap2.put(num4, Integer.valueOf(i13));
                                                    }
                                                } else {
                                                    i13++;
                                                }
                                            }
                                        } else {
                                            it3 = treeMap2.keySet().iterator();
                                            while (true) {
                                                if (it3.hasNext()) {
                                                    num3 = (Integer) it3.next();
                                                    iIntValue3 = num3.intValue();
                                                    if (iIntValue3 < iW1) {
                                                        iIntValue = ((Integer) treeMap2.get(num3)).intValue();
                                                        this.N = iIntValue3;
                                                        this.O = v1(iIntValue);
                                                        break;
                                                    }
                                                }
                                            }
                                        }
                                        iIntValue = -1;
                                        break loop2;
                                    }
                                }
                            }
                            if (iIntValue != -1) {
                                C0(iIntValue);
                                this.M = iIntValue;
                                return true;
                            }
                        }
                    }
                }
            }
        } else {
            if (i10 != 16908343 || bundle == null) {
                return super.t0(i10, bundle);
            }
            int i18 = bundle.getInt("android.view.accessibility.action.ARGUMENT_ROW_INT", -1);
            int i19 = bundle.getInt("android.view.accessibility.action.ARGUMENT_COLUMN_INT", -1);
            if (i18 != -1 && i19 != -1) {
                int itemCount = this.f3779b.f3729m.getItemCount();
                int i20 = 0;
                while (true) {
                    if (i20 >= itemCount) {
                        i20 = -1;
                        break;
                    }
                    RecyclerView recyclerView = this.f3779b;
                    int iB1 = B1(i20, recyclerView.f3710c, recyclerView.f3723i0);
                    RecyclerView recyclerView2 = this.f3779b;
                    int iA1 = A1(i20, recyclerView2.f3710c, recyclerView2.f3723i0);
                    if (this.f3673p != 1) {
                        if (iB1 == i18 && iA1 == i19) {
                            break;
                        }
                        i20++;
                    } else {
                        if (iB1 == i19 && iA1 == i18) {
                            break;
                        }
                        i20++;
                    }
                }
                if (i20 > -1) {
                    this.f3680x = i20;
                    this.f3681y = 0;
                    LinearLayoutManager.SavedState savedState = this.f3682z;
                    if (savedState != null) {
                        savedState.f3683a = -1;
                    }
                    A0();
                    return true;
                }
            }
        }
        return false;
    }

    public final void t1(int i10) {
        int i11;
        int[] iArr = this.G;
        int i12 = this.F;
        if (iArr == null || iArr.length != i12 + 1 || iArr[iArr.length - 1] != i10) {
            iArr = new int[i12 + 1];
        }
        int i13 = 0;
        iArr[0] = 0;
        int i14 = i10 / i12;
        int i15 = i10 % i12;
        int i16 = 0;
        for (int i17 = 1; i17 <= i12; i17++) {
            i13 += i15;
            if (i13 <= 0 || i12 - i13 >= i15) {
                i11 = i14;
            } else {
                i11 = i14 + 1;
                i13 -= i12;
            }
            i16 += i11;
            iArr[i17] = i16;
        }
        this.G = iArr;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final RecyclerView.p u(ViewGroup.LayoutParams layoutParams) {
        if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
            b bVar = new b((ViewGroup.MarginLayoutParams) layoutParams);
            bVar.f3669e = -1;
            bVar.f3670f = 0;
            return bVar;
        }
        b bVar2 = new b(layoutParams);
        bVar2.f3669e = -1;
        bVar2.f3670f = 0;
        return bVar2;
    }

    public final void u1() {
        View[] viewArr = this.H;
        if (viewArr == null || viewArr.length != this.F) {
            this.H = new View[this.F];
        }
    }

    public final int v1(int i10) {
        if (this.f3673p == 0) {
            RecyclerView recyclerView = this.f3779b;
            return A1(i10, recyclerView.f3710c, recyclerView.f3723i0);
        }
        RecyclerView recyclerView2 = this.f3779b;
        return B1(i10, recyclerView2.f3710c, recyclerView2.f3723i0);
    }

    public final int w1(int i10) {
        if (this.f3673p == 1) {
            RecyclerView recyclerView = this.f3779b;
            return A1(i10, recyclerView.f3710c, recyclerView.f3723i0);
        }
        RecyclerView recyclerView2 = this.f3779b;
        return B1(i10, recyclerView2.f3710c, recyclerView2.f3723i0);
    }

    public final HashSet x1(int i10) {
        return y1(w1(i10), i10);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int y(RecyclerView.v vVar, RecyclerView.z zVar) {
        if (this.f3673p == 1) {
            return Math.min(this.F, G());
        }
        if (zVar.b() < 1) {
            return 0;
        }
        return A1(zVar.b() - 1, vVar, zVar) + 1;
    }

    public final HashSet y1(int i10, int i11) {
        HashSet hashSet = new HashSet();
        RecyclerView recyclerView = this.f3779b;
        int iC1 = C1(i11, recyclerView.f3710c, recyclerView.f3723i0);
        for (int i12 = i10; i12 < i10 + iC1; i12++) {
            hashSet.add(Integer.valueOf(i12));
        }
        return hashSet;
    }

    public final int z1(int i10, int i11) {
        if (this.f3673p != 1 || !h1()) {
            int[] iArr = this.G;
            return iArr[i11 + i10] - iArr[i10];
        }
        int[] iArr2 = this.G;
        int i12 = this.F;
        return iArr2[i12 - i10] - iArr2[(i12 - i10) - i11];
    }
}
