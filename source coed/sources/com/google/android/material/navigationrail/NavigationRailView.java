package com.google.android.material.navigationrail;

import android.annotation.SuppressLint;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.PathInterpolator;
import androidx.transition.c;
import androidx.transition.d;
import androidx.transition.l;
import androidx.transition.m;
import com.google.android.material.navigation.NavigationBarDividerView;
import com.google.android.material.navigation.NavigationBarItemView;
import com.google.android.material.navigation.NavigationBarView;
import com.huawei.hms.framework.common.NetworkUtil;

/* JADX INFO: loaded from: classes.dex */
public class NavigationRailView extends NavigationBarView {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final PathInterpolator f11909k = new PathInterpolator(0.38f, 1.21f, 0.22f, 1.0f);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f11910a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f11911b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f11912c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f11913d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11914e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f11915f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f11916g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f11917h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f11918i;
    public int j;

    private int getMaxChildWidth() {
        int childCount = getNavigationRailMenuView().getChildCount();
        int iMax = 0;
        for (int i10 = 0; i10 < childCount; i10++) {
            View childAt = getNavigationRailMenuView().getChildAt(i10);
            if (childAt.getVisibility() != 8 && !(childAt instanceof NavigationBarDividerView)) {
                iMax = Math.max(iMax, childAt.getMeasuredWidth());
            }
        }
        return iMax;
    }

    private NavigationRailMenuView getNavigationRailMenuView() {
        return (NavigationRailMenuView) getMenuView();
    }

    private void setExpanded(boolean z10) {
        if (this.f11911b == z10) {
            return;
        }
        if (isLaidOut()) {
            c cVar = new c();
            cVar.f4116c = 500L;
            cVar.f4117d = f11909k;
            d dVar = new d();
            dVar.f4116c = 100L;
            d dVar2 = new d();
            dVar2.f4116c = 100L;
            b bVar = new b();
            d dVar3 = new d();
            dVar3.f4116c = 100L;
            int childCount = getNavigationRailMenuView().getChildCount();
            for (int i10 = 0; i10 < childCount; i10++) {
                View childAt = getNavigationRailMenuView().getChildAt(i10);
                if (childAt instanceof NavigationBarItemView) {
                    NavigationBarItemView navigationBarItemView = (NavigationBarItemView) childAt;
                    cVar.n(navigationBarItemView.getLabelGroup());
                    cVar.n(navigationBarItemView.getExpandedLabelGroup());
                    if (this.f11911b) {
                        dVar2.b(navigationBarItemView.getExpandedLabelGroup());
                        dVar.b(navigationBarItemView.getLabelGroup());
                    } else {
                        dVar2.b(navigationBarItemView.getLabelGroup());
                        dVar.b(navigationBarItemView.getExpandedLabelGroup());
                    }
                    bVar.b(navigationBarItemView.getExpandedLabelGroup());
                }
                dVar3.b(childAt);
            }
            m mVar = new m();
            mVar.M(0);
            mVar.L(cVar);
            mVar.L(dVar);
            mVar.L(bVar);
            if (!this.f11911b) {
                mVar.L(dVar3);
            }
            m mVar2 = new m();
            mVar2.M(0);
            mVar2.L(dVar2);
            if (this.f11911b) {
                mVar2.L(dVar3);
            }
            m mVar3 = new m();
            mVar3.M(1);
            mVar3.L(mVar2);
            mVar3.L(mVar);
            l.a((ViewGroup) getParent(), mVar3);
        }
        this.f11911b = z10;
        int i11 = this.f11914e;
        int i12 = this.f11912c;
        int i13 = this.f11913d;
        int i14 = this.f11915f;
        if (z10) {
            i11 = this.f11917h;
            i12 = this.j;
            i13 = this.f11916g;
            i14 = this.f11918i;
        }
        getNavigationRailMenuView().setItemGravity(i14);
        super.setItemIconGravity(i11);
        getNavigationRailMenuView().setItemSpacing(i12);
        getNavigationRailMenuView().setItemMinimumHeight(i13);
        getNavigationRailMenuView().setExpanded(z10);
    }

    public int getCollapsedItemMinimumHeight() {
        return this.f11913d;
    }

    @Override // com.google.android.material.navigation.NavigationBarView
    public int getCollapsedMaxItemCount() {
        return 7;
    }

