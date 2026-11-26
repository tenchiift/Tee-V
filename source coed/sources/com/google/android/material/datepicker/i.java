package com.google.android.material.datepicker;

import android.graphics.Canvas;
import android.view.View;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import java.util.Calendar;

/* JADX INFO: loaded from: classes.dex */
public final class i extends RecyclerView.n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Calendar f11703a = d0.e(null);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Calendar f11704b = d0.e(null);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ g f11705c;

    public i(g gVar) {
        this.f11705c = gVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.recyclerview.widget.RecyclerView.n
    public final void d(Canvas canvas, RecyclerView recyclerView) {
        if ((recyclerView.getAdapter() instanceof f0) && (recyclerView.getLayoutManager() instanceof GridLayoutManager)) {
            f0 f0Var = (f0) recyclerView.getAdapter();
            GridLayoutManager gridLayoutManager = (GridLayoutManager) recyclerView.getLayoutManager();
            g gVar = this.f11705c;
            for (s0.c<Long, Long> cVar : gVar.X.x()) {
                F f10 = cVar.f32332a;
                S s10 = cVar.f32333b;
                if (f10 != 0 && s10 != 0) {
                    long jLongValue = ((Long) f10).longValue();
                    Calendar calendar = this.f11703a;
                    calendar.setTimeInMillis(jLongValue);
                    long jLongValue2 = ((Long) s10).longValue();
                    Calendar calendar2 = this.f11704b;
                    calendar2.setTimeInMillis(jLongValue2);
                    int i10 = calendar.get(1) - f0Var.f11686i.Y.f11640a.f11655c;
                    int i11 = calendar2.get(1) - f0Var.f11686i.Y.f11640a.f11655c;
                    View viewR = gridLayoutManager.r(i10);
                    View viewR2 = gridLayoutManager.r(i11);
                    int i12 = gridLayoutManager.F;
                    int i13 = i10 / i12;
                    int i14 = i11 / i12;
                    for (int i15 = i13; i15 <= i14; i15++) {
                        View viewR3 = gridLayoutManager.r(gridLayoutManager.F * i15);
                        if (viewR3 != null) {
                            int top = viewR3.getTop() + gVar.f11690c0.f11669d.f11660a.top;
                            int bottom = viewR3.getBottom() - gVar.f11690c0.f11669d.f11660a.bottom;
                            canvas.drawRect((i15 != i13 || viewR == null) ? 0 : (viewR.getWidth() / 2) + viewR.getLeft(), top, (i15 != i14 || viewR2 == null) ? recyclerView.getWidth() : (viewR2.getWidth() / 2) + viewR2.getLeft(), bottom, gVar.f11690c0.f11673h);
                        }
                    }
                }
            }
        }
    }
}
