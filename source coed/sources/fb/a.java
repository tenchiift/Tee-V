package fb;

import android.view.Gravity;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager;
import db.b;
import db.d;
import db.e;
import db.f;
import db.h;
import db.i;
import db.j;
import gb.c;

/* JADX INFO: loaded from: classes3.dex */
public final class a extends h {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final f f22806l;

    public a(PivotLayoutManager pivotLayoutManager, b bVar, bb.b bVar2, f fVar) {
        super(pivotLayoutManager, bVar, bVar2);
        this.f22806l = fVar;
    }

    @Override // db.h
    public final View c(int i10, d dVar, c cVar, RecyclerView.v vVar, RecyclerView.z zVar) {
        View viewD = vVar.d(i10);
        PivotLayoutManager pivotLayoutManager = this.f21700a;
        pivotLayoutManager.b(viewD, -1, false);
        pivotLayoutManager.V(viewD);
        int measuredHeight = dVar.f21684l ? viewD.getMeasuredHeight() : viewD.getMeasuredWidth();
        bb.b bVar = this.f21702c;
        bVar.f(viewD);
        int iA = bVar.f4589e.a(bVar.f4588d) - ((ab.a) viewD.getLayoutParams()).f482e;
        int i11 = measuredHeight + iA;
        int i12 = iA - (dVar.f21684l ? ((RecyclerView.p) viewD.getLayoutParams()).f3799b.top : ((RecyclerView.p) viewD.getLayoutParams()).f3799b.left);
        int i13 = i11 + (dVar.f21684l ? ((RecyclerView.p) viewD.getLayoutParams()).f3799b.bottom : ((RecyclerView.p) viewD.getLayoutParams()).f3799b.right);
        boolean z10 = dVar.f21684l;
        i iVar = this.f21703d;
        if (z10) {
            iVar.f21711b = i12;
            iVar.f21713d = i13;
            l(viewD, iVar, dVar);
        } else {
            iVar.f21710a = i12;
            iVar.f21712c = i13;
            m(viewD, iVar, dVar);
        }
        f fVar = this.f22806l;
        fVar.b(viewD);
        RecyclerView.o.U(viewD, iVar.f21710a, iVar.f21711b, iVar.f21712c, iVar.f21713d);
        int i14 = DpadRecyclerView.f21113a1;
        iVar.f21710a = 0;
        iVar.f21711b = 0;
        iVar.f21712c = 0;
        iVar.f21713d = 0;
        fVar.c(viewD);
        dVar.a();
        dVar.f21674a = 1;
        dVar.f21676c = dVar.f21675b == 1 ? 2 : 1;
        dVar.f21678e = i10;
        dVar.c();
        b bVar2 = this.f21701b;
        int iE = bVar2.f21665c.e(viewD);
        dVar.j = iE;
        dVar.d(Math.max(0, iE - bVar2.f21665c.k()));
        b(dVar, cVar, vVar, zVar);
        dVar.a();
        dVar.f21674a = 2;
        dVar.f21676c = dVar.f21675b;
        dVar.f21678e = i10;
        dVar.c();
        dVar.j = bVar2.f21665c.b(viewD);
        dVar.d(Math.max(0, bVar2.f21665c.g() - dVar.j));
        b(dVar, cVar, vVar, zVar);
        return viewD;
    }

