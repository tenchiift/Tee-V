package com.google.android.material.snackbar;

import android.animation.ValueAnimator;

/* JADX INFO: loaded from: classes.dex */
public final class c implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ BaseTransientBottomBar f12045a;

    public c(BaseTransientBottomBar baseTransientBottomBar) {
        this.f12045a = baseTransientBottomBar;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        this.f12045a.f12012i.setTranslationY(((Integer) valueAnimator.getAnimatedValue()).intValue());
    }
}
