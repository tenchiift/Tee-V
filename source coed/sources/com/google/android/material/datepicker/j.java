package com.google.android.material.datepicker;

import android.view.View;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class j extends t0.a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ g f11706d;

    public j(g gVar) {
        this.f11706d = gVar;
    }

    @Override // t0.a
    public final void d(View view, u0.b bVar) {
        this.f33862a.onInitializeAccessibilityNodeInfo(view, bVar.f34539a);
        g gVar = this.f11706d;
        bVar.b(new u0.b.a(16, gVar.f11696i0.getVisibility() == 0 ? gVar.m().getString(R.string.mtrl_picker_toggle_to_year_selection) : gVar.m().getString(R.string.mtrl_picker_toggle_to_day_selection)));
    }
}
