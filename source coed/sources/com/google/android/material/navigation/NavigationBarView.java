package com.google.android.material.navigation;

import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.appcompat.view.menu.n;
import androidx.customview.view.AbsSavedState;
import g9.e;
import l9.k;

/* JADX INFO: loaded from: classes.dex */
public abstract class NavigationBarView extends FrameLayout {

    public static class SavedState extends AbsSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new a();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Bundle f11905c;

        public class a implements Parcelable.ClassLoaderCreator<SavedState> {
            @Override // android.os.Parcelable.Creator
            public final Object createFromParcel(Parcel parcel) {
                return new SavedState(parcel, null);
            }

            @Override // android.os.Parcelable.ClassLoaderCreator
            public final SavedState createFromParcel(Parcel parcel, ClassLoader classLoader) {
                return new SavedState(parcel, classLoader);
            }

            @Override // android.os.Parcelable.Creator
            public final Object[] newArray(int i10) {
                return new SavedState[i10];
            }
        }

        public SavedState(Parcel parcel, ClassLoader classLoader) {
            super(parcel, classLoader);
            this.f11905c = parcel.readBundle(classLoader == null ? getClass().getClassLoader() : classLoader);
        }

        @Override // androidx.customview.view.AbsSavedState, android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            parcel.writeBundle(this.f11905c);
        }
    }

    public interface a {
    }

    public interface b {
    }

    private MenuInflater getMenuInflater() {
        return null;
    }

    private void setMeasureBottomPaddingFromLabelBaseline(boolean z10) {
        throw null;
    }

    public int getActiveIndicatorLabelPadding() {
        throw null;
    }

    public int getCollapsedMaxItemCount() {
        return getMaxItemCount();
    }

    public int getHorizontalItemTextAppearanceActive() {
        throw null;
    }

    public int getHorizontalItemTextAppearanceInactive() {
        throw null;
    }

    public int getIconLabelHorizontalSpacing() {
        throw null;
    }

    public ColorStateList getItemActiveIndicatorColor() {
        throw null;
    }

    public int getItemActiveIndicatorExpandedHeight() {
        throw null;
    }

    public int getItemActiveIndicatorExpandedMarginHorizontal() {
        throw null;
    }

    public int getItemActiveIndicatorExpandedWidth() {
        throw null;
    }

    public int getItemActiveIndicatorHeight() {
        throw null;
    }

    public int getItemActiveIndicatorMarginHorizontal() {
        throw null;
    }

    public k getItemActiveIndicatorShapeAppearance() {
        throw null;
    }

    public int getItemActiveIndicatorWidth() {
        throw null;
    }

    public Drawable getItemBackground() {
        throw null;
    }

    @Deprecated
    public int getItemBackgroundResource() {
        throw null;
    }

    public int getItemGravity() {
        throw null;
    }

    public int getItemIconGravity() {
        throw null;
    }

    public int getItemIconSize() {
        throw null;
    }

    public ColorStateList getItemIconTintList() {
        throw null;
    }

    public int getItemPaddingBottom() {
        throw null;
    }

    public int getItemPaddingTop() {
        throw null;
    }

    public ColorStateList getItemRippleColor() {
        throw null;
    }

    public int getItemTextAppearanceActive() {
        throw null;
    }

    public int getItemTextAppearanceInactive() {
        throw null;
    }

    public ColorStateList getItemTextColor() {
        throw null;
    }

    public int getLabelVisibilityMode() {
        throw null;
    }

    public abstract int getMaxItemCount();

    public Menu getMenu() {
        return null;
    }

    public n getMenuView() {
        return null;
    }

    public ViewGroup getMenuViewGroup() {
        return null;
    }

    public e getPresenter() {
        return null;
    }

    public boolean getScaleLabelTextWithFont() {
        throw null;
    }

    public int getSelectedItemId() {
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        a4.b.p(this);
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (parcelable instanceof SavedState) {
            super.onRestoreInstanceState(((SavedState) parcelable).f2622a);
            throw null;
        }
        super.onRestoreInstanceState(parcelable);
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        new SavedState(super.onSaveInstanceState()).f11905c = new Bundle();
        throw null;
    }

    public void setActiveIndicatorLabelPadding(int i10) {
        throw null;
    }

    @Override // android.view.View
    public void setElevation(float f10) {
        super.setElevation(f10);
        a4.b.n(this, f10);
    }

    public void setHorizontalItemTextAppearanceActive(int i10) {
        throw null;
    }

    public void setHorizontalItemTextAppearanceInactive(int i10) {
        throw null;
    }

    public void setIconLabelHorizontalSpacing(int i10) {
        throw null;
    }

    public void setItemActiveIndicatorColor(ColorStateList colorStateList) {
        throw null;
    }

    public void setItemActiveIndicatorEnabled(boolean z10) {
        throw null;
    }

    public void setItemActiveIndicatorExpandedHeight(int i10) {
        throw null;
    }

    public void setItemActiveIndicatorExpandedMarginHorizontal(int i10) {
        throw null;
    }

    public void setItemActiveIndicatorExpandedWidth(int i10) {
        throw null;
    }

    public void setItemActiveIndicatorHeight(int i10) {
        throw null;
    }

    public void setItemActiveIndicatorMarginHorizontal(int i10) {
        throw null;
    }

    public void setItemActiveIndicatorShapeAppearance(k kVar) {
        throw null;
    }

    public void setItemActiveIndicatorWidth(int i10) {
        throw null;
    }

    public void setItemBackground(Drawable drawable) {
        throw null;
    }

    public void setItemBackgroundResource(int i10) {
        throw null;
    }

    public void setItemGravity(int i10) {
        throw null;
    }

    public void setItemIconGravity(int i10) {
        throw null;
    }

    public void setItemIconSize(int i10) {
        throw null;
    }

    public void setItemIconSizeRes(int i10) {
        setItemIconSize(getResources().getDimensionPixelSize(i10));
    }

    public void setItemIconTintList(ColorStateList colorStateList) {
        throw null;
    }

    public void setItemPaddingBottom(int i10) {
        throw null;
    }

    public void setItemPaddingTop(int i10) {
        throw null;
    }

    public void setItemRippleColor(ColorStateList colorStateList) {
        throw null;
    }

    public void setItemTextAppearanceActive(int i10) {
        throw null;
    }

    public void setItemTextAppearanceActiveBoldEnabled(boolean z10) {
        throw null;
    }

    public void setItemTextAppearanceInactive(int i10) {
        throw null;
    }

    public void setItemTextColor(ColorStateList colorStateList) {
        throw null;
    }

    public void setLabelFontScalingEnabled(boolean z10) {
        throw null;
    }

    public void setLabelMaxLines(int i10) {
        throw null;
    }

    public void setLabelVisibilityMode(int i10) {
        throw null;
    }

    public void setOnItemReselectedListener(a aVar) {
    }

    public void setOnItemSelectedListener(b bVar) {
    }

    public void setSelectedItemId(int i10) {
        throw null;
    }
}
