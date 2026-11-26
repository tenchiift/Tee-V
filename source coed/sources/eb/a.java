package eb;

import android.graphics.Rect;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.z;
import androidx.recyclerview.widget.RecyclerView;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager;
import db.d;
import db.e;
import db.f;
import db.h;
import db.i;

/* JADX INFO: loaded from: classes3.dex */
public final class a extends h {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final f f22458l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Rect f22459m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final View[] f22460n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final b f22461o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final c f22462p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final b f22463q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f22464r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public View f22465s;

    public a(PivotLayoutManager pivotLayoutManager, db.b bVar, bb.b bVar2, f fVar) {
        super(pivotLayoutManager, bVar, bVar2);
        this.f22458l = fVar;
        this.f22459m = new Rect();
        ab.c cVar = bVar.f21664b;
        int i10 = cVar.f493b;
        View[] viewArr = new View[i10];
        for (int i11 = 0; i11 < i10; i11++) {
            viewArr[i11] = null;
        }
        this.f22460n = viewArr;
        int i12 = cVar.f493b;
        b bVar3 = new b(i12, bVar.f21666d.l());
        this.f22461o = bVar3;
        this.f22462p = new c(pivotLayoutManager);
        b bVar4 = new b(i12, bVar3.f22467b);
        bVar4.a(bVar3);
        this.f22463q = bVar4;
        this.f22464r = -1;
    }

    public static boolean n(int i10, int i11, int i12) {
        int mode = View.MeasureSpec.getMode(i11);
        int size = View.MeasureSpec.getSize(i11);
        if (i12 > 0 && i10 != i12) {
            return false;
        }
        if (mode == Integer.MIN_VALUE) {
            return size >= i10;
        }
        if (mode != 0) {
            return mode == 1073741824 && size == i10;
        }
        return true;
    }

    @Override // db.h
    public final View c(int i10, d dVar, gb.c cVar, RecyclerView.v vVar, RecyclerView.z zVar) {
        this.f22464r = i10;
        bb.b bVar = this.f21702c;
        bb.c cVar2 = bVar.f4589e;
        int iA = cVar2.a(bVar.f4588d);
        b bVar2 = this.f22461o;
        bVar2.b(iA);
        int iA2 = cVar2.a(bVar.f4588d);
        b bVar3 = this.f22463q;
        bVar3.b(iA2);
        int[] iArr = bVar3.f22473h;
        int iMax = Math.max(0, i10 - l(i10, vVar, zVar));
        if (dVar.f21679f) {
            dVar.a();
            dVar.f21674a = 1;
            dVar.f21676c = dVar.f21675b == 1 ? 2 : 1;
            dVar.f21678e = iMax;
            dVar.c();
            dVar.f21678e = iMax;
            dVar.j = cVar2.a(bVar.f4588d);
            dVar.d(1);
        } else {
            dVar.a();
            dVar.f21674a = 2;
            dVar.f21676c = dVar.f21675b;
            dVar.f21678e = iMax;
            dVar.c();
            dVar.f21678e = iMax;
            dVar.j = cVar2.a(bVar.f4588d);
            dVar.d(1);
        }
        b(dVar, cVar, vVar, zVar);
        View view = this.f22465s;
        if (view == null) {
            throw new IllegalArgumentException("Required value was null.");
        }
        this.f22465s = null;
        bVar3.a(bVar2);
        int i11 = bVar3.f22468c;
        int i12 = i11 == -1 ? -1 : iArr[i11];
        dVar.a();
        dVar.f21674a = 1;
        dVar.f21676c = dVar.f21675b == 1 ? 2 : 1;
        dVar.f21678e = i12;
        dVar.c();
        int i13 = bVar3.f22471f;
        dVar.j = i13;
        db.b bVar4 = this.f21701b;
        dVar.d(i13 - bVar4.f21665c.k());
        b(dVar, cVar, vVar, zVar);
        int i14 = bVar3.f22469d;
        int i15 = i14 == -1 ? -1 : iArr[i14];
        dVar.a();
        dVar.f21674a = 2;
        dVar.f21676c = dVar.f21675b;
        dVar.f21678e = i15;
        dVar.c();
        dVar.j = bVar3.f22472g;
        dVar.d(bVar4.f21665c.g() - dVar.j);
        b(dVar, cVar, vVar, zVar);
        this.f22464r = -1;
        return view;
    }

