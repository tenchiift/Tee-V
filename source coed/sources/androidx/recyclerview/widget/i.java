package androidx.recyclerview.widget;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import android.view.ViewPropertyAnimator;

/* JADX INFO: loaded from: classes.dex */
public final class i extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e.d f3970a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ViewPropertyAnimator f3971b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ View f3972c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ e f3973d;

    public i(e eVar, e.d dVar, ViewPropertyAnimator viewPropertyAnimator, View view) {
        this.f3973d = eVar;
        this.f3970a = dVar;
        this.f3971b = viewPropertyAnimator;
        this.f3972c = view;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        this.f3971b.setListener(null);
        View view = this.f3972c;
        view.setAlpha(1.0f);
        view.setTranslationX(0.0f);
        view.setTranslationY(0.0f);
        e.d dVar = this.f3970a;
        RecyclerView.d0 d0Var = dVar.f3945a;
        e eVar = this.f3973d;
        eVar.c(d0Var);
        eVar.f3938r.remove(dVar.f3945a);
        eVar.m();
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        RecyclerView.d0 d0Var = this.f3970a.f3945a;
        this.f3973d.getClass();
    }
}
