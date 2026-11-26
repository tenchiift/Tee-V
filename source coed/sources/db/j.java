package db;

import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager;

/* JADX INFO: loaded from: classes3.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PivotLayoutManager f21714a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f21715b;

    public j(PivotLayoutManager pivotLayoutManager, b bVar) {
        this.f21714a = pivotLayoutManager;
        this.f21715b = bVar;
    }

    public final void a(RecyclerView.v vVar, int i10, int i11) {
        if (i10 == i11) {
            return;
        }
        PivotLayoutManager pivotLayoutManager = this.f21714a;
        b bVar = this.f21715b;
        if (i11 > i10) {
            int i12 = i11 - 1;
            if (i10 > i12) {
                return;
            }
            while (true) {
                View viewV = bVar.f21663a.v(i12);
                if (viewV != null) {
                    pivotLayoutManager.x0(viewV, vVar);
                }
                if (i12 == i10) {
                    return;
                } else {
                    i12--;
                }
            }
        } else {
            int i13 = i11 + 1;
            if (i13 > i10) {
                return;
            }
            while (true) {
                View viewV2 = bVar.f21663a.v(i10);
                if (viewV2 != null) {
                    pivotLayoutManager.x0(viewV2, vVar);
                }
                if (i10 == i13) {
                    return;
                } else {
                    i10--;
                }
            }
        }
    }

    public final void b(RecyclerView.v vVar, d dVar) {
        if (!dVar.f21680g || dVar.f21685m) {
            return;
        }
        if (dVar.f21674a == 1) {
            c(vVar, dVar);
        } else {
            d(vVar, dVar);
        }
    }

    public final void c(RecyclerView.v vVar, d dVar) {
        b bVar = this.f21715b;
        int iF = bVar.f21665c.f() + dVar.f21682i;
        PivotLayoutManager pivotLayoutManager = bVar.f21663a;
        int iW = pivotLayoutManager.w() - 1;
        for (int i10 = iW; -1 < i10; i10--) {
            View viewV = pivotLayoutManager.v(i10);
            if (viewV != null && (bVar.f21665c.e(viewV) < iF || bVar.f21665c.n(viewV) < iF)) {
                a(vVar, iW, i10);
                return;
            }
        }
    }

    public final void d(RecyclerView.v vVar, d dVar) {
        int i10 = -dVar.f21681h;
        b bVar = this.f21715b;
        PivotLayoutManager pivotLayoutManager = bVar.f21663a;
        int iW = pivotLayoutManager.w();
        for (int i11 = 0; i11 < iW; i11++) {
            View viewV = pivotLayoutManager.v(i11);
            if (viewV != null && (bVar.f21665c.b(viewV) > i10 || bVar.f21665c.m(viewV) > i10)) {
                a(vVar, 0, i11);
                return;
            }
        }
    }
}