    @Override // db.h
    public final void d(d dVar, gb.c cVar, RecyclerView.v vVar, RecyclerView.z zVar, e eVar) {
        View[] viewArr;
        int i10;
        int i11;
        int iX;
        int i12;
        int i13;
        int iX2;
        int iX3;
        int iG;
        a aVar = this;
        RecyclerView.z zVar2 = zVar;
        db.b bVar = aVar.f21701b;
        ab.c cVar2 = bVar.f21664b;
        int i14 = dVar.j;
        b bVar2 = aVar.f22461o;
        bVar2.b(i14);
        int[] iArr = bVar2.f22473h;
        int[] iArr2 = bVar2.f22474i;
        int i15 = bVar2.f22466a;
        int iL = aVar.l(dVar.f21678e, vVar, zVar2);
        int iM = dVar.b() != dVar.f21679f ? i15 - iL : aVar.m(dVar.f21678e, vVar, zVar2) + iL;
        int i16 = 0;
        while (true) {
            viewArr = aVar.f22460n;
            if (i16 >= i15 || !cVar.b(dVar, zVar2) || iM <= 0) {
                break;
            }
            int i17 = dVar.f21678e;
            int iM2 = aVar.m(i17, vVar, zVar2);
            if (iM2 > i15) {
                StringBuilder sbF = z.f("Item at position ", i17, " requires ", iM2, ", but spanCount is ");
                sbF.append(i15);
                throw new IllegalArgumentException(sbF.toString());
            }
            iM -= iM2;
            if (iM < 0) {
                break;
            }
            ab.c cVar3 = cVar2;
            View viewA = cVar.a(dVar);
            ab.a aVar2 = (ab.a) viewA.getLayoutParams();
            int[] iArr3 = iArr;
            if (zVar2.f3839g) {
                iG = aVar.f22462p.f22478d.get(i17, -1);
                if (iG == -1) {
                    int iB = vVar.b(i17);
                    if (iB == -1) {
                        Log.w("DpadRecyclerView", "Cannot find post layout position for pre layout position: " + i17);
                        iG = bVar.g(i17);
                    } else {
                        iG = bVar.g(iB);
                    }
                }
            } else {
                iG = bVar.g(i17);
            }
            aVar2.f484g = iL;
            aVar2.f485h = iG;
            aVar2.f483f = iM2;
            if (i17 == aVar.f22464r) {
                aVar.f22465s = viewA;
            }
            viewArr[i16] = viewA;
            i16++;
            iL = dVar.b() != dVar.f21679f ? iL + iM2 : iL - iM2;
            zVar2 = zVar;
            cVar2 = cVar3;
            iArr = iArr3;
        }
        ab.c cVar4 = cVar2;
        int[] iArr4 = iArr;
        int iJ = bVar.f21665c.j();
        int i18 = 0;
        while (true) {
            f fVar = aVar.f22458l;
            PivotLayoutManager pivotLayoutManager = aVar.f21700a;
            Rect rect = aVar.f22459m;
            if (i18 < i16) {
                View view = viewArr[i18];
                if (view == null) {
                    throw new IllegalArgumentException("Required value was null.");
                }
                ab.a aVar3 = (ab.a) view.getLayoutParams();
                aVar.a(view, dVar);
                pivotLayoutManager.d(rect, view);
                int i19 = rect.top + rect.bottom + ((ViewGroup.MarginLayoutParams) aVar3).topMargin + ((ViewGroup.MarginLayoutParams) aVar3).bottomMargin;
                int i20 = rect.left + rect.right + ((ViewGroup.MarginLayoutParams) aVar3).leftMargin + ((ViewGroup.MarginLayoutParams) aVar3).rightMargin;
                int i21 = aVar3.f484g;
                int i22 = aVar3.f483f;
                if (dVar.f21679f) {
                    int i23 = i15 - i21;
                    i13 = iArr2[i23] - iArr2[i23 - i22];
                } else {
                    i13 = iArr2[i21 + i22] - iArr2[i21];
                }
                if (cVar4.b()) {
                    int iX4 = RecyclerView.o.x(i13, iJ, i20, ((ViewGroup.MarginLayoutParams) aVar3).width, false);
                    int iX5 = RecyclerView.o.x(bVar.f21665c.l(), pivotLayoutManager.f3789m, i19, ((ViewGroup.MarginLayoutParams) aVar3).height, true);
                    iX3 = iX4;
                    iX2 = iX5;
                } else {
                    iX2 = RecyclerView.o.x(i13, iJ, i19, ((ViewGroup.MarginLayoutParams) aVar3).height, false);
                    iX3 = RecyclerView.o.x(bVar.f21665c.l(), pivotLayoutManager.f3788l, i20, ((ViewGroup.MarginLayoutParams) aVar3).width, true);
                }
                int i24 = iJ;
                o(view, aVar3, iX3, iX2, false);
                fVar.b(view);
                int iC = bVar.f21665c.c(view);
                if (dVar.b()) {
                    int layoutPosition = aVar3.f3798a.getLayoutPosition();
                    int i25 = aVar3.f484g;
                    int i26 = aVar3.f483f + i25;
                    bVar2.f22469d = i26 - 1;
                    bVar2.f22470e = Math.max(iC, bVar2.f22470e);
                    for (int i27 = i25; i27 < i26; i27++) {
                        iArr4[i27] = layoutPosition;
                    }
                    bVar2.f22472g = bVar2.f22471f + bVar2.f22470e;
                    if (bVar2.f22468c == -1) {
                        bVar2.f22468c = i25;
                    }
                } else {
                    int layoutPosition2 = aVar3.f3798a.getLayoutPosition();
                    int i28 = aVar3.f484g;
                    int i29 = aVar3.f483f;
                    bVar2.f22468c = i28;
                    bVar2.f22470e = Math.max(iC, bVar2.f22470e);
                    int i30 = i29 + i28;
                    while (i28 < i30) {
                        iArr4[i28] = layoutPosition2;
                        i28++;
                    }
                    bVar2.f22471f = bVar2.f22472g - bVar2.f22470e;
                    if (bVar2.f22469d == -1) {
                        bVar2.f22469d = i30 - 1;
                    }
                }
                i18++;
                aVar = this;
                iJ = i24;
            } else {
                int i31 = bVar2.f22470e;
                eVar.f21691a = i31;
                int i32 = 0;
                while (true) {
                    if (i32 >= i16) {
                        PivotLayoutManager pivotLayoutManager2 = pivotLayoutManager;
                        int[] iArr5 = iArr2;
                        boolean z10 = dVar.f21684l;
                        boolean z11 = dVar.f21674a == 1;
                        int i33 = dVar.j;
                        int i34 = bVar2.f22470e;
                        i iVar = this.f21703d;
                        if (z10) {
                            if (z11) {
                                iVar.f21713d = i33;
                                iVar.f21711b = i33 - i34;
                            } else {
                                iVar.f21711b = i33;
                                iVar.f21713d = i33 + i34;
                            }
                        } else if (z11) {
                            iVar.f21712c = i33;
                            iVar.f21710a = i33 - i34;
                        } else {
                            iVar.f21710a = i33;
                            iVar.f21712c = i33 + i34;
                        }
                        int i35 = 0;
                        boolean z12 = false;
                        while (true) {
                            if (i35 >= i16) {
                                iVar.f21710a = 0;
                                iVar.f21711b = 0;
                                iVar.f21712c = 0;
                                iVar.f21713d = 0;
                                fVar.a();
                                a8.d.j(viewArr, null);
                                eVar.f21692b = z12;
                                return;
                            }
                            View view2 = viewArr[i35];
                            if (view2 == null) {
                                throw new IllegalArgumentException("Required value was null.");
                            }
                            ab.a aVar4 = (ab.a) view2.getLayoutParams();
                            int iD = bVar.f21665c.d(view2);
                            if (dVar.f21684l) {
                                if (dVar.f21679f) {
                                    int iJ2 = iArr5[i15 - aVar4.f484g] - pivotLayoutManager2.J();
                                    iVar.f21712c = iJ2;
                                    iVar.f21710a = iJ2 - iD;
                                } else {
                                    int I = pivotLayoutManager2.I() + iArr5[aVar4.f484g];
                                    iVar.f21710a = I;
                                    iVar.f21712c = I + iD;
                                }
                            } else if (dVar.f21679f) {
                                int iH = iArr5[i15 - aVar4.f484g] - pivotLayoutManager2.H();
                                iVar.f21713d = iH;
                                iVar.f21711b = iH - iD;
                            } else {
                                int iK = pivotLayoutManager2.K() + iArr5[aVar4.f484g];
                                iVar.f21711b = iK;
                                iVar.f21713d = iK + iD;
                            }
                            RecyclerView.o.U(view2, iVar.f21710a, iVar.f21711b, iVar.f21712c, iVar.f21713d);
                            fVar.c(view2);
                            int i36 = DpadRecyclerView.f21113a1;
                            RecyclerView.p pVar = (RecyclerView.p) view2.getLayoutParams();
                            if (pVar.f3798a.isRemoved() || pVar.f3798a.isUpdated()) {
                                z12 = true;
                            }
                            i35++;
                        }
                    } else {
                        View view3 = viewArr[i32];
                        if (view3 == null) {
                            throw new IllegalArgumentException("Required value was null.");
                        }
                        ab.a aVar5 = (ab.a) view3.getLayoutParams();
                        PivotLayoutManager pivotLayoutManager3 = pivotLayoutManager;
                        if (bVar.f21665c.c(view3) != i31) {
                            rect.left = ((RecyclerView.p) view3.getLayoutParams()).f3799b.left;
                            rect.top = ((RecyclerView.p) view3.getLayoutParams()).f3799b.top;
                            rect.right = ((RecyclerView.p) view3.getLayoutParams()).f3799b.right;
                            int i37 = ((RecyclerView.p) view3.getLayoutParams()).f3799b.bottom;
                            rect.bottom = i37;
                            i10 = i31;
                            int i38 = rect.top + i37 + ((ViewGroup.MarginLayoutParams) aVar5).topMargin + ((ViewGroup.MarginLayoutParams) aVar5).bottomMargin;
                            int i39 = rect.left + rect.right + ((ViewGroup.MarginLayoutParams) aVar5).leftMargin + ((ViewGroup.MarginLayoutParams) aVar5).rightMargin;
                            int i40 = aVar5.f484g;
                            int i41 = aVar5.f483f;
                            if (dVar.f21679f) {
                                int i42 = i15 - i40;
                                i11 = iArr2[i42] - iArr2[i42 - i41];
                            } else {
                                i11 = iArr2[i40 + i41] - iArr2[i40];
                            }
                            if (cVar4.b()) {
                                int iX6 = RecyclerView.o.x(i11, 1073741824, i39, ((ViewGroup.MarginLayoutParams) aVar5).width, false);
                                iX = View.MeasureSpec.makeMeasureSpec(i10 - i38, 1073741824);
                                i12 = iX6;
                            } else {
                                int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(i10 - i39, 1073741824);
                                iX = RecyclerView.o.x(i11, 1073741824, i38, ((ViewGroup.MarginLayoutParams) aVar5).height, false);
                                i12 = iMakeMeasureSpec;
                            }
                            o(view3, aVar5, i12, iX, true);
                        } else {
                            i10 = i31;
                            rect = rect;
                            iArr2 = iArr2;
                        }
                        i32++;
                        pivotLayoutManager = pivotLayoutManager3;
                        i31 = i10;
                        rect = rect;
                        iArr2 = iArr2;
                    }
                }
            }
        }
    }

