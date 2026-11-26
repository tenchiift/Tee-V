package androidx.recyclerview.widget;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import android.view.ViewPropertyAnimator;

/* JADX INFO: loaded from: classes.dex */
public final class g extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ RecyclerView.d0 f3960a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ View f3961b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ViewPropertyAnimator f3962c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ e f3963d;

    public g(View view, ViewPropertyAnimator viewPropertyAnimator, e eVar, RecyclerView.d0 d0Var) {
        this.f3963d = eVar;
        this.f3960a = d0Var;
        this.f3961b = view;
        this.f3962c = viewPropertyAnimator;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        this.f3961b.setAlpha(1.0f);
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        this.f3962c.setListener(null);
        e eVar = this.f3963d;
        RecyclerView.d0 d0Var = this.f3960a;
        eVar.c(d0Var);
        eVar.f3935o.remove(d0Var);
        eVar.m();
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        this.f3963d.getClass();
    }
}
