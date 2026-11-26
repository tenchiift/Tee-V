package com.google.android.material.datepicker;

import android.view.View;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import java.util.Calendar;

/* JADX INFO: loaded from: classes.dex */
public final class m implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ x f11710a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ g f11711b;

    public m(g gVar, x xVar) {
        this.f11711b = gVar;
        this.f11710a = xVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        g gVar = this.f11711b;
        LinearLayoutManager linearLayoutManager = (LinearLayoutManager) gVar.f11692e0.getLayoutManager();
        View viewB1 = linearLayoutManager.b1(0, linearLayoutManager.w(), false);
        int iL = viewB1 == null ? -1 : RecyclerView.o.L(viewB1);
        Calendar calendarC = d0.c(this.f11710a.f11749i.f11640a.f11653a);
        calendarC.add(2, iL + 1);
        gVar.Q(new Month(calendarC));
    }
}