    @Override // db.h
    public final void e(View view, View view2, d dVar, gb.b bVar, RecyclerView.v vVar, RecyclerView.z zVar) {
        db.b bVar2;
        int iF = db.b.f(view);
        v.h hVar = new v.h(0);
        v.h hVar2 = new v.h(0);
        v.h<RecyclerView.d0> hVar3 = bVar.f23462a;
        int iF2 = hVar3.f();
        int i10 = 0;
        while (true) {
            bVar2 = this.f21701b;
            if (i10 >= iF2) {
                break;
            }
            int iD = hVar3.d(i10);
            RecyclerView.d0 d0Var = (RecyclerView.d0) hVar3.g(i10);
            int i11 = ((ab.a) d0Var.itemView.getLayoutParams()).f485h;
            if (i11 != -1) {
                char c10 = (iD < iF) != dVar.f21679f ? (char) 1 : (char) 2;
                int iC = bVar2.f21665c.c(d0Var.itemView);
                if (c10 == 1) {
                    hVar.e(i11, Integer.valueOf(iC));
                } else {
                    hVar2.e(i11, Integer.valueOf(iC));
                }
            }
            i10++;
        }
        int iF3 = hVar.f();
        int iIntValue = 0;
        for (int i12 = 0; i12 < iF3; i12++) {
            hVar.d(i12);
            iIntValue += ((Number) hVar.g(i12)).intValue();
        }
        int iF4 = hVar2.f();
        int iIntValue2 = 0;
        for (int i13 = 0; i13 < iF4; i13++) {
            hVar2.d(i13);
            iIntValue2 += ((Number) hVar2.g(i13)).intValue();
        }
        int i14 = DpadRecyclerView.f21113a1;
        if (iIntValue > 0) {
            int iF5 = db.b.f(view);
            dVar.a();
            dVar.f21674a = 1;
            dVar.f21676c = dVar.f21675b == 1 ? 2 : 1;
            dVar.f21678e = iF5;
            dVar.c();
            dVar.j = bVar2.f21665c.e(view);
            dVar.d(iIntValue);
            bVar.d(dVar);
            b(dVar, bVar, vVar, zVar);
        }
        if (iIntValue2 > 0) {
            int iF6 = db.b.f(view2);
            dVar.a();
            dVar.f21674a = 2;
            dVar.f21676c = dVar.f21675b;
            dVar.f21678e = iF6;
            dVar.c();
            dVar.j = bVar2.f21665c.b(view2);
            dVar.d(iIntValue2);
            bVar.d(dVar);
            b(dVar, bVar, vVar, zVar);
        }
    }

