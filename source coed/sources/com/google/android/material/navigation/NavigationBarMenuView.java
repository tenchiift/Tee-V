package com.google.android.material.navigation;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.util.SparseArray;
import android.view.MenuItem;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import androidx.appcompat.view.menu.h;
import androidx.appcompat.view.menu.n;
import com.google.android.material.badge.a;
import g9.d;
import g9.e;
import l9.k;
import u0.b;

/* JADX INFO: loaded from: classes.dex */
public abstract class NavigationBarMenuView extends ViewGroup implements n {
    public d A;
    public boolean B;
    public int C;
    public boolean D;
    public MenuItem E;
    public int F;
    public boolean G;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f11878a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f11879b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ColorStateList f11880c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f11881d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ColorStateList f11882e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f11883f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f11884g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f11885h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f11886i;
    public Drawable j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ColorStateList f11887k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f11888l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f11889m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f11890n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f11891o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f11892p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f11893q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f11894r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f11895s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f11896t;
    public int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f11897v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public int f11898w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f11899x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public k f11900y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public ColorStateList f11901z;

    private int getCollapsedVisibleItemCount() {
        return Math.min(this.F, this.A.f23382b);
    }

    private NavigationBarItemView getNewItem() {
        return b(getContext());
    }

    private void setBadgeIfNeeded(NavigationBarItemView navigationBarItemView) {
        if (navigationBarItemView.getId() != -1) {
            throw null;
        }
    }

    @Override // androidx.appcompat.view.menu.n
    public final void a(h hVar) {
        this.A = new d(hVar);
    }

    public abstract NavigationBarItemView b(Context context);

    public int getActiveIndicatorLabelPadding() {
        return this.f11891o;
    }

    public SparseArray<a> getBadgeDrawables() {
        return null;
    }

    public int getCurrentVisibleContentItemCount() {
        return this.D ? this.A.f23381a : getCollapsedVisibleItemCount();
    }

    public int getHorizontalItemTextAppearanceActive() {
        return this.f11886i;
    }

    public int getHorizontalItemTextAppearanceInactive() {
        return this.f11885h;
    }

    public int getIconLabelHorizontalSpacing() {
        return this.f11892p;
    }

    public ColorStateList getIconTintList() {
        return this.f11880c;
    }

    public ColorStateList getItemActiveIndicatorColor() {
        return this.f11901z;
    }

    public boolean getItemActiveIndicatorEnabled() {
        return this.f11893q;
    }

    public int getItemActiveIndicatorExpandedHeight() {
        return this.u;
    }

    public int getItemActiveIndicatorExpandedMarginHorizontal() {
        return this.f11898w;
    }

    public int getItemActiveIndicatorExpandedWidth() {
        return this.f11896t;
    }

    public int getItemActiveIndicatorHeight() {
        return this.f11895s;
    }

    public int getItemActiveIndicatorMarginHorizontal() {
        return this.f11897v;
    }

    public k getItemActiveIndicatorShapeAppearance() {
        return this.f11900y;
    }

    public int getItemActiveIndicatorWidth() {
        return this.f11894r;
    }

    public Drawable getItemBackground() {
        return this.j;
    }

    @Deprecated
    public int getItemBackgroundRes() {
        return this.f11888l;
    }

    public int getItemGravity() {
        return this.f11899x;
    }

    public int getItemIconGravity() {
        return this.f11879b;
    }

    public int getItemIconSize() {
        return this.f11881d;
    }

    public int getItemPaddingBottom() {
        return this.f11890n;
    }

    public int getItemPaddingTop() {
        return this.f11889m;
    }

    public ColorStateList getItemRippleColor() {
        return this.f11887k;
    }

    public int getItemTextAppearanceActive() {
        return this.f11884g;
    }

    public int getItemTextAppearanceInactive() {
        return this.f11883f;
    }

    public ColorStateList getItemTextColor() {
        return this.f11882e;
    }

    public int getLabelMaxLines() {
        return this.C;
    }

    public int getLabelVisibilityMode() {
        return this.f11878a;
    }

    public d getMenu() {
        return this.A;
    }

