package androidx.recyclerview.widget;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import android.view.ViewPropertyAnimator;

/* JADX INFO: loaded from: classes.dex */
public final class f extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ RecyclerView.d0 f3956a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ViewPropertyAnimator f3957b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ View f3958c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ e f3959d;

    public f(View view, ViewPropertyAnimator viewPropertyAnimator, e eVar, RecyclerView.d0 d0Var) {
        this.f3959d = eVar;
        this.f3956a = d0Var;
        this.f3957b = viewPropertyAnimator;
        this.f3958c = view;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        this.f3957b.setListener(null);
        this.f3958c.setAlpha(1.0f);
        e eVar = this.f3959d;
        RecyclerView.d0 d0Var = this.f3956a;
        eVar.c(d0Var);
        eVar.f3937q.remove(d0Var);
        eVar.m();
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        this.f3959d.getClass();
    }
}