    @Override // db.h
    public final void g(int i10) {
        b bVar = this.f22461o;
        bVar.f22471f += i10;
        bVar.f22472g += i10;
        b bVar2 = this.f22463q;
        bVar2.f22471f += i10;
        bVar2.f22472g += i10;
    }

    @Override // db.h
    public final void h() {
        c cVar = this.f22462p;
        cVar.f22476b.clear();
        cVar.f22477c.clear();
    }

    @Override // db.h
    public final void i(RecyclerView.z zVar) {
        super.i(zVar);
        c cVar = this.f22462p;
        PivotLayoutManager pivotLayoutManager = cVar.f22475a;
        int iW = pivotLayoutManager.w();
        for (int i10 = 0; i10 < iW; i10++) {
            View viewV = pivotLayoutManager.v(i10);
            if (viewV != null) {
                ab.a aVar = (ab.a) viewV.getLayoutParams();
                int layoutPosition = aVar.f3798a.getLayoutPosition();
                cVar.f22476b.put(layoutPosition, aVar.f483f);
                cVar.f22477c.put(layoutPosition, aVar.f484g);
                cVar.f22478d.put(layoutPosition, aVar.f485h);
            }
        }
        int iL = this.f21701b.f21666d.l();
        b bVar = this.f22461o;
        bVar.c(iL);
        this.f22463q.c(bVar.f22467b);
    }

