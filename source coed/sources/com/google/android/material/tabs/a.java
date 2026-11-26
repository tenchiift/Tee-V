package com.google.android.material.tabs;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class a implements View.OnLayoutChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ View f12088a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ TabLayout.TabView f12089b;

    public a(TabLayout.TabView tabView, View view) {
        this.f12089b = tabView;
        this.f12088a = view;
    }

    @Override // android.view.View.OnLayoutChangeListener
    public final void onLayoutChange(View view, int i10, int i11, int i12, int i13, int i14, int i15, int i16, int i17) {
        View view2 = this.f12088a;
        if (view2.getVisibility() == 0) {
            int i18 = TabLayout.TabView.f12076i;
            this.f12089b.c(view2);
        }
    }
}