    public int getExpandedItemMinimumHeight() {
        return this.f11916g;
    }

    public View getHeaderView() {
        return null;
    }

    @Override // com.google.android.material.navigation.NavigationBarView
    public int getItemGravity() {
        return getNavigationRailMenuView().getItemGravity();
    }

    @Override // com.google.android.material.navigation.NavigationBarView
    public int getItemIconGravity() {
        return getNavigationRailMenuView().getItemIconGravity();
    }

    public int getItemMinimumHeight() {
        return getNavigationRailMenuView().getItemMinimumHeight();
    }

    public int getItemSpacing() {
        return getNavigationRailMenuView().getItemSpacing();
    }

    @Override // com.google.android.material.navigation.NavigationBarView
    public int getMaxItemCount() {
        return NetworkUtil.UNAVAILABLE;
    }

    public int getMenuGravity() {
        return getNavigationRailMenuView().getMenuGravity();
    }

    public boolean getSubmenuDividersEnabled() {
        return this.f11910a;
    }

    @Override // android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i10, int i11) {
        int iMakeMeasureSpec;
        int suggestedMinimumWidth = getSuggestedMinimumWidth();
        if (View.MeasureSpec.getMode(i10) == 1073741824 || suggestedMinimumWidth <= 0) {
            iMakeMeasureSpec = i10;
        } else {
            iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(Math.min(View.MeasureSpec.getSize(i10), getPaddingRight() + getPaddingLeft() + suggestedMinimumWidth), 1073741824);
        }
        if (this.f11911b) {
            measureChild(getNavigationRailMenuView(), i10, i11);
            int maxChildWidth = getMaxChildWidth();
            int iMin = Math.min(0, View.MeasureSpec.getSize(i10));
            if (View.MeasureSpec.getMode(i10) != 1073741824) {
                i10 = View.MeasureSpec.makeMeasureSpec(Math.max(getSuggestedMinimumWidth(), Math.min(Math.max(maxChildWidth, iMin), 0)), 1073741824);
            }
            if (getItemActiveIndicatorExpandedWidth() == -1) {
                NavigationRailMenuView navigationRailMenuView = getNavigationRailMenuView();
                View.MeasureSpec.getSize(i10);
                navigationRailMenuView.getClass();
            }
            iMakeMeasureSpec = i10;
        }
        super.onMeasure(iMakeMeasureSpec, i11);
        throw null;
    }

    @Override // android.view.View
    @SuppressLint({"ClickableViewAccessibility"})
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        super.onTouchEvent(motionEvent);
        return true;
    }

    public void setCollapsedItemMinimumHeight(int i10) {
        this.f11913d = i10;
        if (this.f11911b) {
            return;
        }
        ((NavigationRailMenuView) getMenuView()).setItemMinimumHeight(i10);
    }

    public void setCollapsedItemSpacing(int i10) {
        this.f11912c = i10;
        if (this.f11911b) {
            return;
        }
        getNavigationRailMenuView().setItemSpacing(i10);
    }

    public void setExpandedItemMinimumHeight(int i10) {
        this.f11916g = i10;
        if (this.f11911b) {
            ((NavigationRailMenuView) getMenuView()).setItemMinimumHeight(i10);
        }
    }

    @Override // com.google.android.material.navigation.NavigationBarView
    public void setItemGravity(int i10) {
        this.f11915f = i10;
        this.f11918i = i10;
        super.setItemGravity(i10);
    }

    @Override // com.google.android.material.navigation.NavigationBarView
    public void setItemIconGravity(int i10) {
        this.f11914e = i10;
        this.f11917h = i10;
        super.setItemIconGravity(i10);
    }

    public void setItemMinimumHeight(int i10) {
        this.f11913d = i10;
        this.f11916g = i10;
        ((NavigationRailMenuView) getMenuView()).setItemMinimumHeight(i10);
    }

    public void setItemSpacing(int i10) {
        this.f11912c = i10;
        this.j = i10;
        getNavigationRailMenuView().setItemSpacing(i10);
    }

    public void setMenuGravity(int i10) {
        getNavigationRailMenuView().setMenuGravity(i10);
    }

    public void setSubmenuDividersEnabled(boolean z10) {
        if (this.f11910a == z10) {
            return;
        }
        this.f11910a = z10;
        getNavigationRailMenuView().setSubmenuDividersEnabled(z10);
    }
}
