package com.google.android.material.datepicker;

import android.view.View;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class l implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ g f11709a;

    public l(g gVar) {
        this.f11709a = gVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        g gVar = this.f11709a;
        g.d dVar = gVar.f11689b0;
        g.d dVar2 = g.d.f11700a;
        g.d dVar3 = g.d.f11701b;
        if (dVar == dVar3) {
            gVar.R(dVar2);
            gVar.f11692e0.announceForAccessibility(gVar.m().getString(R.string.mtrl_picker_toggled_to_day_selection));
        } else if (dVar == dVar2) {
            gVar.R(dVar3);
            gVar.f11691d0.announceForAccessibility(gVar.m().getString(R.string.mtrl_picker_toggled_to_year_selection));
        }
    }
}
