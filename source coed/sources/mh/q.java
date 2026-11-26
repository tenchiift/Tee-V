package mh;

import android.view.View;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;

/* JADX INFO: loaded from: classes4.dex */
public final class q implements View.OnLayoutChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p f28501a;

    public q(p pVar) {
        this.f28501a = pVar;
    }

    @Override // android.view.View.OnLayoutChangeListener
    public final void onLayoutChange(View view, int i10, int i11, int i12, int i13, int i14, int i15, int i16, int i17) {
        view.removeOnLayoutChangeListener(this);
        ((DpadRecyclerView) view).setSpanCount(Math.max(1, view.getWidth() / this.f28501a.f28486g));
    }
}
