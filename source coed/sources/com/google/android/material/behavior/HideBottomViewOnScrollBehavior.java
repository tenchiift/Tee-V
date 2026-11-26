package com.google.android.material.behavior;

import android.animation.TimeInterpolator;
import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import android.view.accessibility.AccessibilityManager;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.behavior.HideBottomViewOnScrollBehavior;
import f9.c;
import java.util.Iterator;
import java.util.LinkedHashSet;
import q8.b;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class HideBottomViewOnScrollBehavior<V extends View> extends CoordinatorLayout.c<V> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LinkedHashSet<a> f11373a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f11374b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f11375c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public TimeInterpolator f11376d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public TimeInterpolator f11377e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f11378f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public AccessibilityManager f11379g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public q8.a f11380h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f11381i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ViewPropertyAnimator f11382k;

    public interface a {
        void a();
    }

    public HideBottomViewOnScrollBehavior() {
        this.f11373a = new LinkedHashSet<>();
        this.f11378f = 0;
        this.f11381i = true;
        this.j = 2;
    }

    public HideBottomViewOnScrollBehavior(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f11373a = new LinkedHashSet<>();
        this.f11378f = 0;
        this.f11381i = true;
        this.j = 2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v8, types: [android.view.accessibility.AccessibilityManager$TouchExplorationStateChangeListener, q8.a] */
    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean h(CoordinatorLayout coordinatorLayout, final V v3, int i10) {
        this.f11378f = v3.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) v3.getLayoutParams()).bottomMargin;
        this.f11374b = c.c(v3.getContext(), R.attr.motionDurationLong2, 225);
        this.f11375c = c.c(v3.getContext(), R.attr.motionDurationMedium4, 175);
        this.f11376d = c.d(v3.getContext(), R.attr.motionEasingEmphasizedInterpolator, o8.a.f29735d);
        this.f11377e = c.d(v3.getContext(), R.attr.motionEasingEmphasizedInterpolator, o8.a.f29734c);
        if (this.f11379g == null) {
            this.f11379g = (AccessibilityManager) j0.a.e(v3.getContext(), AccessibilityManager.class);
        }
        AccessibilityManager accessibilityManager = this.f11379g;
        if (accessibilityManager == 0 || this.f11380h != null) {
            return false;
        }
        ?? r10 = new AccessibilityManager.TouchExplorationStateChangeListener() { // from class: q8.a
            @Override // android.view.accessibility.AccessibilityManager.TouchExplorationStateChangeListener
            public final void onTouchExplorationStateChanged(boolean z10) {
                if (z10) {
                    HideBottomViewOnScrollBehavior hideBottomViewOnScrollBehavior = this.f31459a;
                    if (hideBottomViewOnScrollBehavior.j == 1) {
                        hideBottomViewOnScrollBehavior.s(v3);
                    }
                }
            }
        };
        this.f11380h = r10;
        accessibilityManager.addTouchExplorationStateChangeListener(r10);
        v3.addOnAttachStateChangeListener(new b(this));
        return false;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final void l(CoordinatorLayout coordinatorLayout, View view, int i10, int i11, int i12, int[] iArr) {
        AccessibilityManager accessibilityManager;
        if (i10 <= 0) {
            if (i10 < 0) {
                s(view);
                return;
            }
            return;
        }
        if (this.j == 1) {
            return;
        }
        if (this.f11381i && (accessibilityManager = this.f11379g) != null && accessibilityManager.isTouchExplorationEnabled()) {
            return;
        }
        ViewPropertyAnimator viewPropertyAnimator = this.f11382k;
        if (viewPropertyAnimator != null) {
            viewPropertyAnimator.cancel();
            view.clearAnimation();
        }
        this.j = 1;
        Iterator<a> it = this.f11373a.iterator();
        while (it.hasNext()) {
            it.next().a();
        }
        this.f11382k = view.animate().translationY(this.f11378f).setInterpolator(this.f11377e).setDuration(this.f11375c).setListener(new q8.c(this));
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean p(CoordinatorLayout coordinatorLayout, V v3, View view, View view2, int i10, int i11) {
        return i10 == 2;
    }

    public final void s(V v3) {
        if (this.j == 2) {
            return;
        }
        ViewPropertyAnimator viewPropertyAnimator = this.f11382k;
        if (viewPropertyAnimator != null) {
            viewPropertyAnimator.cancel();
            v3.clearAnimation();
        }
        this.j = 2;
        Iterator<a> it = this.f11373a.iterator();
        while (it.hasNext()) {
            it.next().a();
        }
        this.f11382k = v3.animate().translationY(0).setInterpolator(this.f11376d).setDuration(this.f11374b).setListener(new q8.c(this));
    }
}
