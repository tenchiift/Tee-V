package com.rubensousa.dpadrecyclerview.layoutmanager;

import ab.c;
import ab.e;
import android.content.Context;
import android.graphics.PointF;
import android.graphics.Rect;
import android.os.Build;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityEvent;
import androidx.appcompat.widget.x;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.m;
import androidx.recyclerview.widget.t;
import cb.f;
import cb.g;
import cb.i;
import com.huawei.hms.framework.common.NetworkUtil;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import com.rubensousa.dpadrecyclerview.ParentAlignment;
import com.rubensousa.dpadrecyclerview.layoutmanager.layout.PivotLayout;
import db.b;
import db.j;
import hb.d;
import java.util.ArrayList;
import za.a;
import za.h;
import za.l;

/* JADX INFO: loaded from: classes3.dex */
public final class PivotLayoutManager extends RecyclerView.o implements RecyclerView.y.b {
    public boolean A;
    public DpadRecyclerView B;
    public boolean C;
    public DpadRecyclerView.i D;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f21139p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final c f21140q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final b f21141r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final e f21142s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final bb.b f21143t;
    public final i u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final hb.b f21144v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final PivotLayout f21145w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final db.c f21146x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final f f21147y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final ab.b f21148z;

    public PivotLayoutManager(Context context, AttributeSet attributeSet, int i10, int i11) {
        this(new RecyclerView.o.c());
    }

