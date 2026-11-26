package com.google.android.material.materialswitch;

import a9.c;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.view.View;
import androidx.appcompat.widget.SwitchCompat;
import cc.f;
import l0.a;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class MaterialSwitch extends SwitchCompat {

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public static final int[] f11827j0 = {R.attr.state_with_icon};
    public Drawable T;
    public Drawable U;
    public int V;
    public Drawable W;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public Drawable f11828a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public ColorStateList f11829b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public ColorStateList f11830c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public PorterDuff.Mode f11831d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public ColorStateList f11832e0;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public ColorStateList f11833f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public PorterDuff.Mode f11834g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public int[] f11835h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public int[] f11836i0;

    public static void g(Drawable drawable, ColorStateList colorStateList, int[] iArr, int[] iArr2, float f10) {
        if (drawable == null || colorStateList == null) {
            return;
        }
        drawable.setTint(a.c(colorStateList.getColorForState(iArr, 0), f10, colorStateList.getColorForState(iArr2, 0)));
    }

    public final void e() {
        this.T = c.b(this.T, this.f11829b0, getThumbTintMode(), false);
        this.U = c.b(this.U, this.f11830c0, this.f11831d0, false);
        h();
        Drawable drawable = this.T;
        Drawable drawable2 = this.U;
        int i10 = this.V;
        super.setThumbDrawable(c.a(drawable, drawable2, i10, i10));
        refreshDrawableState();
    }

    public final void f() {
        this.W = c.b(this.W, this.f11832e0, getTrackTintMode(), false);
        this.f11828a0 = c.b(this.f11828a0, this.f11833f0, this.f11834g0, false);
        h();
        Drawable layerDrawable = this.W;
        if (layerDrawable != null && this.f11828a0 != null) {
            layerDrawable = new LayerDrawable(new Drawable[]{this.W, this.f11828a0});
        } else if (layerDrawable == null) {
            layerDrawable = this.f11828a0;
        }
        if (layerDrawable != null) {
            setSwitchMinWidth(layerDrawable.getIntrinsicWidth());
        }
        super.setTrackDrawable(layerDrawable);
    }

    @Override // androidx.appcompat.widget.SwitchCompat
    public Drawable getThumbDrawable() {
        return this.T;
    }

    public Drawable getThumbIconDrawable() {
        return this.U;
    }

    public int getThumbIconSize() {
        return this.V;
    }

    public ColorStateList getThumbIconTintList() {
        return this.f11830c0;
    }

    public PorterDuff.Mode getThumbIconTintMode() {
        return this.f11831d0;
    }

    @Override // androidx.appcompat.widget.SwitchCompat
    public ColorStateList getThumbTintList() {
        return this.f11829b0;
    }

    public Drawable getTrackDecorationDrawable() {
        return this.f11828a0;
    }

    public ColorStateList getTrackDecorationTintList() {
        return this.f11833f0;
    }

    public PorterDuff.Mode getTrackDecorationTintMode() {
        return this.f11834g0;
    }

    @Override // androidx.appcompat.widget.SwitchCompat
    public Drawable getTrackDrawable() {
        return this.W;
    }

    @Override // androidx.appcompat.widget.SwitchCompat
    public ColorStateList getTrackTintList() {
        return this.f11832e0;
    }

    public final void h() {
        if (this.f11829b0 == null && this.f11830c0 == null && this.f11832e0 == null && this.f11833f0 == null) {
            return;
        }
        float thumbPosition = getThumbPosition();
        ColorStateList colorStateList = this.f11829b0;
        if (colorStateList != null) {
            g(this.T, colorStateList, this.f11835h0, this.f11836i0, thumbPosition);
        }
        ColorStateList colorStateList2 = this.f11830c0;
        if (colorStateList2 != null) {
            g(this.U, colorStateList2, this.f11835h0, this.f11836i0, thumbPosition);
        }
        ColorStateList colorStateList3 = this.f11832e0;
        if (colorStateList3 != null) {
            g(this.W, colorStateList3, this.f11835h0, this.f11836i0, thumbPosition);
        }
        ColorStateList colorStateList4 = this.f11833f0;
        if (colorStateList4 != null) {
            g(this.f11828a0, colorStateList4, this.f11835h0, this.f11836i0, thumbPosition);
        }
    }

    @Override // android.view.View
    public final void invalidate() {
        h();
        super.invalidate();
    }

    @Override // androidx.appcompat.widget.SwitchCompat, android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final int[] onCreateDrawableState(int i10) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i10 + 1);
        if (this.U != null) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, f11827j0);
        }
        int[] iArr = new int[iArrOnCreateDrawableState.length];
        int i11 = 0;
        for (int i12 : iArrOnCreateDrawableState) {
            if (i12 != 16842912) {
                iArr[i11] = i12;
                i11++;
            }
        }
        this.f11835h0 = iArr;
        this.f11836i0 = c.c(iArrOnCreateDrawableState);
        return iArrOnCreateDrawableState;
    }

    @Override // androidx.appcompat.widget.SwitchCompat
    public void setThumbDrawable(Drawable drawable) {
        this.T = drawable;
        e();
    }

    public void setThumbIconDrawable(Drawable drawable) {
        this.U = drawable;
        e();
    }

    public void setThumbIconResource(int i10) {
        setThumbIconDrawable(f.d(i10, getContext()));
    }

    public void setThumbIconSize(int i10) {
        if (this.V != i10) {
            this.V = i10;
            e();
        }
    }

    public void setThumbIconTintList(ColorStateList colorStateList) {
        this.f11830c0 = colorStateList;
        e();
    }

    public void setThumbIconTintMode(PorterDuff.Mode mode) {
        this.f11831d0 = mode;
        e();
    }

    @Override // androidx.appcompat.widget.SwitchCompat
    public void setThumbTintList(ColorStateList colorStateList) {
        this.f11829b0 = colorStateList;
        e();
    }

    @Override // androidx.appcompat.widget.SwitchCompat
    public void setThumbTintMode(PorterDuff.Mode mode) {
        super.setThumbTintMode(mode);
        e();
    }

    public void setTrackDecorationDrawable(Drawable drawable) {
        this.f11828a0 = drawable;
        f();
    }

    public void setTrackDecorationResource(int i10) {
        setTrackDecorationDrawable(f.d(i10, getContext()));
    }

    public void setTrackDecorationTintList(ColorStateList colorStateList) {
        this.f11833f0 = colorStateList;
        f();
    }

    public void setTrackDecorationTintMode(PorterDuff.Mode mode) {
        this.f11834g0 = mode;
        f();
    }

    @Override // androidx.appcompat.widget.SwitchCompat
    public void setTrackDrawable(Drawable drawable) {
        this.W = drawable;
        f();
    }

    @Override // androidx.appcompat.widget.SwitchCompat
    public void setTrackTintList(ColorStateList colorStateList) {
        this.f11832e0 = colorStateList;
        f();
    }

    @Override // androidx.appcompat.widget.SwitchCompat
    public void setTrackTintMode(PorterDuff.Mode mode) {
        super.setTrackTintMode(mode);
        f();
    }
}
