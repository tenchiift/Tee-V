package mh;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class t extends RecyclerView.f {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final b<VH, T> f28506i;
    public final ArrayList j;

    public t(b bVar, ArrayList arrayList) {
        this.f28506i = bVar;
        this.j = arrayList;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public final int getItemCount() {
        return this.j.size();
    }

    /* JADX WARN: Incorrect types in method signature: (TVH;I)V */
    @Override // androidx.recyclerview.widget.RecyclerView.f
    public final void onBindViewHolder(RecyclerView.d0 d0Var, int i10) {
        this.f28506i.a(d0Var, this.j.get(i10));
    }

    /* JADX WARN: Incorrect return type in method signature: (Landroid/view/ViewGroup;I)TVH; */
    @Override // androidx.recyclerview.widget.RecyclerView.f
    public final RecyclerView.d0 onCreateViewHolder(ViewGroup viewGroup, int i10) {
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(viewGroup.getContext());
        b<VH, T> bVar = this.f28506i;
        View viewInflate = layoutInflaterFrom.inflate(bVar.b(), viewGroup, false);
        viewInflate.setFocusable(true);
        viewInflate.setFocusableInTouchMode(true);
        viewInflate.setClickable(true);
        return bVar.c(viewInflate);
    }

    /* JADX WARN: Incorrect types in method signature: (TVH;)V */
    @Override // androidx.recyclerview.widget.RecyclerView.f
    public final void onViewRecycled(RecyclerView.d0 d0Var) {
        this.f28506i.d(d0Var);
    }
}
