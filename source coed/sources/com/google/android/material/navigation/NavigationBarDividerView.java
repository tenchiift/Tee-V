package com.google.android.material.navigation;

import android.graphics.drawable.Drawable;
import android.widget.FrameLayout;
import androidx.appcompat.view.menu.j;
import androidx.appcompat.view.menu.n;

/* JADX INFO: loaded from: classes.dex */
public class NavigationBarDividerView extends FrameLayout implements n.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f11837a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f11838b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f11839c;

    public final void a() {
        setVisibility((!this.f11839c || (!this.f11837a && this.f11838b)) ? 8 : 0);
    }

    @Override // androidx.appcompat.view.menu.n.a
    public final void c(j jVar) {
        a();
    }

    @Override // androidx.appcompat.view.menu.n.a
    public j getItemData() {
        return null;
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        super.onLayout(z10, i10, i11, i12, i13);
    }

    @Override // android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i10, int i11) {
        super.onMeasure(i10, i11);
    }

    public void setCheckable(boolean z10) {
    }

    public void setChecked(boolean z10) {
    }

    public void setDividersEnabled(boolean z10) {
        this.f11839c = z10;
        a();
    }

    @Override // android.view.View
    public void setEnabled(boolean z10) {
    }

    public void setExpanded(boolean z10) {
        this.f11837a = z10;
        a();
    }

    public void setIcon(Drawable drawable) {
    }

    public void setOnlyShowWhenExpanded(boolean z10) {
        this.f11838b = z10;
        a();
    }

    public void setTitle(CharSequence charSequence) {
    }
}
