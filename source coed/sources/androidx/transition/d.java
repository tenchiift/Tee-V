package androidx.transition;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.view.View;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class d extends x {

    public static class a extends AnimatorListenerAdapter implements g.f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final View f4111a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f4112b = false;

        public a(View view) {
            this.f4111a = view;
        }

        @Override // androidx.transition.g.f
        public final void a() {
            View view = this.f4111a;
            view.setTag(R.id.transition_pause_alpha, Float.valueOf(view.getVisibility() == 0 ? r.f4168a.a(view) : 0.0f));
        }

        @Override // androidx.transition.g.f
        public final void b(g gVar) {
        }

        @Override // androidx.transition.g.f
        public final void c(g gVar) {
        }

        @Override // androidx.transition.g.f
        public final void d() {
            this.f4111a.setTag(R.id.transition_pause_alpha, null);
        }

        @Override // androidx.transition.g.f
        public final void e(g gVar) {
            throw null;
        }

        @Override // androidx.transition.g.f
        public final void f(g gVar) {
            throw null;
        }

        @Override // androidx.transition.g.f
        public final void g(g gVar) {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public final void onAnimationCancel(Animator animator) {
            r.f4168a.c(this.f4111a, 1.0f);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public final void onAnimationEnd(Animator animator) {
            onAnimationEnd(animator, false);
        }

        @Override // android.animation.Animator.AnimatorListener
        public final void onAnimationEnd(Animator animator, boolean z10) {
            boolean z11 = this.f4112b;
            View view = this.f4111a;
            if (z11) {
                view.setLayerType(0, null);
            }
            if (z10) {
                return;
            }
            t tVar = r.f4168a;
            tVar.c(view, 1.0f);
            tVar.getClass();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public final void onAnimationStart(Animator animator) {
            View view = this.f4111a;
            if (view.hasOverlappingRendering() && view.getLayerType() == 0) {
                this.f4112b = true;
                view.setLayerType(2, null);
            }
        }
    }

    public d(int i10) {
        this.D = i10;
    }

    public static float O(o oVar, float f10) {
        Float f11;
        return (oVar == null || (f11 = (Float) oVar.f4160a.get("android:fade:transitionAlpha")) == null) ? f10 : f11.floatValue();
    }

    public final ObjectAnimator N(View view, float f10, float f11) {
        if (f10 == f11) {
            return null;
        }
        r.f4168a.c(view, f10);
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view, r.f4169b, f11);
        a aVar = new a(view);
        objectAnimatorOfFloat.addListener(aVar);
        p().a(aVar);
        return objectAnimatorOfFloat;
    }

    @Override // androidx.transition.g
    public final void g(o oVar) {
        x.L(oVar);
        View view = oVar.f4161b;
        Float fValueOf = (Float) view.getTag(R.id.transition_pause_alpha);
        if (fValueOf == null) {
            fValueOf = view.getVisibility() == 0 ? Float.valueOf(r.f4168a.a(view)) : Float.valueOf(0.0f);
        }
        oVar.f4160a.put("android:fade:transitionAlpha", fValueOf);
    }
}
