package n9;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.view.ViewPropertyAnimator;
import com.google.android.material.bottomappbar.BottomAppBar;
import com.google.android.material.snackbar.BaseTransientBottomBar;
import com.google.android.material.snackbar.SnackbarContentLayout;

/* JADX INFO: loaded from: classes.dex */
public final class c extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f28953a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f28954b;

    public c(BottomAppBar bottomAppBar) {
        this.f28954b = bottomAppBar;
    }

    public c(BaseTransientBottomBar baseTransientBottomBar, int i10) {
        this.f28954b = baseTransientBottomBar;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public void onAnimationEnd(Animator animator) {
        switch (this.f28953a) {
            case 0:
                ((BaseTransientBottomBar) this.f28954b).d();
                break;
            default:
                super.onAnimationEnd(animator);
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f28953a) {
            case 0:
                BaseTransientBottomBar baseTransientBottomBar = (BaseTransientBottomBar) this.f28954b;
                e eVar = baseTransientBottomBar.j;
                int i10 = baseTransientBottomBar.f12005b;
                SnackbarContentLayout snackbarContentLayout = (SnackbarContentLayout) eVar;
                snackbarContentLayout.f12039a.setAlpha(1.0f);
                long j = i10;
                ViewPropertyAnimator duration = snackbarContentLayout.f12039a.animate().alpha(0.0f).setDuration(j);
                TimeInterpolator timeInterpolator = snackbarContentLayout.f12041c;
                long j10 = 0;
                duration.setInterpolator(timeInterpolator).setStartDelay(j10).start();
                if (snackbarContentLayout.f12040b.getVisibility() == 0) {
                    snackbarContentLayout.f12040b.setAlpha(1.0f);
                    snackbarContentLayout.f12040b.animate().alpha(0.0f).setDuration(j).setInterpolator(timeInterpolator).setStartDelay(j10).start();
                    return;
                }
                return;
            default:
                ((BottomAppBar) this.f28954b).getClass();
                throw null;
        }
    }
}
