package hb;

import android.util.DisplayMetrics;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.o;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;

/* JADX INFO: loaded from: classes3.dex */
public class a extends o {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final db.b f23940q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f23941r;

    public a(RecyclerView recyclerView, db.b bVar) {
        super(recyclerView.getContext());
        this.f23940q = bVar;
    }

    @Override // androidx.recyclerview.widget.o
    public float j(DisplayMetrics displayMetrics) {
        return super.j(displayMetrics) * this.f23940q.f21664b.u;
    }

    @Override // androidx.recyclerview.widget.o
    public final int l(int i10) {
        int iL = super.l(i10);
        int iL2 = this.f23940q.f21665c.l();
        return iL2 > 0 ? Math.max(iL, (i10 * 30) / iL2) : iL;
    }

    public final void m() {
        this.f23941r = true;
        DpadRecyclerView dpadRecyclerView = this.f23940q.f21672k;
        if (dpadRecyclerView != null) {
            dpadRecyclerView.postOnAnimation(new com.applovin.impl.mediation.ads.c(3, this, dpadRecyclerView));
        }
    }
}
