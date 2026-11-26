package q8;

import android.view.View;
import android.view.accessibility.AccessibilityManager;
import com.google.android.material.behavior.HideViewOnScrollBehavior;

/* JADX INFO: loaded from: classes.dex */
public final class h implements View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ HideViewOnScrollBehavior f31465a;

    public h(HideViewOnScrollBehavior hideViewOnScrollBehavior) {
        this.f31465a = hideViewOnScrollBehavior;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
        AccessibilityManager accessibilityManager;
        HideViewOnScrollBehavior hideViewOnScrollBehavior = this.f31465a;
        g gVar = hideViewOnScrollBehavior.f11385c;
        if (gVar == null || (accessibilityManager = hideViewOnScrollBehavior.f11384b) == null) {
            return;
        }
        accessibilityManager.removeTouchExplorationStateChangeListener(gVar);
        hideViewOnScrollBehavior.f11385c = null;
    }
}
