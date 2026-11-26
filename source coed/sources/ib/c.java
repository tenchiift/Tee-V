package ib;

import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;

/* JADX INFO: loaded from: classes3.dex */
public abstract class c extends RecyclerView.n {
    @Override // androidx.recyclerview.widget.RecyclerView.n
    public final void c(Rect rect, View view, RecyclerView recyclerView, RecyclerView.z zVar) {
        int layoutPosition = ((RecyclerView.p) view.getLayoutParams()).f3798a.getLayoutPosition();
        recyclerView.N(view);
        zVar.getClass();
        f(rect, view, layoutPosition, (DpadRecyclerView) recyclerView, zVar);
    }

    public abstract void f(Rect rect, View view, int i10, DpadRecyclerView dpadRecyclerView, RecyclerView.z zVar);
}
