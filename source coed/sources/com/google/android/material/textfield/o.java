package com.google.android.material.textfield;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import com.google.android.material.bottomappbar.BottomAppBar;

/* JADX INFO: loaded from: classes.dex */
public final class o extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f12217a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f12218b;

    public /* synthetic */ o(Object obj, int i10) {
        this.f12217a = i10;
        this.f12218b = obj;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i10 = this.f12217a;
        Object obj = this.f12218b;
        switch (i10) {
            case 0:
                p pVar = (p) obj;
                pVar.p();
                pVar.f12231r.start();
                break;
            default:
                int i11 = BottomAppBar.f11409i0;
                ((BottomAppBar) obj).V = null;
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public void onAnimationStart(Animator animator) {
        switch (this.f12217a) {
            case 1:
                int i10 = BottomAppBar.f11409i0;
                break;
            default:
                super.onAnimationStart(animator);
                break;
        }
    }
}
