package com.google.android.material.datepicker;

import android.view.View;
import androidx.recyclerview.widget.LinearLayoutManager;
import java.util.Calendar;

/* JADX INFO: loaded from: classes.dex */
public final class e implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ x f11679a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ g f11680b;

    public e(g gVar, x xVar) {
        this.f11680b = gVar;
        this.f11679a = xVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        g gVar = this.f11680b;
        int iZ0 = ((LinearLayoutManager) gVar.f11692e0.getLayoutManager()).Z0() - 1;
        Calendar calendarC = d0.c(this.f11679a.f11749i.f11640a.f11653a);
        calendarC.add(2, iZ0);
        gVar.Q(new Month(calendarC));
    }
}
