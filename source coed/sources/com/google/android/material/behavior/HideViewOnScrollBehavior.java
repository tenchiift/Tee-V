package com.google.android.material.behavior;

import android.animation.TimeInterpolator;
import android.content.Context;
import android.util.AttributeSet;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import android.view.accessibility.AccessibilityManager;
import androidx.appcompat.widget.q;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.behavior.HideViewOnScrollBehavior;
import f9.c;
import h9.d;
import java.util.Iterator;
import java.util.LinkedHashSet;
import q8.e;
import q8.f;
import q8.g;
import q8.h;
import q8.i;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class HideViewOnScrollBehavior<V extends View> extends CoordinatorLayout.c<V> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public i f11383a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public AccessibilityManager f11384b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public g f11385c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f11386d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinkedHashSet<a> f11387e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f11388f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f11389g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public TimeInterpolator f11390h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public TimeInterpolator f11391i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f11392k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ViewPropertyAnimator f11393l;

    public interface a {
        void a();
    }

    public HideViewOnScrollBehavior() {
        this.f11386d = true;
        this.f11387e = new LinkedHashSet<>();
        this.j = 0;
        this.f11392k = 2;
    }

    public HideViewOnScrollBehavior(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f11386d = true;
        this.f11387e = new LinkedHashSet<>();
        this.j = 0;
        this.f11392k = 2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v9, types: [android.view.accessibility.AccessibilityManager$TouchExplorationStateChangeListener, q8.g] */
    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean h(CoordinatorLayout coordinatorLayout, final V v3, int i10) {
        if (this.f11384b == null) {
            this.f11384b = (AccessibilityManager) j0.a.e(v3.getContext(), AccessibilityManager.class);
        }
        AccessibilityManager accessibilityManager = this.f11384b;
        if (accessibilityManager != 0 && this.f11385c == null) {
            ?? r10 = new AccessibilityManager.TouchExplorationStateChangeListener() { // from class: q8.g
                @Override // android.view.accessibility.AccessibilityManager.TouchExplorationStateChangeListener
                public final void onTouchExplorationStateChanged(boolean z10) {
                    HideViewOnScrollBehavior hideViewOnScrollBehavior = this.f31463a;
                    if (hideViewOnScrollBehavior.f11386d && z10 && hideViewOnScrollBehavior.f11392k == 1) {
                        hideViewOnScrollBehavior.t(v3);
                    }
                }
            };
            this.f11385c = r10;
            accessibilityManager.addTouchExplorationStateChangeListener(r10);
            v3.addOnAttachStateChangeListener(new h(this));
        }
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) v3.getLayoutParams();
        int i11 = ((CoordinatorLayout.f) v3.getLayoutParams()).f2524c;
        if (i11 == 80 || i11 == 81) {
            s(1);
        } else {
            int absoluteGravity = Gravity.getAbsoluteGravity(i11, i10);
            s((absoluteGravity == 3 || absoluteGravity == 19) ? 2 : 0);
        }
        this.j = this.f11383a.a(v3, marginLayoutParams);
        this.f11388f = c.c(v3.getContext(), R.attr.motionDurationLong2, 225);
        this.f11389g = c.c(v3.getContext(), R.attr.motionDurationMedium4, 175);
        this.f11390h = c.d(v3.getContext(), R.attr.motionEasingEmphasizedInterpolator, o8.a.f29735d);
        this.f11391i = c.d(v3.getContext(), R.attr.motionEasingEmphasizedInterpolator, o8.a.f29734c);
        return false;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final void l(CoordinatorLayout coordinatorLayout, View view, int i10, int i11, int i12, int[] iArr) {
        AccessibilityManager accessibilityManager;
        if (i10 <= 0) {
            if (i10 < 0) {
                t(view);
                return;
            }
            return;
        }
        if (this.f11392k == 1) {
            return;
        }
        if (this.f11386d && (accessibilityManager = this.f11384b) != null && accessibilityManager.isTouchExplorationEnabled()) {
            return;
        }
        ViewPropertyAnimator viewPropertyAnimator = this.f11393l;
        if (viewPropertyAnimator != null) {
            viewPropertyAnimator.cancel();
            view.clearAnimation();
        }
        this.f11392k = 1;
        Iterator<a> it = this.f11387e.iterator();
        while (it.hasNext()) {
            it.next().a();
        }
        this.f11393l = this.f11383a.c(this.j, view).setInterpolator(this.f11391i).setDuration(this.f11389g).setListener(new d(this, 1));
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean p(CoordinatorLayout coordinatorLayout, V v3, View view, View view2, int i10, int i11) {
        return i10 == 2;
    }

    public final void s(int i10) {
        i iVar = this.f11383a;
        if (iVar == null || iVar.b() != i10) {
            if (i10 == 0) {
                this.f11383a = new f();
            } else if (i10 == 1) {
                this.f11383a = new q8.d();
            } else {
                if (i10 != 2) {
                    throw new IllegalArgumentException(q.d(i10, "Invalid view edge position value: ", ". Must be 0, 1 or 2."));
                }
                this.f11383a = new e();
            }
        }
    }

    public final void t(V v3) {
        if (this.f11392k == 2) {
            return;
        }
        ViewPropertyAnimator viewPropertyAnimator = this.f11393l;
        if (viewPropertyAnimator != null) {
            viewPropertyAnimator.cancel();
            v3.clearAnimation();
        }
        this.f11392k = 2;
        Iterator<a> it = this.f11387e.iterator();
        while (it.hasNext()) {
            it.next().a();
        }
        this.f11383a.getClass();
        this.f11393l = this.f11383a.c(0, v3).setInterpolator(this.f11390h).setDuration(this.f11388f).setListener(new d(this, 1));
    }
}
