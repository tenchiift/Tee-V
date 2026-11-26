package com.google.android.material.datepicker;

import android.view.View;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.button.MaterialButton;
import java.util.Calendar;

/* JADX INFO: loaded from: classes.dex */
public final class k extends RecyclerView.t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ x f11707a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ g f11708b;

    public k(g gVar, x xVar) {
        this.f11708b = gVar;
        this.f11707a = xVar;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.t
    public final void b(RecyclerView recyclerView, int i10, int i11) {
        int iZ0;
        CalendarConstraints calendarConstraints = this.f11707a.f11749i;
        g gVar = this.f11708b;
        if (i10 < 0) {
            LinearLayoutManager linearLayoutManager = (LinearLayoutManager) gVar.f11692e0.getLayoutManager();
            View viewB1 = linearLayoutManager.b1(0, linearLayoutManager.w(), false);
            iZ0 = viewB1 == null ? -1 : RecyclerView.o.L(viewB1);
        } else {
            iZ0 = ((LinearLayoutManager) gVar.f11692e0.getLayoutManager()).Z0();
        }
        Calendar calendarC = d0.c(calendarConstraints.f11640a.f11653a);
        calendarC.add(2, iZ0);
        Month month = new Month(calendarC);
        gVar.f11688a0 = month;
        MaterialButton materialButton = gVar.f11697j0;
        Calendar calendarC2 = d0.c(calendarConstraints.f11640a.f11653a);
        calendarC2.add(2, iZ0);
        materialButton.setText(new Month(calendarC2).e());
        gVar.S(calendarConstraints.f11640a.f(month));
    }
}
