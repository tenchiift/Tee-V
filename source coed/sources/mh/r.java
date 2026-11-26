package mh;

import android.view.View;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: loaded from: classes4.dex */
public final class r implements View.OnLayoutChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p f28502a;

    public r(p pVar) {
        this.f28502a = pVar;
    }

    @Override // android.view.View.OnLayoutChangeListener
    public final void onLayoutChange(View view, int i10, int i11, int i12, int i13, int i14, int i15, int i16, int i17) {
        view.removeOnLayoutChangeListener(this);
        RecyclerView recyclerView = (RecyclerView) view;
        ((GridLayoutManager) recyclerView.getLayoutManager()).E1(Math.max(1, recyclerView.getWidth() / this.f28502a.f28486g));
    }
}
