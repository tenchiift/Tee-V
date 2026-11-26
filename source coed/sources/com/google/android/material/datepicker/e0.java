package com.google.android.material.datepicker;

import android.view.View;
import com.google.android.material.button.MaterialButton;
import java.util.Calendar;

/* JADX INFO: loaded from: classes.dex */
public final class e0 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f11681a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ f0 f11682b;

    public e0(f0 f0Var, int i10) {
        this.f11682b = f0Var;
        this.f11681a = i10;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        g<?> gVar = this.f11682b.f11686i;
        Month monthA = Month.a(this.f11681a, gVar.f11688a0.f11654b);
        CalendarConstraints calendarConstraints = gVar.Y;
        Month month = calendarConstraints.f11641b;
        Month month2 = calendarConstraints.f11640a;
        Calendar calendar = monthA.f11653a;
        if (calendar.compareTo(month2.f11653a) < 0) {
            monthA = month2;
        } else if (calendar.compareTo(month.f11653a) > 0) {
            monthA = month;
        }
        gVar.Q(monthA);
        gVar.R(g.d.f11700a);
        MaterialButton materialButton = gVar.f11697j0;
        if (materialButton != null) {
            materialButton.sendAccessibilityEvent(8);
        }
    }
}
