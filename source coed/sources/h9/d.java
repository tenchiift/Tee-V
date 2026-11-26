package h9;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import com.google.android.material.behavior.HideViewOnScrollBehavior;

/* JADX INFO: loaded from: classes.dex */
public final class d extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23856a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f23857b;

    public /* synthetic */ d(Object obj, int i10) {
        this.f23856a = i10;
        this.f23857b = obj;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        switch (this.f23856a) {
            case 0:
                super.onAnimationEnd(animator);
                super/*android.graphics.drawable.Drawable*/.setVisible(false, false);
                break;
            default:
                ((HideViewOnScrollBehavior) this.f23857b).f11393l = null;
                break;
        }
    }
}