    public final int l(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        boolean z10 = zVar.f3839g;
        db.b bVar = this.f21701b;
        if (!z10) {
            return bVar.h(i10, true);
        }
        int i11 = this.f22462p.f22477c.get(i10, -1);
        if (i11 != -1) {
            return i11;
        }
        int iB = vVar.b(i10);
        if (iB != -1) {
            return bVar.h(iB, false);
        }
        Log.w("DpadRecyclerView", "Cannot find post layout position for pre layout position: " + i10);
        return bVar.h(i10, false);
    }

    public final int m(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        ab.c cVar = this.f21701b.f21664b;
        if (!zVar.f3839g) {
            cVar.f510t.getClass();
            return 1;
        }
        int i11 = this.f22462p.f22476b.get(i10, -1);
        if (i11 != -1) {
            return i11;
        }
        if (vVar.b(i10) != -1) {
            cVar.f510t.getClass();
            return 1;
        }
        Log.w("DpadRecyclerView", "Cannot find post layout position for pre layout position: " + i10);
        cVar.f510t.getClass();
        return 1;
    }

    public final void o(View view, ab.a aVar, int i10, int i11, boolean z10) {
        boolean z11 = this.f21700a.f3785h;
        if (z10) {
            if (z11 && n(view.getMeasuredWidth(), i10, ((ViewGroup.MarginLayoutParams) aVar).width) && n(view.getMeasuredHeight(), i11, ((ViewGroup.MarginLayoutParams) aVar).height)) {
                return;
            }
        } else if (!view.isLayoutRequested() && z11 && n(view.getWidth(), i10, ((ViewGroup.MarginLayoutParams) aVar).width) && n(view.getHeight(), i11, ((ViewGroup.MarginLayoutParams) aVar).height)) {
            return;
        }
        view.measure(i10, i11);
    }
}
