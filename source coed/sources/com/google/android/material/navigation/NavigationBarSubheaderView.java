package com.google.android.material.navigation;

import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.widget.FrameLayout;
import androidx.appcompat.view.menu.j;
import androidx.appcompat.view.menu.n;
import w0.f;

/* JADX INFO: loaded from: classes.dex */
public class NavigationBarSubheaderView extends FrameLayout implements n.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f11902a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f11903b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public j f11904c;

    @Override // androidx.appcompat.view.menu.n.a
    public final void c(j jVar) {
        this.f11904c = jVar;
        jVar.setCheckable(false);
        throw null;
    }

    @Override // androidx.appcompat.view.menu.n.a
    public j getItemData() {
        return this.f11904c;
    }

    public void setCheckable(boolean z10) {
    }

    public void setChecked(boolean z10) {
    }

    @Override // android.view.View
    public void setEnabled(boolean z10) {
    }

    public void setExpanded(boolean z10) {
        this.f11902a = z10;
        j jVar = this.f11904c;
        if (jVar != null) {
            setVisibility((!jVar.isVisible() || (!this.f11902a && this.f11903b)) ? 8 : 0);
        }
    }

    public void setIcon(Drawable drawable) {
    }

    public void setOnlyShowWhenExpanded(boolean z10) {
        this.f11903b = z10;
        j jVar = this.f11904c;
        if (jVar != null) {
            setVisibility((!jVar.isVisible() || (!this.f11902a && this.f11903b)) ? 8 : 0);
        }
    }

    public void setTextAppearance(int i10) {
        f.f(null, i10);
        throw null;
    }

    public void setTextColor(ColorStateList colorStateList) {
        if (colorStateList != null) {
            throw null;
        }
    }

    public void setTitle(CharSequence charSequence) {
    }
}
