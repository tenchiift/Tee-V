package androidx.fragment.app;

import android.R;
import android.animation.Animator;
import android.animation.AnimatorSet;
import android.content.Context;
import android.content.res.TypedArray;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.AnimationSet;
import android.view.animation.Transformation;
import t0.w;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Animation f2841a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final AnimatorSet f2842b;

        public a(Animator animator) {
            this.f2841a = null;
            AnimatorSet animatorSet = new AnimatorSet();
            this.f2842b = animatorSet;
            animatorSet.play(animator);
        }

        public a(Animation animation) {
            this.f2841a = animation;
            this.f2842b = null;
        }
    }

    public static class b extends AnimationSet implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ViewGroup f2843a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final View f2844b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f2845c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f2846d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f2847e;

        public b(Animation animation, ViewGroup viewGroup, View view) {
            super(false);
            this.f2847e = true;
            this.f2843a = viewGroup;
            this.f2844b = view;
            addAnimation(animation);
            viewGroup.post(this);
        }

        @Override // android.view.animation.AnimationSet, android.view.animation.Animation
        public final boolean getTransformation(long j, Transformation transformation) {
            this.f2847e = true;
            if (this.f2845c) {
                return !this.f2846d;
            }
            if (!super.getTransformation(j, transformation)) {
                this.f2845c = true;
                w.a(this.f2843a, this);
            }
            return true;
        }

        @Override // android.view.animation.Animation
        public final boolean getTransformation(long j, Transformation transformation, float f10) {
            this.f2847e = true;
            if (this.f2845c) {
                return !this.f2846d;
            }
            if (!super.getTransformation(j, transformation, f10)) {
                this.f2845c = true;
                w.a(this.f2843a, this);
            }
            return true;
        }

        @Override // java.lang.Runnable
        public final void run() {
            boolean z10 = this.f2845c;
            ViewGroup viewGroup = this.f2843a;
            if (z10 || !this.f2847e) {
                viewGroup.endViewTransition(this.f2844b);
                this.f2846d = true;
            } else {
                this.f2847e = false;
                viewGroup.post(this);
            }
        }
    }

    public static int a(int i10, Context context) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(R.style.Animation.Activity, new int[]{i10});
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, -1);
        typedArrayObtainStyledAttributes.recycle();
        return resourceId;
    }
}