    @Override // db.h
    public final void d(d dVar, c cVar, RecyclerView.v vVar, RecyclerView.z zVar, e eVar) {
        int iC;
        View viewA = cVar.a(dVar);
        a(viewA, dVar);
        f fVar = this.f22806l;
        fVar.b(viewA);
        this.f21700a.V(viewA);
        boolean zB = dVar.b();
        b bVar = this.f21701b;
        i iVar = this.f21703d;
        if (zB) {
            iC = bVar.f21665c.c(viewA);
            if (dVar.f21684l) {
                l(viewA, iVar, dVar);
                int i10 = dVar.j;
                iVar.f21711b = i10;
                iVar.f21713d = i10 + iC;
            } else {
                m(viewA, iVar, dVar);
                int i11 = dVar.j;
                iVar.f21710a = i11;
                iVar.f21712c = i11 + iC;
            }
        } else {
            iC = bVar.f21665c.c(viewA);
            if (dVar.f21684l) {
                l(viewA, iVar, dVar);
                int i12 = dVar.j;
                iVar.f21713d = i12;
                iVar.f21711b = i12 - iC;
            } else {
                m(viewA, iVar, dVar);
                int i13 = dVar.j;
                iVar.f21712c = i13;
                iVar.f21710a = i13 - iC;
            }
        }
        eVar.f21691a = iC;
        int i14 = DpadRecyclerView.f21113a1;
        RecyclerView.p pVar = (RecyclerView.p) viewA.getLayoutParams();
        if (pVar.f3798a.isRemoved() || pVar.f3798a.isUpdated()) {
            eVar.f21692b = true;
        }
        RecyclerView.o.U(viewA, iVar.f21710a, iVar.f21711b, iVar.f21712c, iVar.f21713d);
        iVar.f21710a = 0;
        iVar.f21711b = 0;
        iVar.f21712c = 0;
        iVar.f21713d = 0;
        fVar.c(viewA);
        fVar.a();
    }

    @Override // db.h
    public final void e(View view, View view2, d dVar, gb.b bVar, RecyclerView.v vVar, RecyclerView.z zVar) {
        b bVar2;
        int iF = b.f(view);
        v.h<RecyclerView.d0> hVar = bVar.f23462a;
        int iF2 = hVar.f();
        int i10 = 0;
        int iC = 0;
        int iC2 = 0;
        while (true) {
            bVar2 = this.f21701b;
            if (i10 >= iF2) {
                break;
            }
            int iD = hVar.d(i10);
            RecyclerView.d0 d0Var = (RecyclerView.d0) hVar.g(i10);
            if ((iD >= iF ? 0 : 1) != dVar.f21679f) {
                iC += bVar2.f21665c.c(d0Var.itemView);
            } else {
                iC2 += bVar2.f21665c.c(d0Var.itemView);
            }
            i10++;
        }
        int i11 = DpadRecyclerView.f21113a1;
        if (iC > 0) {
            int iF3 = b.f(view);
            dVar.a();
            dVar.f21674a = 1;
            dVar.f21676c = dVar.f21675b == 1 ? 2 : 1;
            dVar.f21678e = iF3;
            dVar.c();
            dVar.f21680g = false;
            dVar.j = bVar2.f21665c.e(view);
            dVar.d(iC);
            bVar.d(dVar);
            b(dVar, bVar, vVar, zVar);
        }
        if (iC2 > 0) {
            int iF4 = b.f(view2);
            dVar.a();
            dVar.f21674a = 2;
            dVar.f21676c = dVar.f21675b;
            dVar.f21678e = iF4;
            dVar.c();
            dVar.f21680g = false;
            dVar.j = bVar2.f21665c.b(view2);
            dVar.d(iC2);
            bVar.d(dVar);
            b(dVar, bVar, vVar, zVar);
        }
    }

