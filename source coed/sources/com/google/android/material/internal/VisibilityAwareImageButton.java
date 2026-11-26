package com.google.android.material.internal;

import android.widget.ImageButton;

/* JADX INFO: loaded from: classes.dex */
public class VisibilityAwareImageButton extends ImageButton {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f11826a;

    public final int getUserSetVisibility() {
        return this.f11826a;
    }

    @Override // android.widget.ImageView, android.view.View
    public void setVisibility(int i10) {
        super.setVisibility(i10);
        this.f11826a = i10;
    }
}
