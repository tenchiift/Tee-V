package mh;

import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: loaded from: classes4.dex */
public final class m extends RecyclerView.n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p<Object> f28477a;

    public m(p<Object> pVar) {
        this.f28477a = pVar;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.n
    public final void c(Rect rect, View view, RecyclerView recyclerView, RecyclerView.z zVar) {
        int i10 = this.f28477a.f28483d / 2;
        rect.set(i10, i10, i10, i10);
    }
}
