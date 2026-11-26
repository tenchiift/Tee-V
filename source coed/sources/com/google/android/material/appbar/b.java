package com.google.android.material.appbar;

import android.os.Bundle;
import android.view.View;
import android.widget.ScrollView;
import androidx.coordinatorlayout.widget.CoordinatorLayout;

/* JADX INFO: loaded from: classes.dex */
public final class b extends t0.a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ AppBarLayout f11323d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ CoordinatorLayout f11324e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ AppBarLayout.BaseBehavior f11325f;

    public b(CoordinatorLayout coordinatorLayout, AppBarLayout.BaseBehavior baseBehavior, AppBarLayout appBarLayout) {
        this.f11325f = baseBehavior;
        this.f11323d = appBarLayout;
        this.f11324e = coordinatorLayout;
    }

    @Override // t0.a
    public final void d(View view, u0.b bVar) {
        this.f33862a.onInitializeAccessibilityNodeInfo(view, bVar.f34539a);
        bVar.j(ScrollView.class.getName());
        AppBarLayout appBarLayout = this.f11323d;
        if (appBarLayout.getTotalScrollRange() == 0) {
            return;
        }
        CoordinatorLayout coordinatorLayout = this.f11324e;
        AppBarLayout.BaseBehavior baseBehavior = this.f11325f;
        View viewB = AppBarLayout.BaseBehavior.B(baseBehavior, coordinatorLayout);
        if (viewB == null) {
            return;
        }
        int childCount = appBarLayout.getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            if (((AppBarLayout.d) appBarLayout.getChildAt(i10).getLayoutParams()).f11299a != 0) {
                if (baseBehavior.t() != (-appBarLayout.getTotalScrollRange())) {
                    bVar.b(u0.b.a.f34542f);
                    bVar.q(true);
                }
                if (baseBehavior.t() != 0) {
                    if (!viewB.canScrollVertically(-1)) {
                        bVar.b(u0.b.a.f34543g);
                        bVar.q(true);
                        return;
                    } else {
                        if ((-appBarLayout.getDownNestedPreScrollRange()) != 0) {
                            bVar.b(u0.b.a.f34543g);
                            bVar.q(true);
                            return;
                        }
                        return;
                    }
                }
                return;
            }
        }
    }

    @Override // t0.a
    public final boolean g(View view, int i10, Bundle bundle) {
        AppBarLayout appBarLayout = this.f11323d;
        if (i10 == 4096) {
            appBarLayout.setExpanded(false);
            return true;
        }
        if (i10 != 8192) {
            return super.g(view, i10, bundle);
        }
        AppBarLayout.BaseBehavior baseBehavior = this.f11325f;
        if (baseBehavior.t() != 0) {
            CoordinatorLayout coordinatorLayout = this.f11324e;
            View viewB = AppBarLayout.BaseBehavior.B(baseBehavior, coordinatorLayout);
            if (!viewB.canScrollVertically(-1)) {
                appBarLayout.setExpanded(true);
                return true;
            }
            int i11 = -appBarLayout.getDownNestedPreScrollRange();
            if (i11 != 0) {
                baseBehavior.E(coordinatorLayout, this.f11323d, viewB, i11, new int[]{0, 0});
                return true;
            }
        }
        return false;
    }
}