    public PivotLayoutManager(RecyclerView.o.c cVar) {
        c cVar2 = new c();
        cVar2.f492a = 1;
        cVar2.f493b = 1;
        cVar2.f494c = 8388659;
        cVar2.f495d = a.f37392a;
        cVar2.f496e = true;
        cVar2.f497f = true;
        cVar2.f498g = true;
        cVar2.f499h = true;
        cVar2.f500i = l.f37424a;
        cVar2.f501k = true;
        cVar2.f504n = 4;
        cVar2.f505o = true;
        cVar2.f506p = 10;
        cVar2.f507q = NetworkUtil.UNAVAILABLE;
        cVar2.f508r = true;
        cVar2.f509s = true;
        cVar2.f510t = h.f37410e;
        cVar2.u = 1.0f;
        cVar2.f493b = Math.max(1, cVar.f3795b);
        h hVar = cVar2.f510t;
        hVar.f37411a.clear();
        hVar.f37412b.clear();
        int i10 = cVar.f3794a;
        if (i10 != 0 && i10 != 1) {
            throw new IllegalArgumentException("Invalid orientation value. Must be RecyclerView.HORIZONTAL or RecyclerView.VERTICAL");
        }
        cVar2.f492a = i10;
        cVar2.j = cVar.f3796c;
        this.f21140q = cVar2;
        b bVar = new b(this, cVar2);
        this.f21141r = bVar;
        e eVar = new e(this, bVar);
        this.f21142s = eVar;
        bb.b bVar2 = new bb.b(this, bVar);
        this.f21143t = bVar2;
        i iVar = new i(cVar2);
        this.u = iVar;
        hb.b bVar3 = new hb.b(this, bVar, bVar2, cVar2, eVar, iVar);
        this.f21144v = bVar3;
        this.f21145w = new PivotLayout(this, bVar2, cVar2, eVar, bVar3, bVar);
        this.f21146x = new db.c(bVar);
        this.f21147y = new f(this, cVar2, bVar3, bVar, eVar, iVar);
        this.f21148z = new ab.b(this, cVar2, bVar, eVar, bVar3);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int B0(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        PivotLayout pivotLayout = this.f21145w;
        if (pivotLayout.f21151c.b()) {
            return 0;
        }
        return pivotLayout.d(i10, vVar, zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void C0(int i10) {
        hb.b bVar = this.f21144v;
        e eVar = bVar.f23946e;
        if (eVar.f(i10, 0)) {
            eVar.f520f = Integer.MIN_VALUE;
            eVar.f522h = true;
            bVar.f23942a.A0();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int D0(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        PivotLayout pivotLayout = this.f21145w;
        if (pivotLayout.f21151c.a()) {
            return 0;
        }
        return pivotLayout.d(i10, vVar, zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void M0(RecyclerView recyclerView, int i10) {
        this.f21144v.c(i10, 0, true);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int N(RecyclerView.v vVar, RecyclerView.z zVar) {
        return this.f21148z.b(zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void N0(RecyclerView.y yVar) {
        hb.b bVar = this.f21144v;
        bVar.f23943b.f21668f = false;
        hb.f fVar = bVar.f23951k;
        if (fVar != null) {
            fVar.m();
        }
        hb.f fVar2 = null;
        bVar.f23951k = null;
        d dVar = bVar.j;
        if (dVar != null) {
            dVar.m();
        }
        bVar.j = null;
        super.N0(yVar);
        boolean z10 = yVar.f3822e;
        bVar.j = (z10 && (yVar instanceof d)) ? (d) yVar : null;
        if (z10 && (yVar instanceof hb.f)) {
            fVar2 = (hb.f) yVar;
        }
        bVar.f23951k = fVar2;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean O0() {
        return !this.f21141r.f21671i;
    }

    public final int P0(RecyclerView.z zVar) {
        if (w() != 0) {
            b bVar = this.f21141r;
            t tVar = bVar.f21665c;
            PivotLayoutManager pivotLayoutManager = bVar.f21663a;
            int iA = bVar.a(0, pivotLayoutManager.w());
            View viewR = iA == -1 ? null : pivotLayoutManager.r(iA);
            int iA2 = bVar.a(pivotLayoutManager.w() - 1, -1);
            View viewR2 = iA2 != -1 ? pivotLayoutManager.r(iA2) : null;
            if (w() != 0 && zVar.b() != 0 && viewR != null && viewR2 != null) {
                return Math.min(tVar.l(), tVar.b(viewR2) - tVar.e(viewR));
            }
        }
        return 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean Q() {
        return true;
    }

    public final int Q0(RecyclerView.z zVar) {
        if (w() != 0) {
            b bVar = this.f21141r;
            t tVar = bVar.f21665c;
            PivotLayoutManager pivotLayoutManager = bVar.f21663a;
            int iA = bVar.a(0, pivotLayoutManager.w());
            View viewR = iA == -1 ? null : pivotLayoutManager.r(iA);
            int iA2 = bVar.a(pivotLayoutManager.w() - 1, -1);
            View viewR2 = iA2 != -1 ? pivotLayoutManager.r(iA2) : null;
            boolean z10 = this.f21140q.j;
            if (w() != 0 && zVar.b() != 0 && viewR != null && viewR2 != null) {
                return Math.round(((z10 ? Math.max(0, (zVar.b() - Math.max(RecyclerView.o.L(viewR), RecyclerView.o.L(viewR2))) - 1) : Math.max(0, Math.min(RecyclerView.o.L(viewR), RecyclerView.o.L(viewR2)))) * (Math.abs(tVar.b(viewR2) - tVar.e(viewR)) / (Math.abs(RecyclerView.o.L(viewR) - RecyclerView.o.L(viewR2)) + 1))) + (tVar.k() - tVar.e(viewR)));
            }
        }
        return 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean R() {
        return this.f21140q.j;
    }

    public final int R0(RecyclerView.z zVar) {
        if (w() != 0) {
            b bVar = this.f21141r;
            t tVar = bVar.f21665c;
            PivotLayoutManager pivotLayoutManager = bVar.f21663a;
            int iA = bVar.a(0, pivotLayoutManager.w());
            View viewR = iA == -1 ? null : pivotLayoutManager.r(iA);
            int iA2 = bVar.a(pivotLayoutManager.w() - 1, -1);
            View viewR2 = iA2 != -1 ? pivotLayoutManager.r(iA2) : null;
            if (w() != 0 && zVar.b() != 0 && viewR != null && viewR2 != null) {
                return (int) (((tVar.b(viewR2) - tVar.e(viewR)) / (Math.abs(RecyclerView.o.L(viewR) - RecyclerView.o.L(viewR2)) + 1)) * zVar.b());
            }
        }
        return 0;
    }

    public final void S0(l lVar) {
        g aVar;
        this.f21140q.f500i = lVar;
        f fVar = this.f21147y;
        b bVar = fVar.f5566d;
        int iOrdinal = lVar.ordinal();
        if (iOrdinal == 0) {
            aVar = fVar.f5570h;
        } else if (iOrdinal == 1) {
            aVar = new cb.a(bVar);
        } else {
            if (iOrdinal != 2) {
                throw new cc.h();
            }
            aVar = new cb.b(bVar);
        }
        fVar.f5571i = aVar;
    }

    public final void T0(DpadRecyclerView dpadRecyclerView) {
        ArrayList arrayList;
        if (dpadRecyclerView == null) {
            this.f21147y.j = null;
        }
        this.B = dpadRecyclerView;
        this.f21141r.f21672k = dpadRecyclerView;
        hb.b bVar = this.f21144v;
        hb.b.a aVar = bVar.f23953m;
        DpadRecyclerView dpadRecyclerView2 = bVar.f23950i;
        if (dpadRecyclerView2 != null && (arrayList = dpadRecyclerView2.f3726k0) != null) {
            arrayList.remove(aVar);
        }
        if (dpadRecyclerView != null) {
            dpadRecyclerView.j(aVar);
        }
        bVar.f23950i = dpadRecyclerView;
        this.f21142s.f521g = dpadRecyclerView;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void Y(RecyclerView.f fVar) {
        if (fVar != null) {
            this.f21145w.c();
            e eVar = this.f21142s;
            boolean z10 = eVar.f518d != -1;
            eVar.f518d = -1;
            eVar.f519e = 0;
            eVar.f520f = 0;
            if (z10) {
                eVar.a();
                eVar.b();
            }
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean Z(RecyclerView recyclerView, ArrayList<View> arrayList, int i10, int i11) {
        boolean z10;
        int i12;
        int i13;
        int i14;
        RecyclerView.d0 d0VarE;
        RecyclerView.l lVar;
        f fVar = this.f21147y;
        b bVar = fVar.f5566d;
        PivotLayoutManager pivotLayoutManager = bVar.f21663a;
        c cVar = fVar.f5564b;
        if (cVar.f502l || !(cVar.f503m || (lVar = recyclerView.N) == null || !lVar.f())) {
            if (!recyclerView.isFocusable()) {
                return true;
            }
            arrayList.add(recyclerView);
            return true;
        }
        if (!recyclerView.hasFocus()) {
            int size = arrayList.size();
            View viewR = pivotLayoutManager.r(fVar.f5567e.f518d);
            if (viewR != null) {
                viewR.addFocusables(arrayList, i10, i11);
            }
            if (arrayList.size() == size && recyclerView.isFocusable()) {
                arrayList.add(recyclerView);
                return true;
            }
        } else {
            if (fVar.f5565c.f23951k != null) {
                return true;
            }
            f.a aVar = fVar.f5569g;
            PivotLayoutManager pivotLayoutManager2 = fVar.f5563a;
            if (pivotLayoutManager2.w() != 0) {
                View viewFindFocus = recyclerView.findFocus();
                int absoluteAdapterPosition = (viewFindFocus == null || (d0VarE = bVar.e(viewFindFocus)) == null) ? -1 : d0VarE.getAbsoluteAdapterPosition();
                View viewR2 = pivotLayoutManager2.r(absoluteAdapterPosition);
                if (viewR2 != null) {
                    viewR2.addFocusables(arrayList, i10, i11);
                }
                cb.d dVarA = cb.d.a.a(i10, cVar.b(), bVar.m());
                if (dVarA != null) {
                    cb.d dVar = cb.d.f5557c;
                    cb.d dVar2 = cb.d.f5558d;
                    if ((dVarA != dVar2 && dVarA != dVar) || cVar.f493b != 1) {
                        int i15 = cVar.f493b;
                        cb.d dVar3 = cb.d.f5556b;
                        int iW = 0;
                        if (i15 != 1 && absoluteAdapterPosition != -1) {
                            if (dVarA != dVar2 && dVarA != dVar) {
                                z10 = true;
                                View viewC = (dVarA == dVar3) != bVar.m() ? bVar.c() : bVar.d();
                                if (viewC != null) {
                                    int iL = RecyclerView.o.L(viewC);
                                    int i16 = absoluteAdapterPosition;
                                    while (true) {
                                        int iA = fVar.f5568f.a(i16, cVar.f510t, dVarA == dVar3, iL, bVar.m());
                                        View viewR3 = pivotLayoutManager2.r(iA);
                                        if (viewR3 == null) {
                                            break;
                                        }
                                        if (viewR3.hasFocusable()) {
                                            viewR3.addFocusables(arrayList, i10, i11);
                                            return true;
                                        }
                                        if (iA == -1) {
                                            break;
                                        }
                                        i16 = iA;
                                    }
                                }
                            } else {
                                z10 = true;
                                int i17 = ((bVar.m() ? dVarA == dVar : dVarA == dVar2) ^ bVar.m() ? 1 : -1) + absoluteAdapterPosition;
                                if (i17 >= 0 && i17 < pivotLayoutManager2.G()) {
                                    if (bVar.g(absoluteAdapterPosition) != bVar.g(i17)) {
                                        return true;
                                    }
                                    View viewR4 = pivotLayoutManager2.r(i17);
                                    if (viewR4 != null) {
                                        if (!viewR4.hasFocusable()) {
                                            return true;
                                        }
                                        viewR4.addFocusables(arrayList, i10, i11);
                                        return true;
                                    }
                                }
                            }
                        } else {
                            z10 = true;
                        }
                        if (viewR2 == null) {
                            return z10;
                        }
                        if (viewR2 == bVar.f21672k) {
                            i12 = -1;
                            break;
                        }
                        int iW2 = pivotLayoutManager.w();
                        int i18 = 0;
                        while (true) {
                            if (i18 >= iW2) {
                                i12 = -1;
                                break;
                            }
                            if (pivotLayoutManager.v(i18) == viewR2) {
                                i12 = i18;
                                break;
                            }
                            i18++;
                        }
                        b bVar2 = aVar.f5572a;
                        aVar.f5575d = viewR2;
                        aVar.f5576e = dVarA;
                        aVar.f5577f = bVar2.h(absoluteAdapterPosition, true);
                        aVar.f5574c = (dVarA == dVar3 || dVarA == dVar2) ? 1 : -1;
                        boolean zM = bVar2.m();
                        PivotLayoutManager pivotLayoutManager3 = bVar2.f21663a;
                        cb.d dVar4 = cb.d.f5555a;
                        if (zM && (dVarA == dVar3 || dVarA == dVar4)) {
                            i13 = -1;
                            aVar.f5574c *= -1;
                        } else {
                            i13 = -1;
                        }
                        aVar.f5573b = aVar.f5574c > 0 ? pivotLayoutManager3.w() - 1 : 0;
                        if (i12 != i13) {
                            iW = bVar2.m() ? i12 - aVar.f5574c : i12 + aVar.f5574c;
                        } else if (aVar.f5574c <= 0) {
                            iW = pivotLayoutManager3.w() - 1;
                        }
                        int i19 = aVar.f5574c;
                        int i20 = iW;
                        while (true) {
                            int i21 = aVar.f5573b;
                            if ((i20 > i21 || i19 <= 0) && (i20 < i21 || i19 >= 0)) {
                                break;
                            }
                            View viewV = pivotLayoutManager2.v(i20);
                            if (viewV != null && b.l(viewV)) {
                                if (aVar.f5575d == null) {
                                    viewV.addFocusables(arrayList, i10, i11);
                                    return true;
                                }
                                int iB = b.b(viewV);
                                if (iB >= 0) {
                                    int iH = bVar.h(iB, true);
                                    cb.d dVar5 = aVar.f5576e;
                                    if (dVar5 == dVar3) {
                                        viewV.addFocusables(arrayList, i10, i11);
                                    } else if (dVar5 == dVar4) {
                                        viewV.addFocusables(arrayList, i10, i11);
                                    } else if (dVar5 == dVar2) {
                                        int i22 = aVar.f5577f;
                                        if (iH == i22) {
                                            continue;
                                        } else {
                                            if (iH < i22) {
                                                break;
                                            }
                                            viewV.addFocusables(arrayList, i10, i11);
                                        }
                                    } else if (dVar5 == dVar && iH != (i14 = aVar.f5577f)) {
                                        if (iH > i14) {
                                            break;
                                        }
                                        viewV.addFocusables(arrayList, i10, i11);
                                    }
                                } else {
                                    continue;
                                }
                            }
                            i20 += i19;
                        }
                    }
                }
            }
        }
        return true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.y.b
    public final PointF a(int i10) {
        if (w() == 0) {
            return null;
        }
        View viewV = this.f21141r.f21663a.v(0);
        if (viewV == null) {
            return null;
        }
        boolean z10 = i10 < RecyclerView.o.L(viewV);
        c cVar = this.f21140q;
        int i11 = z10 != cVar.j ? -1 : 1;
        return cVar.a() ? new PointF(i11, 0.0f) : new PointF(0.0f, i11);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void a0(RecyclerView recyclerView) {
        f fVar = this.f21147y;
        fVar.getClass();
        for (ViewParent parent = recyclerView.getParent(); parent != null && (parent instanceof ViewGroup); parent = ((ViewGroup) parent).getParent()) {
            if (parent instanceof RecyclerView) {
                fVar.j = (RecyclerView) parent;
                break;
            }
        }
        if (this.f21140q.f511v) {
            A0();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void b0(RecyclerView recyclerView, RecyclerView.v vVar) {
        this.f21147y.j = null;
        if (this.f21140q.f511v) {
            v0(vVar);
            vVar.f3809a.clear();
            vVar.g();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean e() {
        return this.f21140q.a();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void e0(RecyclerView.v vVar, RecyclerView.z zVar, u0.b bVar) {
        ab.b bVar2 = this.f21148z;
        PivotLayoutManager pivotLayoutManager = bVar2.f487a;
        int iB = zVar.b();
        b bVar3 = bVar2.f489c;
        boolean zM = bVar3.m();
        c cVar = bVar2.f488b;
        if (!cVar.f496e || (iB > 1 && !bVar3.k(0))) {
            if (Build.VERSION.SDK_INT < 23) {
                bVar.a(8192);
            } else if (cVar.a()) {
                bVar.b(zM ? u0.b.a.f34550o : u0.b.a.f34548m);
            } else {
                bVar.b(u0.b.a.f34547l);
            }
            bVar.q(true);
        }
        if (!cVar.f497f || (iB > 1 && !bVar3.k(iB - 1))) {
            if (Build.VERSION.SDK_INT < 23) {
                bVar.a(4096);
            } else if (cVar.a()) {
                bVar.b(zM ? u0.b.a.f34548m : u0.b.a.f34550o);
            } else {
                bVar.b(u0.b.a.f34549n);
            }
            bVar.q(true);
        }
        bVar.k(u0.b.f.a(bVar2.b(zVar), bVar2.a(zVar), 0));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean f() {
        return this.f21140q.b();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean g(RecyclerView.p pVar) {
        return pVar instanceof ab.a;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void g0(RecyclerView.v vVar, RecyclerView.z zVar, View view, u0.b bVar) {
        b bVar2 = this.f21148z.f489c;
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams instanceof ab.a) {
            ab.a aVar = (ab.a) layoutParams;
            int iG = bVar2.g(aVar.f3798a.getLayoutPosition());
            if (bVar2.f21664b.a()) {
                bVar.l(u0.b.g.a(aVar.f484g, aVar.f483f, iG, 1, false));
            } else {
                bVar.l(u0.b.g.a(iG, 1, aVar.f484g, aVar.f483f, false));
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0108 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:102:0x0109  */
    /* JADX WARN: Code duplicated, block: B:104:0x010f  */
    /* JADX WARN: Code duplicated, block: B:107:0x0116 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:43:0x0086  */
    /* JADX WARN: Code duplicated, block: B:45:0x0090  */
    /* JADX WARN: Code duplicated, block: B:47:0x0094  */
    /* JADX WARN: Code duplicated, block: B:51:0x009d  */
    /* JADX WARN: Code duplicated, block: B:53:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:59:0x00b5  */
    /* JADX WARN: Code duplicated, block: B:60:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:63:0x00be A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:64:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:66:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:68:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:69:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:72:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:74:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:75:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:78:0x00da  */
    /* JADX WARN: Code duplicated, block: B:79:0x00dc  */
    /* JADX WARN: Code duplicated, block: B:81:0x00e0  */
    /* JADX WARN: Code duplicated, block: B:84:0x00e5  */
    /* JADX WARN: Code duplicated, block: B:89:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:90:0x00f2  */
    /* JADX WARN: Code duplicated, block: B:92:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:95:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:99:0x0105  */
    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final View h0(int i10, View view) {
        cb.d dVarA;
        View viewA;
        g gVar;
        cb.c cVar;
        boolean z10;
        int iOrdinal;
        View viewFocusSearch;
        View viewA2;
        int i11;
        RecyclerView.l lVar;
        DpadRecyclerView dpadRecyclerView = this.B;
        f fVar = this.f21147y;
        e eVar = fVar.f5567e;
        b bVar = fVar.f5566d;
        hb.b bVar2 = fVar.f5565c;
        c cVar2 = fVar.f5564b;
        if (dpadRecyclerView != null) {
            if (dpadRecyclerView.getDescendantFocusability() == 393216) {
                ViewParent parent = dpadRecyclerView.getParent();
                if (parent != null) {
                    return parent.focusSearch(view, i10);
                }
                return null;
            }
            if ((cVar2.f503m || (lVar = dpadRecyclerView.N) == null || !lVar.f()) && (dVarA = cb.d.a.a(i10, bVar.f21664b.b(), bVar.m())) != null) {
                if (cVar2.f507q != Integer.MAX_VALUE) {
                    hb.e eVar2 = bVar2.f23952l;
                    if (eVar2.b()) {
                        boolean zM = eVar2.f23969c.m();
                        if (dVarA == cb.d.f5558d || dVarA == cb.d.f5557c) {
                            i11 = 0;
                        } else {
                            i11 = (dVarA == cb.d.f5556b) != zM ? 1 : -1;
                        }
                        eVar2.a(i11);
                        if (eVar2.f23970d.size() != eVar2.f23967a.f507q) {
                            viewA = fVar.f5571i.a(dpadRecyclerView, view, eVar.f518d, i10);
                            if (viewA == null) {
                                if (cVar2.f507q != Integer.MAX_VALUE) {
                                }
                                return viewA;
                            }
                            gVar = fVar.f5571i;
                            cVar = fVar.f5570h;
                            if (gVar == cVar) {
                            }
                            if (dpadRecyclerView.getScrollState() != 0) {
                                z10 = true;
                            } else {
                                z10 = false;
                            }
                            iOrdinal = dVarA.ordinal();
                            if (iOrdinal == 0) {
                                if (z10) {
                                    viewA = view;
                                } else {
                                    viewA = view;
                                }
                                if (cVar2.f501k) {
                                    viewA = view;
                                }
                            } else if (iOrdinal == 1) {
                                if (z10) {
                                    viewA = view;
                                } else {
                                    viewA = view;
                                }
                                if (cVar2.f501k) {
                                    viewA = view;
                                }
                            } else if (iOrdinal != 2) {
                                if (iOrdinal != 3) {
                                    throw new cc.h();
                                }
                                if (z10) {
                                    viewA = view;
                                } else {
                                    viewA = view;
                                }
                            } else if (z10) {
                                viewA = view;
                            } else {
                                viewA = view;
                            }
                            if (viewA != null) {
                                return viewA;
                            }
                            ViewParent parent2 = dpadRecyclerView.getParent();
                            if (parent2 != null) {
                            }
                            if (viewFocusSearch != null) {
                                return viewFocusSearch;
                            }
                        }
                    } else {
                        viewA = fVar.f5571i.a(dpadRecyclerView, view, eVar.f518d, i10);
                        if (viewA == null) {
                            gVar = fVar.f5571i;
                            cVar = fVar.f5570h;
                            if (gVar == cVar && (viewA2 = cVar.a(dpadRecyclerView, view, eVar.f518d, i10)) != null) {
                                bVar2.a(viewA2);
                                return viewA2;
                            }
                            if (dpadRecyclerView.getScrollState() != 0) {
                                z10 = true;
                            } else {
                                z10 = false;
                            }
                            iOrdinal = dVarA.ordinal();
                            if (iOrdinal == 0) {
                                if (z10 || !cVar2.f496e) {
                                    viewA = view;
                                }
                                if (cVar2.f501k && cVar2.f506p > 0 && bVar2.b(false, false)) {
                                    viewA = view;
                                }
                            } else if (iOrdinal == 1) {
                                if (z10 || !cVar2.f497f) {
                                    viewA = view;
                                }
                                if (cVar2.f501k && cVar2.f506p > 0 && bVar2.b(true, false)) {
                                    viewA = view;
                                }
                            } else if (iOrdinal != 2) {
                                if (iOrdinal != 3) {
                                    throw new cc.h();
                                }
                                if (z10 || !cVar2.f499h) {
                                    viewA = view;
                                }
                            } else if (z10 || !cVar2.f498g) {
                                viewA = view;
                            }
                            if (viewA != null) {
                                return viewA;
                            }
                            ViewParent parent3 = dpadRecyclerView.getParent();
                            viewFocusSearch = parent3 != null ? parent3.focusSearch(view, i10) : null;
                            if (viewFocusSearch != null) {
                                return viewFocusSearch;
                            }
                        } else if (cVar2.f507q != Integer.MAX_VALUE || bVar2.a(viewA)) {
                            return viewA;
                        }
                    }
                } else {
                    viewA = fVar.f5571i.a(dpadRecyclerView, view, eVar.f518d, i10);
                    if (viewA == null) {
                        if (cVar2.f507q != Integer.MAX_VALUE) {
                        }
                        return viewA;
                    }
                    gVar = fVar.f5571i;
                    cVar = fVar.f5570h;
                    if (gVar == cVar) {
                    }
                    if (dpadRecyclerView.getScrollState() != 0) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    iOrdinal = dVarA.ordinal();
                    if (iOrdinal == 0) {
                        if (z10) {
                            viewA = view;
                        } else {
                            viewA = view;
                        }
                        if (cVar2.f501k) {
                            viewA = view;
                        }
                    } else if (iOrdinal == 1) {
                        if (z10) {
                            viewA = view;
                        } else {
                            viewA = view;
                        }
                        if (cVar2.f501k) {
                            viewA = view;
                        }
                    } else if (iOrdinal != 2) {
                        if (iOrdinal != 3) {
                            throw new cc.h();
                        }
                        if (z10) {
                            viewA = view;
                        } else {
                            viewA = view;
                        }
                    } else if (z10) {
                        viewA = view;
                    } else {
                        viewA = view;
                    }
                    if (viewA != null) {
                        return viewA;
                    }
                    ViewParent parent4 = dpadRecyclerView.getParent();
                    if (parent4 != null) {
                    }
                    if (viewFocusSearch != null) {
                        return viewFocusSearch;
                    }
                }
            }
        }
        return view;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void i(int i10, int i11, RecyclerView.z zVar, m.b bVar) {
        b bVar2 = this.f21146x.f21673a;
        c cVar = bVar2.f21664b;
        if (cVar.b()) {
            i10 = i11;
        }
        if (bVar2.f21663a.w() == 0 || i10 == 0) {
            return;
        }
        char c10 = i10 > 0 ? (char) 2 : (char) 1;
        int i12 = c10 == 2 ? 2 : 1;
        if (bVar2.m()) {
            i12 = i12 == 1 ? 2 : 1;
        }
        int iB = x.b(i12);
        View viewC = c10 == 2 ? bVar2.c() : bVar2.d();
        if (viewC == null) {
            return;
        }
        int iF = b.f(viewC) + iB;
        int i13 = cVar.f493b;
        int iB2 = c10 == 2 ? bVar2.f21665c.b(viewC) - bVar2.f21665c.g() : (-bVar2.f21665c.e(viewC)) + bVar2.f21665c.k();
        int i14 = i13;
        for (int i15 = 0; i15 < i13 && iF >= 0 && iF < zVar.b() && i14 > 0; i15++) {
            bVar.a(iF, Math.max(0, iB2));
            cVar.f510t.getClass();
            i14--;
            iF += iB;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void i0(int i10, int i11) {
        int i12;
        h hVar = this.f21141r.f21664b.f510t;
        hVar.f37411a.clear();
        hVar.f37412b.clear();
        e eVar = this.f21142s;
        eVar.getClass();
        int i13 = DpadRecyclerView.f21113a1;
        int i14 = eVar.f518d;
        if (i14 == -1 || (i12 = eVar.f520f) == Integer.MIN_VALUE || i10 > i14 + i12) {
            return;
        }
        eVar.f520f = i12 + i11;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void j(int i10, m.b bVar) {
        int i11 = this.f21140q.f504n;
        int i12 = this.f21142s.f518d;
        this.f21146x.getClass();
        if (i11 == 0 || i10 == 0) {
            return;
        }
        int iMax = Math.max(0, Math.min(i12 - ((i11 - 1) / 2), i10 - i11));
        for (int i13 = iMax; i13 < i10 && i13 < iMax + i11; i13++) {
            bVar.a(i13, 0);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void j0() {
        h hVar = this.f21141r.f21664b.f510t;
        hVar.f37411a.clear();
        hVar.f37412b.clear();
        this.f21142s.f520f = 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int k(RecyclerView.z zVar) {
        return P0(zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void k0(int i10, int i11) {
        int i12;
        h hVar = this.f21141r.f21664b.f510t;
        hVar.f37411a.clear();
        hVar.f37412b.clear();
        e eVar = this.f21142s;
        eVar.getClass();
        int i13 = DpadRecyclerView.f21113a1;
        int i14 = eVar.f518d;
        if (i14 == -1 || (i12 = eVar.f520f) == Integer.MIN_VALUE) {
            return;
        }
        int i15 = i14 + i12;
        if (i10 <= i15 && i15 < i10 + 1) {
            eVar.f520f = (i11 - i10) + i12;
            return;
        }
        if (i10 < i15 && i11 > i15 - 1) {
            eVar.f520f = i12 - 1;
        } else {
            if (i10 <= i15 || i11 >= i15) {
                return;
            }
            eVar.f520f = i12 + 1;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int l(RecyclerView.z zVar) {
        return Q0(zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void l0(int i10, int i11) {
        int i12;
        int i13;
        h hVar = this.f21141r.f21664b.f510t;
        hVar.f37411a.clear();
        hVar.f37412b.clear();
        e eVar = this.f21142s;
        eVar.getClass();
        int i14 = DpadRecyclerView.f21113a1;
        int i15 = eVar.f518d;
        if (i15 == -1 || (i12 = eVar.f520f) == Integer.MIN_VALUE || i10 > (i13 = i15 + i12)) {
            return;
        }
        if (i10 + i11 <= i13) {
            eVar.f520f = i12 - i11;
            return;
        }
        eVar.f520f = (i10 - i13) + i12;
        int iG = eVar.f515a.G();
        int i16 = eVar.f518d;
        int iMax = iG != 0 ? Math.max(0, Math.min(iG - 1, eVar.f520f + i16)) : -1;
        eVar.f518d = iMax;
        if (iMax != i16) {
            eVar.f522h = true;
        }
        eVar.f520f = Integer.MIN_VALUE;
        eVar.f522h = true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int m(RecyclerView.z zVar) {
        return R0(zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int n(RecyclerView.z zVar) {
        return P0(zVar);
    }

    /* JADX WARN: Code duplicated, block: B:101:0x01b0  */
    /* JADX WARN: Code duplicated, block: B:178:0x0355  */
    /* JADX WARN: Code duplicated, block: B:181:0x035b  */
    /* JADX WARN: Code duplicated, block: B:183:0x035f  */
    /* JADX WARN: Code duplicated, block: B:195:0x03a7  */
    /* JADX WARN: Code duplicated, block: B:197:0x03ab  */
    /* JADX WARN: Code duplicated, block: B:205:0x03f5  */
    /* JADX WARN: Code duplicated, block: B:207:0x03f9  */
    /* JADX WARN: Code duplicated, block: B:209:0x03fd  */
    /* JADX WARN: Code duplicated, block: B:220:0x0450  */
    /* JADX WARN: Code duplicated, block: B:222:0x0454  */
    /* JADX WARN: Code duplicated, block: B:235:0x04d2 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:241:0x0501  */
    /* JADX WARN: Code duplicated, block: B:244:0x0508  */
    /* JADX WARN: Code duplicated, block: B:247:0x0514  */
    /* JADX WARN: Code duplicated, block: B:249:0x0522  */
    /* JADX WARN: Code duplicated, block: B:250:0x0524  */
    /* JADX WARN: Code duplicated, block: B:254:0x0546  */
    /* JADX WARN: Code duplicated, block: B:257:0x0570  */
    /* JADX WARN: Code duplicated, block: B:262:0x059f  */
    /* JADX WARN: Code duplicated, block: B:274:0x05d3  */
    /* JADX WARN: Code duplicated, block: B:279:0x05e7  */
    /* JADX WARN: Code duplicated, block: B:282:0x05f4  */
    /* JADX WARN: Code duplicated, block: B:284:0x05fa  */
    /* JADX WARN: Code duplicated, block: B:287:0x0603  */
    /* JADX WARN: Code duplicated, block: B:290:0x0607  */
    /* JADX WARN: Code duplicated, block: B:99:0x018d  */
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
    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void n0(RecyclerView.v vVar, RecyclerView.z zVar) {
        View view;
        f fVar;
        e eVar;
        b bVar;
        DpadRecyclerView dpadRecyclerView;
        View view2;
        RecyclerView.d0 d0VarI;
        RecyclerView.v vVar2;
        RecyclerView.z zVar2;
        db.d dVar;
        a aVar;
        b bVar2;
        PivotLayoutManager pivotLayoutManager;
        int i10;
        View viewV;
        db.d dVar2;
        Integer num;
        View viewR;
        db.a aVar2;
        View viewD;
        int i11;
        View viewC;
        View viewD2;
        View viewC2;
        int i12;
        int i13;
        int iA;
        View viewV2;
        RecyclerView.d0 d0VarE;
        int i14;
        int i15;
        int iMax;
        int i16;
        int i17;
        PivotLayoutManager pivotLayoutManager2 = this;
        pivotLayoutManager2.A = pivotLayoutManager2.P();
        if (pivotLayoutManager2.f21141r.f21668f) {
            hb.b bVar3 = pivotLayoutManager2.f21144v;
            bVar3.f23943b.f21668f = false;
            d dVar3 = bVar3.j;
            if (dVar3 != null) {
                dVar3.m();
            }
            bVar3.j = null;
        }
        PivotLayout pivotLayout = pivotLayoutManager2.f21145w;
        PivotLayoutManager pivotLayoutManager3 = pivotLayout.f21149a;
        c cVar = pivotLayout.f21151c;
        b bVar4 = pivotLayout.f21154f;
        PivotLayoutManager pivotLayoutManager4 = bVar4.f21663a;
        e eVar2 = pivotLayout.f21152d;
        if (zVar.b() == 0) {
            if (pivotLayoutManager4.G() == 0) {
                if (eVar2.f518d != -1) {
                    eVar2.f522h = true;
                }
                eVar2.f518d = -1;
                eVar2.f520f = 0;
            }
        } else if (eVar2.f518d >= zVar.b()) {
            eVar2.f(zVar.b() - 1, 0);
            eVar2.f522h = true;
        } else if (eVar2.f518d == -1 && zVar.b() > 0) {
            pivotLayout.f21159l = true;
            eVar2.f522h = true;
        }
        int i18 = DpadRecyclerView.f21113a1;
        bVar4.f21669g = true;
        if (zVar.b() == 0 || !cVar.f509s) {
            view = null;
            pivotLayoutManager3.v0(vVar);
            pivotLayout.c();
        } else {
            int i19 = eVar2.f518d;
            if (i19 == -1 || (i17 = eVar2.f520f) == Integer.MIN_VALUE || i17 == 0) {
                int iB = zVar.b();
                eVar2.f518d = iB == 0 ? -1 : Math.max(0, Math.min(iB - 1, i19));
            } else {
                int iB2 = zVar.b();
                int i20 = eVar2.f518d;
                int iMax2 = iB2 == 0 ? -1 : Math.max(0, Math.min(iB2 - 1, eVar2.f520f + i20));
                eVar2.f518d = iMax2;
                if (iMax2 != i20) {
                    eVar2.f522h = true;
                }
                eVar2.f519e = 0;
            }
            eVar2.f520f = 0;
            pivotLayout.f21157i.i(zVar);
            if (zVar.f3839g) {
                int i21 = eVar2.f518d;
                if (pivotLayoutManager3.w() == 0) {
                    view = null;
                } else {
                    db.h hVar = pivotLayout.f21157i;
                    db.d dVar4 = hVar.f21707h;
                    PivotLayoutManager pivotLayoutManager5 = hVar.f21700a;
                    db.g gVar = hVar.f21706g;
                    gb.a aVar3 = hVar.j;
                    aVar3.f23461a = vVar;
                    b bVar5 = hVar.f21701b;
                    PivotLayoutManager pivotLayoutManager6 = bVar5.f21663a;
                    int iW = pivotLayoutManager6.w();
                    View viewV3 = pivotLayoutManager6.v(0);
                    if (viewV3 != null && (viewV2 = pivotLayoutManager6.v(iW - 1)) != null) {
                        RecyclerView.d0 d0VarE2 = bVar5.e(viewV3);
                        int oldPosition = d0VarE2 != null ? d0VarE2.getOldPosition() : -1;
                        RecyclerView.d0 d0VarE3 = bVar5.e(viewV2);
                        int oldPosition2 = d0VarE3 != null ? d0VarE3.getOldPosition() : -1;
                        gVar.f21697e = 0;
                        gVar.f21695c = NetworkUtil.UNAVAILABLE;
                        gVar.f21696d = Integer.MIN_VALUE;
                        gVar.f21693a = oldPosition;
                        gVar.f21694b = oldPosition2;
                        gVar.f21698f = viewV3;
                        gVar.f21699g = viewV2;
                        int i22 = 0;
                        while (i22 < iW) {
                            View viewV4 = pivotLayoutManager5.v(i22);
                            if (viewV4 == null || (d0VarE = bVar5.e(viewV4)) == null) {
                                i14 = i22;
                                i15 = iW;
                            } else {
                                boolean z10 = dVar4.f21679f;
                                View view3 = d0VarE.itemView;
                                i14 = i22;
                                RecyclerView.p pVar = (RecyclerView.p) view3.getLayoutParams();
                                i15 = iW;
                                if (pVar.f3798a.isUpdated() || pVar.f3798a.isRemoved() || view3.isLayoutRequested() || ((view3.hasFocus() && i21 != pVar.f3798a.getAbsoluteAdapterPosition()) || (!view3.hasFocus() && i21 == pVar.f3798a.getAbsoluteAdapterPosition()))) {
                                    int iE = bVar5.f21665c.e(viewV4);
                                    int iB3 = bVar5.f21665c.b(viewV4);
                                    gVar.f21695c = Math.min(gVar.f21695c, iE);
                                    iMax = Math.max(gVar.f21696d, iB3);
                                    gVar.f21696d = iMax;
                                    i16 = gVar.f21695c;
                                    if (i16 != Integer.MAX_VALUE) {
                                        if (iMax == Integer.MIN_VALUE && iMax > i16) {
                                            gVar.f21697e = Math.max(0, iMax - i16);
                                        }
                                    }
                                } else {
                                    int iB4 = b.b(view3);
                                    if (z10 ? iB4 > oldPosition || iB4 < oldPosition2 : iB4 < oldPosition || iB4 > oldPosition2) {
                                        int iE2 = bVar5.f21665c.e(viewV4);
                                        int iB5 = bVar5.f21665c.b(viewV4);
                                        gVar.f21695c = Math.min(gVar.f21695c, iE2);
                                        iMax = Math.max(gVar.f21696d, iB5);
                                        gVar.f21696d = iMax;
                                        i16 = gVar.f21695c;
                                        if (i16 != Integer.MAX_VALUE) {
                                            if (iMax == Integer.MIN_VALUE) {
                                            }
                                        }
                                    }
                                }
                                i22 = i14 + 1;
                                iW = i15;
                            }
                            i22 = i14 + 1;
                            iW = i15;
                        }
                        if (gVar.f21697e > 0) {
                            pivotLayoutManager5.q(vVar);
                            View view4 = gVar.f21698f;
                            if (view4 != null) {
                                int i23 = gVar.f21693a;
                                dVar4.a();
                                dVar4.f21674a = 1;
                                dVar4.f21676c = dVar4.f21675b == 1 ? 2 : 1;
                                dVar4.f21678e = i23;
                                dVar4.c();
                                dVar4.j = bVar5.f21665c.e(view4);
                                dVar4.d(gVar.f21697e);
                                hVar.b(dVar4, aVar3, vVar, zVar);
                            }
                            View view5 = gVar.f21699g;
                            if (view5 != null) {
                                int i24 = gVar.f21694b;
                                dVar4.a();
                                dVar4.f21674a = 2;
                                dVar4.f21676c = dVar4.f21675b;
                                dVar4.f21678e = i24;
                                dVar4.c();
                                dVar4.j = bVar5.f21665c.b(view5);
                                dVar4.d(gVar.f21697e);
                                hVar.b(dVar4, aVar3, vVar, zVar);
                            }
                        }
                        aVar3.f23461a = null;
                    }
                    int i25 = DpadRecyclerView.f21113a1;
                    view = null;
                }
                if (pivotLayoutManager2.A) {
                    fVar = pivotLayoutManager2.f21147y;
                    eVar = fVar.f5567e;
                    bVar = fVar.f5566d;
                    if (!fVar.f5564b.f502l) {
                        int i26 = eVar.f518d;
                        dpadRecyclerView = bVar.f21672k;
                        if (dpadRecyclerView != null || (d0VarI = dpadRecyclerView.I(i26)) == null) {
                            view2 = view;
                        } else {
                            view2 = d0VarI.itemView;
                        }
                        if (view2 != null && b.l(view2) && !view2.hasFocus()) {
                            eVar.d(view2);
                        }
                    }
                }
                pivotLayoutManager2.A = false;
            }
            if (cVar.f512w) {
                if (bVar4.m()) {
                    i12 = 0;
                    i13 = -1;
                    iA = bVar4.a(pivotLayoutManager4.w() - 1, -1);
                } else {
                    i12 = 0;
                    iA = bVar4.a(0, pivotLayoutManager4.w());
                    i13 = -1;
                }
                if (iA != i13) {
                    eVar2.f(iA, i12);
                    View viewR2 = pivotLayoutManager4.r(iA);
                    if (viewR2 != null) {
                        pivotLayout.f21158k = Integer.valueOf(!bVar4.m() ? bVar4.f21665c.e(viewR2) : bVar4.f21665c.b(viewR2));
                    }
                }
            }
            db.h hVar2 = pivotLayout.f21157i;
            int i27 = eVar2.f518d;
            bb.b bVar6 = hVar2.f21702c;
            db.d dVar5 = hVar2.f21707h;
            b bVar7 = hVar2.f21701b;
            gb.a aVar4 = hVar2.j;
            aVar4.f23461a = vVar;
            PivotLayoutManager pivotLayoutManager7 = hVar2.f21700a;
            pivotLayoutManager7.q(vVar);
            View viewC3 = hVar2.c(i27, hVar2.f21707h, hVar2.j, vVar, zVar);
            a aVar5 = dVar5.f21687o;
            a aVar6 = a.f37392a;
            if (aVar5 != aVar6) {
                aVar = aVar6;
                vVar2 = vVar;
                zVar2 = zVar;
                boolean zF = hVar2.f(viewC3, dVar5, hVar2.j, vVar2, zVar2);
                dVar = dVar5;
                dVar.f21689q = zF;
                hVar2.k();
            } else {
                vVar2 = vVar;
                zVar2 = zVar;
                dVar = dVar5;
                aVar = aVar6;
            }
            int i28 = dVar.f21684l ? zVar2.f3847p : zVar2.f3846o;
            int i29 = i28;
            if (Math.abs(i28) > bVar7.f21665c.l()) {
                i29 = 0;
            }
            ParentAlignment parentAlignment = bVar6.f4588d;
            a aVar7 = aVar;
            if (parentAlignment.f21121a == ParentAlignment.b.f21126a || (viewD2 = bVar7.d()) == null || (viewC2 = bVar7.c()) == null) {
                bVar2 = bVar4;
            } else {
                bVar2 = bVar4;
                int iE3 = bVar7.f21665c.e(viewD2);
                int iB6 = bVar7.f21665c.b(viewC2);
                if (iE3 > bVar7.f21665c.k() || iB6 < bVar7.f21665c.g()) {
                    ParentAlignment.b bVar8 = parentAlignment.f21121a;
                    boolean z11 = parentAlignment.f21125e;
                    ParentAlignment.b bVar9 = ParentAlignment.b.f21127b;
                    pivotLayoutManager = pivotLayoutManager4;
                    if (bVar8 != bVar9 && bVar8 != ParentAlignment.b.f21129d) {
                        if (bVar8 != bVar9) {
                            if (!dVar.f21679f) {
                                if (!dVar.f21679f) {
                                    if (bVar8 == ParentAlignment.b.f21128c) {
                                        if (dVar.f21679f) {
                                            if (!dVar.f21679f) {
                                            }
                                        } else if (!dVar.f21679f) {
                                        }
                                    }
                                } else if (bVar8 == ParentAlignment.b.f21128c) {
                                    if (dVar.f21679f) {
                                        if (!dVar.f21679f) {
                                        }
                                    } else if (!dVar.f21679f) {
                                    }
                                }
                            } else if (!dVar.f21679f) {
                                if (bVar8 == ParentAlignment.b.f21128c) {
                                    if (dVar.f21679f) {
                                        if (!dVar.f21679f) {
                                        }
                                    } else if (!dVar.f21679f) {
                                    }
                                }
                            } else if (bVar8 == ParentAlignment.b.f21128c) {
                                if (dVar.f21679f) {
                                    if (!dVar.f21679f) {
                                    }
                                } else if (!dVar.f21679f) {
                                }
                            }
                        } else if (!dVar.f21679f) {
                            if (!dVar.f21679f) {
                                if (bVar8 == ParentAlignment.b.f21128c) {
                                    if (dVar.f21679f) {
                                        if (!dVar.f21679f) {
                                        }
                                    } else if (!dVar.f21679f) {
                                    }
                                }
                            } else if (bVar8 == ParentAlignment.b.f21128c) {
                                if (dVar.f21679f) {
                                    if (!dVar.f21679f) {
                                    }
                                } else if (!dVar.f21679f) {
                                }
                            }
                        } else if (!dVar.f21679f) {
                            if (bVar8 == ParentAlignment.b.f21128c) {
                                if (dVar.f21679f) {
                                    if (!dVar.f21679f) {
                                    }
                                } else if (!dVar.f21679f) {
                                }
                            }
                        } else if (bVar8 == ParentAlignment.b.f21128c) {
                            if (dVar.f21679f) {
                                if (!dVar.f21679f) {
                                }
                            } else if (!dVar.f21679f) {
                            }
                        }
                        if (pivotLayoutManager2.A) {
                            fVar = pivotLayoutManager2.f21147y;
                            eVar = fVar.f5567e;
                            bVar = fVar.f5566d;
                            if (!fVar.f5564b.f502l) {
                                int i210 = eVar.f518d;
                                dpadRecyclerView = bVar.f21672k;
                                if (dpadRecyclerView != null) {
                                    view2 = view;
                                } else {
                                    view2 = view;
                                }
                                if (view2 != null) {
                                    eVar.d(view2);
                                }
                            }
                        }
                        pivotLayoutManager2.A = false;
                    }
                    if (dVar.f21679f || iE3 < bVar7.f21665c.k()) {
                        if (!dVar.f21679f || iB6 > bVar7.f21665c.g()) {
                            if (bVar8 != bVar9 || bVar8 == ParentAlignment.b.f21129d) {
                                if (!dVar.f21679f && iE3 < bVar7.f21665c.k()) {
                                    int iG = bVar7.f21665c.g() - iB6;
                                    if (iG > 0) {
                                        if (bVar8 != bVar9) {
                                            int iF = b.f(viewD2);
                                            dVar.a();
                                            dVar.f21674a = 1;
                                            dVar.f21676c = dVar.f21675b == 1 ? 2 : 1;
                                            dVar.f21678e = iF;
                                            dVar.c();
                                            dVar.j = iE3;
                                            dVar.d(iG);
                                            iE3 = Math.max(iE3 - Math.min(hVar2.b(dVar, aVar4, vVar2, zVar2), iG), -iG);
                                        }
                                    }
                                    hVar2.j(iE3 - i29, vVar2, zVar2, false);
                                    bVar6.g();
                                    i10 = 0;
                                } else if (!dVar.f21679f && iB6 > bVar7.f21665c.g()) {
                                    int iK = iE3 - bVar7.f21665c.k();
                                    int iG2 = iB6 - bVar7.f21665c.g();
                                    if (iK > 0) {
                                        if (bVar8 != bVar9) {
                                            int iF2 = b.f(viewC2);
                                            dVar.a();
                                            dVar.f21674a = 2;
                                            dVar.f21676c = dVar.f21675b;
                                            dVar.f21678e = iF2;
                                            dVar.c();
                                            dVar.j = iB6;
                                            dVar.d(iK);
                                            iG2 = Math.min(Math.min(hVar2.b(dVar, aVar4, vVar2, zVar2), iK) + iG2, iK);
                                        }
                                    }
                                    hVar2.j(iG2 - i29, vVar2, zVar2, false);
                                    bVar6.g();
                                    i10 = 0;
                                } else if (bVar8 == ParentAlignment.b.f21128c) {
                                    if (dVar.f21679f || iB6 > bVar7.f21665c.g()) {
                                        if (!dVar.f21679f && iE3 >= bVar7.f21665c.k() && (iB6 > bVar7.f21665c.g() || !z11)) {
                                            int iMax3 = Math.max(0, iE3 - bVar7.f21665c.k());
                                            int iF3 = b.f(viewC2);
                                            dVar.a();
                                            dVar.f21674a = 2;
                                            dVar.f21676c = dVar.f21675b;
                                            dVar.f21678e = iF3;
                                            dVar.c();
                                            dVar.j = iB6;
                                            dVar.d(iMax3);
                                            hVar2.j(Math.min(iMax3, Math.max(0, iB6 - bVar7.f21665c.g()) + hVar2.b(dVar, aVar4, vVar2, zVar2)) - i29, vVar2, zVar2, false);
                                            bVar6.g();
                                            i10 = 0;
                                        }
                                    } else if (iE3 < bVar7.f21665c.k() || !z11) {
                                        int iMax4 = Math.max(0, bVar7.f21665c.g() - iB6);
                                        int iF4 = b.f(viewD2);
                                        dVar.a();
                                        dVar.f21674a = 1;
                                        dVar.f21676c = dVar.f21675b == 1 ? 2 : 1;
                                        dVar.f21678e = iF4;
                                        dVar.c();
                                        dVar.j = iE3;
                                        dVar.d(iMax4);
                                        hVar2.j(Math.max(-iMax4, Math.min(0, iE3) + (-hVar2.b(dVar, aVar4, vVar2, zVar2))) - i29, vVar2, zVar2, false);
                                        bVar6.g();
                                        i10 = 0;
                                    }
                                }
                            } else if (bVar8 == ParentAlignment.b.f21128c) {
                                if (dVar.f21679f) {
                                    if (!dVar.f21679f) {
                                    }
                                } else if (!dVar.f21679f) {
                                }
                            }
                            if (pivotLayoutManager2.A) {
                                fVar = pivotLayoutManager2.f21147y;
                                eVar = fVar.f5567e;
                                bVar = fVar.f5566d;
                                if (!fVar.f5564b.f502l) {
                                    int i211 = eVar.f518d;
                                    dpadRecyclerView = bVar.f21672k;
                                    if (dpadRecyclerView != null) {
                                        view2 = view;
                                    } else {
                                        view2 = view;
                                    }
                                    if (view2 != null) {
                                        eVar.d(view2);
                                    }
                                }
                            }
                            pivotLayoutManager2.A = false;
                        }
                        if (!z11) {
                            hVar2.j(-(bVar7.f21665c.g() - iB6), vVar2, zVar2, false);
                        }
                    } else if (!z11) {
                        hVar2.j(iE3, vVar2, zVar2, false);
                    }
                    gb.b bVar10 = hVar2.f21709k;
                    viewV = pivotLayoutManager7.v(i10);
                    View viewV5 = pivotLayoutManager7.v(pivotLayoutManager7.w() - 1);
                    if (viewV != null || viewV5 == null || !zVar2.f3842k || vVar2.f3812d.isEmpty()) {
                        dVar2 = dVar;
                    } else {
                        dVar.f21686n = true;
                        bVar10.e(vVar2.f3812d);
                        dVar2 = dVar;
                        RecyclerView.z zVar3 = zVar2;
                        hVar2.e(viewV, viewV5, hVar2.f21707h, hVar2.f21709k, vVar, zVar3);
                        vVar2 = vVar;
                        zVar2 = zVar3;
                        bVar10.e(null);
                        dVar2.f21686n = false;
                    }
                    if (dVar2.f21687o == aVar7) {
                        hVar2.k();
                        aVar2 = hVar2.f21705f;
                        viewD = bVar7.d();
                        if (viewD != null) {
                            int iF5 = b.f(viewD);
                            dVar2.a();
                            dVar2.f21674a = 1;
                            if (dVar2.f21675b == 1) {
                                i11 = 2;
                            } else {
                                i11 = 1;
                            }
                            dVar2.f21676c = i11;
                            dVar2.f21678e = iF5;
                            dVar2.c();
                            aVar2.a(dVar2);
                            dVar2.j = bVar7.f21665c.e(viewD);
                            dVar2.d(dVar2.f21681h);
                            hVar2.b(dVar2, aVar4, vVar2, zVar2);
                            viewC = bVar7.c();
                            if (viewC != null) {
                                int iF6 = b.f(viewC);
                                dVar2.a();
                                dVar2.f21674a = 2;
                                dVar2.f21676c = dVar2.f21675b;
                                dVar2.f21678e = iF6;
                                dVar2.c();
                                aVar2.a(dVar2);
                                dVar2.j = bVar7.f21665c.b(viewC);
                                dVar2.d(dVar2.f21682i);
                                hVar2.b(dVar2, aVar4, vVar2, zVar2);
                            }
                        }
                    }
                    if (!zVar2.j && !zVar2.f3842k) {
                        dVar2.f21680g = true;
                        j jVar = hVar2.f21704e;
                        jVar.d(vVar2, dVar2);
                        jVar.c(vVar2, dVar2);
                    }
                    boolean z12 = dVar2.f21690r;
                    boolean z13 = dVar2.f21689q;
                    bVar7.j = z12;
                    bVar7.f21671i = z13;
                    aVar4.f23461a = null;
                    bVar6.g();
                    db.g gVar2 = hVar2.f21706g;
                    gVar2.f21697e = 0;
                    gVar2.f21695c = NetworkUtil.UNAVAILABLE;
                    gVar2.f21696d = Integer.MIN_VALUE;
                    if (cVar.f512w || (num = pivotLayout.f21158k) == null) {
                        view = null;
                    } else {
                        int iIntValue = num.intValue();
                        int i30 = eVar2.f518d;
                        if (i30 != -1 && (viewR = pivotLayoutManager.r(i30)) != null) {
                            pivotLayout.d((!bVar2.m() ? bVar2.f21665c.e(viewR) : bVar2.f21665c.b(viewR)) - iIntValue, vVar2, zVar2);
                        }
                        view = null;
                        pivotLayout.f21158k = null;
                    }
                    pivotLayout.f21157i.h();
                }
                bVar6.f(viewC3);
                bVar6.g();
                i10 = 0;
                hVar2.j(bVar6.b(viewC3) - i29, vVar2, zVar2, false);
                gb.b bVar11 = hVar2.f21709k;
                viewV = pivotLayoutManager7.v(i10);
                View viewV6 = pivotLayoutManager7.v(pivotLayoutManager7.w() - 1);
                if (viewV != null) {
                    dVar2 = dVar;
                } else {
                    dVar2 = dVar;
                }
                if (dVar2.f21687o == aVar7) {
                    hVar2.k();
                    aVar2 = hVar2.f21705f;
                    viewD = bVar7.d();
                    if (viewD != null) {
                        int iF7 = b.f(viewD);
                        dVar2.a();
                        dVar2.f21674a = 1;
                        if (dVar2.f21675b == 1) {
                            i11 = 2;
                        } else {
                            i11 = 1;
                        }
                        dVar2.f21676c = i11;
                        dVar2.f21678e = iF7;
                        dVar2.c();
                        aVar2.a(dVar2);
                        dVar2.j = bVar7.f21665c.e(viewD);
                        dVar2.d(dVar2.f21681h);
                        hVar2.b(dVar2, aVar4, vVar2, zVar2);
                        viewC = bVar7.c();
                        if (viewC != null) {
                            int iF8 = b.f(viewC);
                            dVar2.a();
                            dVar2.f21674a = 2;
                            dVar2.f21676c = dVar2.f21675b;
                            dVar2.f21678e = iF8;
                            dVar2.c();
                            aVar2.a(dVar2);
                            dVar2.j = bVar7.f21665c.b(viewC);
                            dVar2.d(dVar2.f21682i);
                            hVar2.b(dVar2, aVar4, vVar2, zVar2);
                        }
                    }
                }
                if (!zVar2.j) {
                    dVar2.f21680g = true;
                    j jVar2 = hVar2.f21704e;
                    jVar2.d(vVar2, dVar2);
                    jVar2.c(vVar2, dVar2);
                }
                boolean z14 = dVar2.f21690r;
                boolean z15 = dVar2.f21689q;
                bVar7.j = z14;
                bVar7.f21671i = z15;
                aVar4.f23461a = null;
                bVar6.g();
                db.g gVar3 = hVar2.f21706g;
                gVar3.f21697e = 0;
                gVar3.f21695c = NetworkUtil.UNAVAILABLE;
                gVar3.f21696d = Integer.MIN_VALUE;
                if (cVar.f512w) {
                    view = null;
                } else {
                    view = null;
                }
                pivotLayout.f21157i.h();
            }
            pivotLayoutManager = pivotLayoutManager4;
            bVar6.f(viewC3);
            bVar6.g();
            i10 = 0;
            hVar2.j(bVar6.b(viewC3) - i29, vVar2, zVar2, false);
            gb.b bVar12 = hVar2.f21709k;
            viewV = pivotLayoutManager7.v(i10);
            View viewV7 = pivotLayoutManager7.v(pivotLayoutManager7.w() - 1);
            if (viewV != null) {
                dVar2 = dVar;
            } else {
                dVar2 = dVar;
            }
            if (dVar2.f21687o == aVar7) {
                hVar2.k();
                aVar2 = hVar2.f21705f;
                viewD = bVar7.d();
                if (viewD != null) {
                    int iF9 = b.f(viewD);
                    dVar2.a();
                    dVar2.f21674a = 1;
                    if (dVar2.f21675b == 1) {
                        i11 = 2;
                    } else {
                        i11 = 1;
                    }
                    dVar2.f21676c = i11;
                    dVar2.f21678e = iF9;
                    dVar2.c();
                    aVar2.a(dVar2);
                    dVar2.j = bVar7.f21665c.e(viewD);
                    dVar2.d(dVar2.f21681h);
                    hVar2.b(dVar2, aVar4, vVar2, zVar2);
                    viewC = bVar7.c();
                    if (viewC != null) {
                        int iF10 = b.f(viewC);
                        dVar2.a();
                        dVar2.f21674a = 2;
                        dVar2.f21676c = dVar2.f21675b;
                        dVar2.f21678e = iF10;
                        dVar2.c();
                        aVar2.a(dVar2);
                        dVar2.j = bVar7.f21665c.b(viewC);
                        dVar2.d(dVar2.f21682i);
                        hVar2.b(dVar2, aVar4, vVar2, zVar2);
                    }
                }
            }
            if (!zVar2.j) {
                dVar2.f21680g = true;
                j jVar3 = hVar2.f21704e;
                jVar3.d(vVar2, dVar2);
                jVar3.c(vVar2, dVar2);
            }
            boolean z16 = dVar2.f21690r;
            boolean z17 = dVar2.f21689q;
            bVar7.j = z16;
            bVar7.f21671i = z17;
            aVar4.f23461a = null;
            bVar6.g();
            db.g gVar4 = hVar2.f21706g;
            gVar4.f21697e = 0;
            gVar4.f21695c = NetworkUtil.UNAVAILABLE;
            gVar4.f21696d = Integer.MIN_VALUE;
            if (cVar.f512w) {
                view = null;
            } else {
                view = null;
            }
            pivotLayout.f21157i.h();
        }
        pivotLayoutManager2 = this;
        if (pivotLayoutManager2.A) {
            fVar = pivotLayoutManager2.f21147y;
            eVar = fVar.f5567e;
            bVar = fVar.f5566d;
            if (!fVar.f5564b.f502l) {
                int i212 = eVar.f518d;
                dpadRecyclerView = bVar.f21672k;
                if (dpadRecyclerView != null) {
                    view2 = view;
                } else {
                    view2 = view;
                }
                if (view2 != null) {
                    eVar.d(view2);
                }
            }
        }
        pivotLayoutManager2.A = false;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int o(RecyclerView.z zVar) {
        return Q0(zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void o0(RecyclerView.z zVar) {
        RecyclerView.d0 d0VarE;
        RecyclerView.d0 d0VarI;
        View view;
        int iB;
        RecyclerView.d0 d0VarI2;
        DpadRecyclerView.i iVar = this.D;
        if (iVar != null) {
            iVar.a();
        }
        PivotLayout pivotLayout = this.f21145w;
        b bVar = pivotLayout.f21154f;
        View view2 = null;
        if (pivotLayout.f21159l) {
            pivotLayout.f21159l = false;
            int iG = pivotLayout.f21149a.G();
            int i10 = 0;
            while (true) {
                if (i10 >= iG) {
                    view = null;
                    break;
                }
                DpadRecyclerView dpadRecyclerView = bVar.f21672k;
                view = (dpadRecyclerView == null || (d0VarI2 = dpadRecyclerView.I(i10)) == null) ? null : d0VarI2.itemView;
                if (view != null && b.l(view)) {
                    break;
                } else {
                    i10++;
                }
            }
            if (view != null && (iB = b.b(view)) != -1) {
                e eVar = pivotLayout.f21152d;
                if (eVar.f518d != iB) {
                    eVar.f(iB, 0);
                    hb.b.d(pivotLayout.f21153e, false);
                }
            }
        }
        bVar.f21669g = false;
        t tVar = bVar.f21665c;
        tVar.f4063b = tVar.l();
        bVar.f21670h = bVar.f21663a.w() > 0;
        ArrayList arrayList = pivotLayout.j;
        for (int size = arrayList.size() - 1; -1 < size; size--) {
            ((DpadRecyclerView.c) arrayList.get(size)).a();
        }
        e eVar2 = this.f21142s;
        b bVar2 = eVar2.f516b;
        if (eVar2.f522h) {
            eVar2.f522h = false;
            eVar2.a();
            eVar2.b();
        }
        int i11 = eVar2.f518d;
        if (i11 < 0 || i11 >= bVar2.f21663a.G()) {
            return;
        }
        int i12 = eVar2.f518d;
        DpadRecyclerView dpadRecyclerView2 = bVar2.f21672k;
        if (dpadRecyclerView2 != null && (d0VarI = dpadRecyclerView2.I(i12)) != null) {
            view2 = d0VarI.itemView;
        }
        if (view2 == null || (d0VarE = bVar2.e(view2)) == null) {
            return;
        }
        eVar2.f525l = d0VarE;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int p(RecyclerView.z zVar) {
        return R0(zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean p0(RecyclerView recyclerView, View view, View view2) {
        boolean z10;
        int iB;
        RecyclerView.o layoutManager;
        RecyclerView.l lVar;
        f fVar = this.f21147y;
        b bVar = fVar.f5566d;
        c cVar = fVar.f5564b;
        boolean z11 = false;
        if (cVar.f502l || !(cVar.f503m || (lVar = recyclerView.N) == null || !lVar.f())) {
            z10 = false;
        } else {
            RecyclerView recyclerView2 = fVar.j;
            z10 = (recyclerView2 == null || (layoutManager = recyclerView2.getLayoutManager()) == null) ? true : !layoutManager.T();
        }
        if (!z10 || (iB = b.b(view)) == -1) {
            return true;
        }
        fVar.f5568f.c(iB, cVar.f510t);
        hb.b bVar2 = fVar.f5565c;
        if (!bVar2.f23948g && !bVar.f21669g) {
            z11 = true;
        }
        if (z11) {
            bVar2.e(view, view2, cVar.f505o, true);
        }
        e eVar = fVar.f5567e;
        View view3 = eVar.f526m;
        if (view3 != null && view3 == view2) {
            eVar.e(view3);
        }
        eVar.f526m = null;
        return true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void q0(Parcelable parcelable) {
        this.f21145w.a(parcelable);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final Parcelable r0() {
        return this.f21145w.b();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final RecyclerView.p s() {
        c cVar = this.f21140q;
        if (cVar.f493b == 1) {
            return new ab.a(-2, -2);
        }
        return cVar.b() ? new ab.a(-1, -2) : new ab.a(-2, -1);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final RecyclerView.p t(Context context, AttributeSet attributeSet) {
        ab.a aVar = new ab.a(context, attributeSet);
        aVar.f483f = 1;
        aVar.f484g = -1;
        aVar.f485h = -1;
        return aVar;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final RecyclerView.p u(ViewGroup.LayoutParams layoutParams) {
        if (layoutParams instanceof ab.a) {
            ab.a aVar = new ab.a((ab.a) layoutParams);
            aVar.f483f = 1;
            aVar.f484g = -1;
            aVar.f485h = -1;
            return aVar;
        }
        if (layoutParams instanceof RecyclerView.p) {
            ab.a aVar2 = new ab.a((RecyclerView.p) layoutParams);
            aVar2.f483f = 1;
            aVar2.f484g = -1;
            aVar2.f485h = -1;
            return aVar2;
        }
        if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
            ab.a aVar3 = new ab.a((ViewGroup.MarginLayoutParams) layoutParams);
            aVar3.f483f = 1;
            aVar3.f484g = -1;
            aVar3.f485h = -1;
            return aVar3;
        }
        ab.a aVar4 = new ab.a(layoutParams);
        aVar4.f483f = 1;
        aVar4.f484g = -1;
        aVar4.f485h = -1;
        return aVar4;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0030  */
    /* JADX WARN: Code duplicated, block: B:14:0x0033  */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean u0(RecyclerView.z zVar, int i10, Bundle bundle) {
        DpadRecyclerView dpadRecyclerView = this.B;
        ab.b bVar = this.f21148z;
        hb.b bVar2 = bVar.f491e;
        c cVar = bVar.f488b;
        if (cVar.f501k) {
            boolean zM = bVar.f489c.m();
            if (Build.VERSION.SDK_INT >= 23) {
                if (cVar.a()) {
                    if (i10 == u0.b.a.f34548m.a()) {
                        if (zM) {
                            i10 = 4096;
                        } else {
                            i10 = 8192;
                        }
                    } else if (i10 == u0.b.a.f34550o.a()) {
                        if (zM) {
                            i10 = 8192;
                        } else {
                            i10 = 4096;
                        }
                    }
                } else if (i10 == u0.b.a.f34547l.a()) {
                    i10 = 8192;
                } else if (i10 == u0.b.a.f34549n.a()) {
                    i10 = 4096;
                }
            }
            int i11 = bVar.f490d.f518d;
            boolean z10 = i11 == 0 && i10 == 8192;
            boolean z11 = i11 == zVar.b() - 1 && i10 == 4096;
            if (z10 || z11) {
                AccessibilityEvent accessibilityEventObtain = AccessibilityEvent.obtain(4096);
                if (dpadRecyclerView != null) {
                    dpadRecyclerView.onInitializeAccessibilityEvent(accessibilityEventObtain);
                    dpadRecyclerView.requestSendAccessibilityEvent(dpadRecyclerView, accessibilityEventObtain);
                }
            } else {
                if (i10 == 4096) {
                    bVar2.b(true, true);
                    return true;
                }
                if (i10 == 8192) {
                    bVar2.b(false, true);
                    return true;
                }
            }
        }
        return true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int y(RecyclerView.v vVar, RecyclerView.z zVar) {
        return this.f21148z.a(zVar);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean y0(RecyclerView recyclerView, View view, Rect rect, boolean z10) {
        return false;
    }
}
