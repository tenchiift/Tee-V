package cb;

import android.view.View;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager;

/* JADX INFO: loaded from: classes3.dex */
public final class b implements g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final db.b f5551a;

    public b(db.b bVar) {
        this.f5551a = bVar;
    }

    @Override // cb.g
    public final View a(DpadRecyclerView dpadRecyclerView, View view, int i10, int i11) {
        db.b bVar = this.f5551a;
        d dVarA = d.a.a(i11, bVar.f21664b.b(), bVar.m());
        if (dVarA != null) {
            d dVar = d.f5557c;
            d dVar2 = d.f5558d;
            if (dVarA == dVar || dVarA == dVar2) {
                int iG = bVar.g(i10);
                PivotLayoutManager pivotLayoutManager = bVar.f21663a;
                int i12 = dVarA == dVar2 ? i10 + 1 : i10 - 1;
                int iG2 = bVar.g(i12);
                while (true) {
                    if (iG2 == iG && i12 >= 0) {
                        View viewR = pivotLayoutManager.r(i12);
                        if (viewR != null && db.b.l(viewR)) {
                            break;
                        }
                        i12 = dVarA == dVar2 ? i12 + 1 : i12 - 1;
                        iG2 = bVar.g(i12);
                    } else {
                        if (iG2 == 0 && iG == 0) {
                            break;
                        }
                        View viewR2 = pivotLayoutManager.r(i12);
                        while (viewR2 != null && !db.b.l(viewR2)) {
                            i12 = dVarA == dVar2 ? i12 + 1 : i12 - 1;
                            viewR2 = pivotLayoutManager.r(i12);
                        }
                        if (viewR2 == null || db.b.l(viewR2)) {
                            return viewR2;
                        }
                    }
                }
            }
        }
        return null;
    }
}