    @Override // db.h
    public final boolean f(View view, d dVar, c cVar, RecyclerView.v vVar, RecyclerView.z zVar) {
        int iF;
        View viewD;
        int iF2;
        b bVar = this.f21701b;
        View viewC = bVar.c();
        if (viewC == null || (iF = b.f(viewC)) == -1 || (viewD = bVar.d()) == null || (iF2 = b.f(viewD)) == -1) {
            return false;
        }
        int iMax = Math.max(0, bVar.f21665c.e(view));
        int iC = bVar.f21665c.c(view) + Math.max(0, bVar.f21665c.g() - bVar.f21665c.b(view));
        int iC2 = bVar.f21665c.c(view) + iMax;
        int iC3 = bVar.f21665c.c(view) + bVar.f21665c.l();
        dVar.f21680g = true;
        dVar.a();
        dVar.f21674a = 2;
        dVar.f21676c = dVar.f21675b;
        dVar.f21678e = iF;
        dVar.c();
        dVar.j = bVar.f21665c.b(viewC);
        dVar.d(iC2);
        b(dVar, cVar, vVar, zVar);
        int i10 = dVar.j;
        j jVar = this.f21704e;
        jVar.c(vVar, dVar);
        dVar.a();
        dVar.f21674a = 1;
        dVar.f21676c = dVar.f21675b == 1 ? 2 : 1;
        dVar.f21678e = iF2;
        dVar.c();
        dVar.j = bVar.f21665c.e(viewD);
        dVar.d(iC);
        b(dVar, cVar, vVar, zVar);
        int i11 = dVar.j;
        jVar.d(vVar, dVar);
        dVar.f21680g = false;
        if (i10 - i11 < iC3) {
            dVar.f21678e = iF;
            dVar.c();
            return false;
        }
        dVar.f21689q = true;
        dVar.a();
        dVar.f21674a = 2;
        dVar.f21676c = dVar.f21675b;
        dVar.f21678e = iF;
        dVar.c();
        dVar.j = bVar.f21665c.b(viewC);
        dVar.d(Math.max(0, bVar.f21665c.g() - bVar.f21665c.b(viewC)));
        b(dVar, cVar, vVar, zVar);
        dVar.a();
        dVar.f21674a = 1;
        dVar.f21676c = dVar.f21675b == 1 ? 2 : 1;
        dVar.f21678e = iF2;
        dVar.c();
        dVar.j = bVar.f21665c.e(viewD);
        dVar.d(Math.max(0, bVar.f21665c.e(viewD) - bVar.f21665c.k()));
        b(dVar, cVar, vVar, zVar);
        return true;
    }

    public final void l(View view, i iVar, d dVar) {
        int absoluteGravity = dVar.f21679f ? Gravity.getAbsoluteGravity(dVar.f21683k & 8388615, 1) : dVar.f21683k & 7;
        b bVar = this.f21701b;
        PivotLayoutManager pivotLayoutManager = this.f21700a;
        if (absoluteGravity != 1) {
            if (absoluteGravity == 5) {
                int iD = bVar.f21665c.d(view);
                int iJ = pivotLayoutManager.f3790n - pivotLayoutManager.J();
                iVar.f21712c = iJ;
                iVar.f21710a = iJ - iD;
                return;
            }
            if (absoluteGravity != 17) {
                int I = pivotLayoutManager.I();
                iVar.f21710a = I;
                iVar.f21712c = bVar.f21665c.d(view) + I;
                return;
            }
        }
        int iD2 = bVar.f21665c.d(view);
        int i10 = (pivotLayoutManager.f3790n / 2) - (iD2 / 2);
        iVar.f21710a = i10;
        iVar.f21712c = i10 + iD2;
    }

    public final void m(View view, i iVar, d dVar) {
        int i10 = dVar.f21683k & 112;
        b bVar = this.f21701b;
        PivotLayoutManager pivotLayoutManager = this.f21700a;
        if (i10 == 16 || i10 == 17) {
            int iD = bVar.f21665c.d(view);
            int i11 = (pivotLayoutManager.f3791o / 2) - (iD / 2);
            iVar.f21711b = i11;
            iVar.f21713d = i11 + iD;
            return;
        }
        if (i10 != 80) {
            int iK = pivotLayoutManager.K();
            iVar.f21711b = iK;
            iVar.f21713d = bVar.f21665c.d(view) + iK;
        } else {
            int iD2 = bVar.f21665c.d(view);
            int iH = pivotLayoutManager.f3791o - pivotLayoutManager.H();
            iVar.f21713d = iH;
            iVar.f21711b = iH - iD2;
        }
    }
}
