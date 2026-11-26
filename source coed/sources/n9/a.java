package n9;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import com.google.android.material.bottomappbar.BottomAppBar;
import com.google.android.material.snackbar.BaseTransientBottomBar;

/* JADX INFO: loaded from: classes.dex */
public final class a extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f28949a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f28950b;

    public a(BottomAppBar bottomAppBar) {
        this.f28950b = bottomAppBar;
    }

    public a(BaseTransientBottomBar baseTransientBottomBar, int i10) {
        this.f28950b = baseTransientBottomBar;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i10 = this.f28949a;
        Object obj = this.f28950b;
        switch (i10) {
            case 0:
                ((BaseTransientBottomBar) obj).d();
                break;
            default:
                int i11 = BottomAppBar.f11409i0;
                ((BottomAppBar) obj).W = null;
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public void onAnimationStart(Animator animator) {
        switch (this.f28949a) {
            case 1:
                int i10 = BottomAppBar.f11409i0;
                break;
            default:
                super.onAnimationStart(animator);
                break;
        }
    }
}
