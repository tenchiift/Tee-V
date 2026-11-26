package db;

import android.util.SparseIntArray;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.t;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager;

/* JADX INFO: loaded from: classes3.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PivotLayoutManager f21663a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ab.c f21664b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public t f21665c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public t f21666d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f21667e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f21668f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f21669g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f21670h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f21671i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public DpadRecyclerView f21672k;

    public b(PivotLayoutManager pivotLayoutManager, ab.c cVar) {
        this.f21663a = pivotLayoutManager;
        this.f21664b = cVar;
        this.f21665c = t.a(pivotLayoutManager, cVar.f492a);
        this.f21666d = t.a(pivotLayoutManager, !cVar.b() ? 1 : 0);
    }

    public static int b(View view) {
        return ((ab.a) view.getLayoutParams()).f3798a.getAbsoluteAdapterPosition();
    }

    public static int f(View view) {
        return ((ab.a) view.getLayoutParams()).f3798a.getLayoutPosition();
    }

    public static boolean l(View view) {
        if (view.getVisibility() == 0) {
            return view.isFocusable() || view.hasFocusable();
        }
        return false;
    }

    public final int a(int i10, int i11) {
        int i12 = i10 < i11 ? 1 : -1;
        int iK = this.f21665c.k();
        int iG = this.f21665c.g();
        while (i10 != i11) {
            View viewV = this.f21663a.v(i10);
            if (viewV != null) {
                int iE = this.f21665c.e(viewV);
                int iB = this.f21665c.b(viewV);
                boolean z10 = false;
                boolean z11 = iE >= iK && iB <= iG;
                boolean z12 = iB >= iK && iE <= iK;
                if (iE <= iG && iB >= iG) {
                    z10 = true;
                }
                if (z11 || z10 || z12) {
                    return f(viewV);
                }
                i10 += i12;
            }
        }
        return -1;
    }

    public final View c() {
        PivotLayoutManager pivotLayoutManager = this.f21663a;
        return pivotLayoutManager.v(pivotLayoutManager.w() - 1);
    }

    public final View d() {
        return this.f21663a.v(0);
    }

    public final RecyclerView.d0 e(View view) {
        View viewE;
        DpadRecyclerView dpadRecyclerView = this.f21672k;
        if (dpadRecyclerView == null || (viewE = dpadRecyclerView.E(view)) == null) {
            return null;
        }
        return dpadRecyclerView.N(viewE);
    }

    public final int g(int i10) {
        ab.c cVar = this.f21664b;
        za.h hVar = cVar.f510t;
        int i11 = cVar.f493b;
        SparseIntArray sparseIntArray = hVar.f37412b;
        if (!hVar.f37414d) {
            return hVar.b(i10, i11);
        }
        int i12 = sparseIntArray.get(i10, -1);
        if (i12 != -1) {
            return i12;
        }
        int iB = hVar.b(i10, i11);
        sparseIntArray.put(i10, iB);
        return iB;
    }

    public final int h(int i10, boolean z10) {
        ab.c cVar = this.f21664b;
        return z10 ? cVar.f510t.a(i10, cVar.f493b) : cVar.f510t.c(i10, cVar.f493b);
    }

    public final boolean i() {
        if (this.f21663a.G() == 0) {
            return true;
        }
        DpadRecyclerView dpadRecyclerView = this.f21672k;
        return (dpadRecyclerView != null ? dpadRecyclerView.I(0) : null) != null;
    }

    public final boolean j() {
        int iG = this.f21663a.G();
        if (iG != 0) {
            DpadRecyclerView dpadRecyclerView = this.f21672k;
            if ((dpadRecyclerView != null ? dpadRecyclerView.I(iG - 1) : null) == null) {
                return false;
            }
        }
        return true;
    }

    public final boolean k(int i10) {
        RecyclerView.d0 d0VarI;
        View view;
        DpadRecyclerView dpadRecyclerView = this.f21672k;
        return dpadRecyclerView != null && (d0VarI = dpadRecyclerView.I(i10)) != null && (view = d0VarI.itemView) != null && view.getLeft() >= 0 && view.getRight() <= dpadRecyclerView.getWidth() && view.getTop() >= 0 && view.getBottom() <= dpadRecyclerView.getHeight();
    }

    public final boolean m() {
        ab.c cVar = this.f21664b;
        if (cVar.b() || this.f21663a.f3779b.getLayoutDirection() != 1) {
            return cVar.j;
        }
        return !cVar.j;
    }
}