    public boolean getScaleLabelTextWithFont() {
        return this.B;
    }

    public int getSelectedItemId() {
        return 0;
    }

    public int getSelectedItemPosition() {
        return 0;
    }

    public int getWindowAnimations() {
        return 0;
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setCollectionInfo((AccessibilityNodeInfo.CollectionInfo) b.f.a(1, getCurrentVisibleContentItemCount(), 1).f34556a);
    }

    public void setActiveIndicatorLabelPadding(int i10) {
        this.f11891o = i10;
    }

    public void setCheckedItem(MenuItem menuItem) {
        if (this.E == menuItem || !menuItem.isCheckable()) {
            return;
        }
        MenuItem menuItem2 = this.E;
        if (menuItem2 != null && menuItem2.isChecked()) {
            this.E.setChecked(false);
        }
        menuItem.setChecked(true);
        this.E = menuItem;
    }

    public void setCollapsedMaxItemCount(int i10) {
        this.F = i10;
    }

    public void setExpanded(boolean z10) {
        this.D = z10;
    }

    public void setHorizontalItemTextAppearanceActive(int i10) {
        this.f11886i = i10;
    }

    public void setHorizontalItemTextAppearanceInactive(int i10) {
        this.f11885h = i10;
    }

    public void setIconLabelHorizontalSpacing(int i10) {
        this.f11892p = i10;
    }

    public void setIconTintList(ColorStateList colorStateList) {
        this.f11880c = colorStateList;
    }

    public void setItemActiveIndicatorColor(ColorStateList colorStateList) {
        this.f11901z = colorStateList;
    }

    public void setItemActiveIndicatorEnabled(boolean z10) {
        this.f11893q = z10;
    }

    public void setItemActiveIndicatorExpandedHeight(int i10) {
        this.u = i10;
    }

    public void setItemActiveIndicatorExpandedMarginHorizontal(int i10) {
        this.f11898w = i10;
    }

    public void setItemActiveIndicatorExpandedWidth(int i10) {
        this.f11896t = i10;
    }

    public void setItemActiveIndicatorHeight(int i10) {
        this.f11895s = i10;
    }

    public void setItemActiveIndicatorMarginHorizontal(int i10) {
        this.f11897v = i10;
    }

    public void setItemActiveIndicatorResizeable(boolean z10) {
    }

    public void setItemActiveIndicatorShapeAppearance(k kVar) {
        this.f11900y = kVar;
    }

    public void setItemActiveIndicatorWidth(int i10) {
        this.f11894r = i10;
    }

    public void setItemBackground(Drawable drawable) {
        this.j = drawable;
    }

    public void setItemBackgroundRes(int i10) {
        this.f11888l = i10;
    }

    public void setItemGravity(int i10) {
        this.f11899x = i10;
    }

    public void setItemIconGravity(int i10) {
        this.f11879b = i10;
    }

    public void setItemIconSize(int i10) {
        this.f11881d = i10;
    }

    public void setItemPaddingBottom(int i10) {
        this.f11890n = i10;
    }

    public void setItemPaddingTop(int i10) {
        this.f11889m = i10;
    }

    public void setItemRippleColor(ColorStateList colorStateList) {
        this.f11887k = colorStateList;
    }

    public void setItemTextAppearanceActive(int i10) {
        this.f11884g = i10;
    }

    public void setItemTextAppearanceActiveBoldEnabled(boolean z10) {
    }

    public void setItemTextAppearanceInactive(int i10) {
        this.f11883f = i10;
    }

    public void setItemTextColor(ColorStateList colorStateList) {
        this.f11882e = colorStateList;
    }

    public void setLabelFontScalingEnabled(boolean z10) {
        this.B = z10;
    }

    public void setLabelMaxLines(int i10) {
        this.C = i10;
    }

    public void setLabelVisibilityMode(int i10) {
        this.f11878a = i10;
    }

    public void setMeasurePaddingFromLabelBaseline(boolean z10) {
    }

    public void setPresenter(e eVar) {
    }

    public void setSubmenuDividersEnabled(boolean z10) {
        if (this.G == z10) {
            return;
        }
        this.G = z10;
    }
}
