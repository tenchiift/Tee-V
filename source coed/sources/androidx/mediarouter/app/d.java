package androidx.mediarouter.app;

import android.view.View;
import android.view.ViewTreeObserver;
import android.view.animation.AlphaAnimation;
import java.util.HashSet;

/* JADX INFO: loaded from: classes.dex */
public final class d implements ViewTreeObserver.OnGlobalLayoutListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ f f3175a;

    public d(f fVar) {
        this.f3175a = fVar;
    }

    @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
    public final void onGlobalLayout() {
        f fVar = this.f3175a;
        fVar.D.getViewTreeObserver().removeGlobalOnLayoutListener(this);
        HashSet hashSet = fVar.G;
        if (hashSet == null || hashSet.size() == 0) {
            fVar.i(true);
            return;
        }
        e eVar = new e(fVar);
        int firstVisiblePosition = fVar.D.getFirstVisiblePosition();
        boolean z10 = false;
        for (int i10 = 0; i10 < fVar.D.getChildCount(); i10++) {
            View childAt = fVar.D.getChildAt(i10);
            if (fVar.G.contains(fVar.E.getItem(firstVisiblePosition + i10))) {
                AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
                alphaAnimation.setDuration(fVar.f3186h0);
                alphaAnimation.setFillEnabled(true);
                alphaAnimation.setFillAfter(true);
                if (!z10) {
                    alphaAnimation.setAnimationListener(eVar);
                    z10 = true;
                }
                childAt.clearAnimation();
                childAt.startAnimation(alphaAnimation);
            }
        }
    }
}
