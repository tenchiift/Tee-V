package n9;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.view.ViewPropertyAnimator;
import com.google.android.material.snackbar.BaseTransientBottomBar;
import com.google.android.material.snackbar.SnackbarContentLayout;
import sh.q4;

/* JADX INFO: loaded from: classes.dex */
public final class b extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f28951a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f28952b;

    public /* synthetic */ b(Object obj, int i10) {
        this.f28951a = i10;
        this.f28952b = obj;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        switch (this.f28951a) {
            case 0:
                ((BaseTransientBottomBar) this.f28952b).e();
                break;
            default:
                if (((q4) this.f28952b).f33206e != null) {
                    animator.start();
                }
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public void onAnimationStart(Animator animator) {
        switch (this.f28951a) {
            case 0:
                BaseTransientBottomBar baseTransientBottomBar = (BaseTransientBottomBar) this.f28952b;
                e eVar = baseTransientBottomBar.j;
                int i10 = baseTransientBottomBar.f12006c;
                int i11 = baseTransientBottomBar.f12004a;
                int i12 = i10 - i11;
                SnackbarContentLayout snackbarContentLayout = (SnackbarContentLayout) eVar;
                snackbarContentLayout.f12039a.setAlpha(0.0f);
                long j = i11;
                ViewPropertyAnimator duration = snackbarContentLayout.f12039a.animate().alpha(1.0f).setDuration(j);
                TimeInterpolator timeInterpolator = snackbarContentLayout.f12041c;
                long j10 = i12;
                duration.setInterpolator(timeInterpolator).setStartDelay(j10).start();
                if (snackbarContentLayout.f12040b.getVisibility() == 0) {
                    snackbarContentLayout.f12040b.setAlpha(0.0f);
                    snackbarContentLayout.f12040b.animate().alpha(1.0f).setDuration(j).setInterpolator(timeInterpolator).setStartDelay(j10).start();
                }
                break;
            default:
                super.onAnimationStart(animator);
                break;
        }
    }
}
