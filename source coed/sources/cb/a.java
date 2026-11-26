package cb;

import android.view.View;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager;

/* JADX INFO: loaded from: classes3.dex */
public final class a implements g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final db.b f5550a;

    public a(db.b bVar) {
        this.f5550a = bVar;
    }

    @Override // cb.g
    public final View a(DpadRecyclerView dpadRecyclerView, View view, int i10, int i11) {
        int i12;
        db.b bVar = this.f5550a;
        PivotLayoutManager pivotLayoutManager = bVar.f21663a;
        ab.c cVar = bVar.f21664b;
        d dVarA = d.a.a(i11, cVar.b(), bVar.m());
        if (dVarA != null) {
            int spanCount = dpadRecyclerView.getSpanCount();
            d dVar = d.f5557c;
            d dVar2 = d.f5558d;
            if (spanCount == 1) {
                if (dVarA != dVar && dVarA != dVar2 && !bVar.f21671i && bVar.i() && bVar.j()) {
                    int iG = 0;
                    int i13 = (dVarA == d.f5556b || dVarA == dVar2) ^ bVar.m() ? 1 : -1;
                    int i14 = i10 + i13;
                    if (i14 != pivotLayoutManager.G()) {
                        iG = i14 == -1 ? pivotLayoutManager.G() - 1 : i14;
                    }
                    while (iG != i10) {
                        View viewR = pivotLayoutManager.r(iG);
                        if (viewR != null && db.b.l(viewR)) {
                            return viewR;
                        }
                        iG += i13;
                    }
                }
            } else if (dVarA == dVar || dVarA == dVar2) {
                int iH = bVar.h(i10, true);
                cVar.f510t.getClass();
                if (1 != cVar.f493b) {
                    int iG2 = bVar.g(i10);
                    int i15 = dVarA == dVar2 ? i10 + 1 : i10 - 1;
                    int iG3 = bVar.g(i15);
                    int iH2 = bVar.h(i10, true);
                    cVar.f510t.getClass();
                    while (true) {
                        if (iG3 != iG2 || i15 < 0) {
                            break;
                        }
                        View viewR2 = pivotLayoutManager.r(i15);
                        if (viewR2 == null || !db.b.l(viewR2)) {
                            i15 = dVarA == dVar2 ? i15 + 1 : i15 - 1;
                            iG3 = bVar.g(i15);
                        }
                    }
                    if (dVarA != dVar2) {
                        i12 = (cVar.f493b + i10) - 1;
                        while (i12 >= i10 + 1) {
                            int iH3 = bVar.h(i12, true);
                            cVar.f510t.getClass();
                            int iG4 = bVar.g(i12);
                            View viewR3 = pivotLayoutManager.r(i12);
                            if (iG4 == iG2 && iH3 != iH2 && viewR3 != null && db.b.l(viewR3)) {
                                break;
                            }
                            i12--;
                        }
                    } else {
                        i12 = (i10 - cVar.f493b) + 1;
                        while (i12 <= i10 - 1) {
                            int iG5 = bVar.g(i12);
                            int iH4 = bVar.h(i12, true);
                            View viewR4 = pivotLayoutManager.r(i12);
                            if (iG5 == iG2 && iH4 != iH && viewR4 != null && db.b.l(viewR4)) {
                                break;
                            }
                            i12++;
                        }
                    }
                    View viewR5 = pivotLayoutManager.r(i12);
                    if (viewR5 == null || db.b.l(viewR5)) {
                        return viewR5;
                    }
                }
            }
        }
        return null;
    }
}
