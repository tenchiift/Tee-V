package com.google.android.material.snackbar;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ BaseTransientBottomBar f12047a;

    public e(BaseTransientBottomBar baseTransientBottomBar) {
        this.f12047a = baseTransientBottomBar;
    }

    public final void a(View view) {
        if (view.getParent() != null) {
            view.setVisibility(8);
        }
        this.f12047a.b(0);
    }
}
