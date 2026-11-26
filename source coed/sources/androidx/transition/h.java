package androidx.transition;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import t0.q0;

/* JADX INFO: loaded from: classes.dex */
public final class h extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4144a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f4145b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f4146c;

    public h(g gVar, v.a aVar) {
        this.f4146c = gVar;
        this.f4145b = aVar;
    }

    public h(q0 q0Var, View view) {
        this.f4145b = q0Var;
        this.f4146c = view;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public void onAnimationCancel(Animator animator) {
        switch (this.f4144a) {
            case 1:
                ((q0) this.f4145b).c();
                break;
            default:
                super.onAnimationCancel(animator);
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        switch (this.f4144a) {
            case 0:
                ((v.a) this.f4145b).remove(animator);
                ((g) this.f4146c).f4127o.remove(animator);
                break;
            default:
                ((q0) this.f4145b).b();
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f4144a) {
            case 0:
                ((g) this.f4146c).f4127o.add(animator);
                break;
            default:
                ((q0) this.f4145b).a();
                break;
        }
    }
}
