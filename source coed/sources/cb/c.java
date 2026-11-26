package cb;

import android.view.FocusFinder;
import android.view.View;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager;

/* JADX INFO: loaded from: classes3.dex */
public final class c implements g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final db.b f5552a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ab.c f5553b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final FocusFinder f5554c;

    public c(db.b bVar, ab.c cVar) {
        FocusFinder focusFinder = FocusFinder.getInstance();
        this.f5552a = bVar;
        this.f5553b = cVar;
        this.f5554c = focusFinder;
    }

    @Override // cb.g
    public final View a(DpadRecyclerView dpadRecyclerView, View view, int i10, int i11) {
        d dVarA;
        d dVar;
        ab.c cVar = this.f5553b;
        boolean zB = cVar.b();
        db.b bVar = this.f5552a;
        View viewFindNextFocus = this.f5554c.findNextFocus(dpadRecyclerView, view, d.a.b(i11, zB, bVar.m()));
        if (viewFindNextFocus != null) {
            if (bVar.e(viewFindNextFocus) != bVar.e(view) || viewFindNextFocus == view) {
                int i12 = 1;
                if (cVar.f493b == 1 && (dVarA = d.a.a(i11, cVar.b(), cVar.j)) != null) {
                    boolean z10 = bVar.f21671i;
                    d dVar2 = d.f5556b;
                    if (!z10 || (dVarA != d.f5555a && dVarA != dVar2)) {
                        if (dVarA != d.f5557c && dVarA != (dVar = d.f5558d)) {
                            if (dVarA != dVar2 && dVarA != dVar) {
                                i12 = -1;
                            }
                            int i13 = i10 + i12;
                            if (i13 >= 0) {
                                PivotLayoutManager pivotLayoutManager = bVar.f21663a;
                                if (i13 != pivotLayoutManager.G()) {
                                    while (i13 >= 0 && i13 < pivotLayoutManager.G()) {
                                        View viewR = pivotLayoutManager.r(i13);
                                        if (viewR == null) {
                                            break;
                                        }
                                        if (db.b.l(viewR)) {
                                            return viewR;
                                        }
                                        i13 += i12;
                                    }
                                }
                            }
                        }
                    }
                }
            }
            return viewFindNextFocus;
        }
        return null;
    }
}
