package com.google.android.material.appbar;

import android.animation.TimeInterpolator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import org.iq80.snappy.SnappyFramed;
import p8.f;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class CollapsingToolbarLayout extends FrameLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public View f11302a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f11303b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f11304c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f11305d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11306e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f11307f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f11308g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f11309h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Drawable f11310i;
    public Drawable j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f11311k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f11312l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f11313m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f11314n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f11315o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f11316p;

    public static class a extends FrameLayout.LayoutParams {
    }

    public interface b {
    }

    public static f a(View view) {
        f fVar = (f) view.getTag(R.id.view_offset_helper);
        if (fVar != null) {
            return fVar;
        }
        f fVar2 = new f(view);
        view.setTag(R.id.view_offset_helper, fVar2);
        return fVar2;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0021  */
    private int getDefaultContentScrimColorForTitleCollapseFadeMode() {
        ColorStateList colorStateListValueOf;
        Context context = getContext();
        TypedValue typedValueA = i9.b.a(R.attr.colorSurfaceContainer, context);
        if (typedValueA != null) {
            int i10 = typedValueA.resourceId;
            if (i10 != 0) {
                colorStateListValueOf = j0.a.c(i10, context);
            } else {
                int i11 = typedValueA.data;
                if (i11 != 0) {
                    colorStateListValueOf = ColorStateList.valueOf(i11);
                } else {
                    colorStateListValueOf = null;
                }
            }
        } else {
            colorStateListValueOf = null;
        }
        if (colorStateListValueOf != null) {
            return colorStateListValueOf.getDefaultColor();
        }
        getResources().getDimension(R.dimen.design_appbar_elevation);
        throw null;
    }

    public final void b() {
        if (this.f11310i == null && this.j == null) {
            return;
        }
        setScrimsShown(getHeight() + 0 < getScrimVisibleHeightTrigger());
    }

    public final void c() {
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof a;
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
        super.draw(canvas);
        Drawable drawable = this.f11310i;
        if (drawable != null && this.f11311k > 0) {
            drawable.mutate().setAlpha(this.f11311k);
            this.f11310i.draw(canvas);
        }
        if (this.f11308g && this.f11309h) {
            throw null;
        }
    }

    @Override // android.view.ViewGroup
    public final boolean drawChild(Canvas canvas, View view, long j) {
        boolean z10;
        Drawable drawable = this.f11310i;
        if (drawable == null || this.f11311k <= 0 || view != null) {
            z10 = false;
        } else {
            int width = getWidth();
            int height = getHeight();
            if (this.f11315o == 1 && view != null && this.f11308g) {
                height = view.getBottom();
            }
            drawable.setBounds(0, 0, width, height);
            this.f11310i.mutate().setAlpha(this.f11311k);
            this.f11310i.draw(canvas);
            z10 = true;
        }
        return super.drawChild(canvas, view, j) || z10;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        int[] drawableState = getDrawableState();
        Drawable drawable = this.j;
        boolean state = (drawable == null || !drawable.isStateful()) ? false : drawable.setState(drawableState);
        Drawable drawable2 = this.f11310i;
        if (drawable2 != null && drawable2.isStateful()) {
            state |= drawable2.setState(drawableState);
        }
        if (state) {
            invalidate();
        }
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new a(-1, -1);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public final FrameLayout.LayoutParams generateDefaultLayoutParams() {
        return new a(-1, -1);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new a(layoutParams);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public final FrameLayout.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        Context context = getContext();
        a aVar = new a(context, attributeSet);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, n8.a.f28932h);
        typedArrayObtainStyledAttributes.getInt(0, 0);
        typedArrayObtainStyledAttributes.getFloat(1, 0.5f);
        typedArrayObtainStyledAttributes.recycle();
        return aVar;
    }

    public float getCollapsedSubtitleTextSize() {
        throw null;
    }

    public Typeface getCollapsedSubtitleTypeface() {
        throw null;
    }

    public int getCollapsedTitleGravity() {
        throw null;
    }

    public float getCollapsedTitleTextSize() {
        throw null;
    }

    public Typeface getCollapsedTitleTypeface() {
        throw null;
    }

    public Drawable getContentScrim() {
        return this.f11310i;
    }

    public float getExpandedSubtitleTextSize() {
        throw null;
    }

    public Typeface getExpandedSubtitleTypeface() {
        throw null;
    }

    public int getExpandedTitleGravity() {
        throw null;
    }

    public int getExpandedTitleMarginBottom() {
        return this.f11306e;
    }

    public int getExpandedTitleMarginEnd() {
        return this.f11305d;
    }

    public int getExpandedTitleMarginStart() {
        return this.f11303b;
    }

    public int getExpandedTitleMarginTop() {
        return this.f11304c;
    }

    public int getExpandedTitleSpacing() {
        return this.f11307f;
    }

    public float getExpandedTitleTextSize() {
        throw null;
    }

    public Typeface getExpandedTitleTypeface() {
        throw null;
    }

    public int getHyphenationFrequency() {
        throw null;
    }

    public int getLineCount() {
        throw null;
    }

    public float getLineSpacingAdd() {
        throw null;
    }

    public float getLineSpacingMultiplier() {
        throw null;
    }

    public int getMaxLines() {
        throw null;
    }

    public int getScrimAlpha() {
        return this.f11311k;
    }

    public long getScrimAnimationDuration() {
        return this.f11313m;
    }

    public int getScrimVisibleHeightTrigger() {
        int i10 = this.f11314n;
        if (i10 >= 0) {
            return i10;
        }
        int minimumHeight = getMinimumHeight();
        return minimumHeight > 0 ? Math.min(minimumHeight * 2, getHeight()) : getHeight() / 3;
    }

    public Drawable getStatusBarScrim() {
        return this.j;
    }

    public CharSequence getSubtitle() {
        if (this.f11308g) {
            throw null;
        }
        return null;
    }

    public CharSequence getTitle() {
        if (this.f11308g) {
            throw null;
        }
        return null;
    }

    public int getTitleCollapseMode() {
        return this.f11315o;
    }

    public TimeInterpolator getTitlePositionInterpolator() {
        throw null;
    }

    public TextUtils.TruncateAt getTitleTextEllipsize() {
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        ViewParent parent = getParent();
        if (parent instanceof AppBarLayout) {
            AppBarLayout appBarLayout = (AppBarLayout) parent;
            if (this.f11315o == 1) {
                appBarLayout.setLiftOnScroll(false);
            }
            setFitsSystemWindows(appBarLayout.getFitsSystemWindows());
            throw null;
        }
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        if (getParent() instanceof AppBarLayout) {
            throw null;
        }
        super.onDetachedFromWindow();
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        super.onLayout(z10, i10, i11, i12, i13);
        int childCount = getChildCount();
        for (int i14 = 0; i14 < childCount; i14++) {
            f fVarA = a(getChildAt(i14));
            View view = fVarA.f30898a;
            fVarA.f30899b = view.getTop();
            fVarA.f30900c = view.getLeft();
        }
        if (this.f11308g) {
            boolean z11 = this.f11302a.isAttachedToWindow() && this.f11302a.getVisibility() == 0;
            this.f11309h = z11;
            if (z11) {
                getLayoutDirection();
                a(null);
                throw null;
            }
        }
        c();
        b();
        int childCount2 = getChildCount();
        for (int i15 = 0; i15 < childCount2; i15++) {
            a(getChildAt(i15)).a();
        }
    }

    @Override // android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i10, int i11) {
        super.onMeasure(i10, i11);
        if (View.MeasureSpec.getMode(i11) != 0) {
            boolean z10 = this.f11316p;
        }
        c();
        if (this.f11308g) {
            throw null;
        }
    }

    @Override // android.view.View
    public final void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        Drawable drawable = this.f11310i;
        if (drawable != null) {
            drawable.setBounds(0, 0, i10, i11);
        }
    }

    public void setCollapsedSubtitleTextAppearance(int i10) {
        throw null;
    }

    public void setCollapsedSubtitleTextColor(int i10) {
        setCollapsedSubtitleTextColor(ColorStateList.valueOf(i10));
    }

    public void setCollapsedSubtitleTextColor(ColorStateList colorStateList) {
        throw null;
    }

    public void setCollapsedSubtitleTextSize(float f10) {
        throw null;
    }

    public void setCollapsedSubtitleTypeface(Typeface typeface) {
        throw null;
    }

    public void setCollapsedTitleGravity(int i10) {
        throw null;
    }

    public void setCollapsedTitleTextAppearance(int i10) {
        throw null;
    }

    public void setCollapsedTitleTextColor(int i10) {
        setCollapsedTitleTextColor(ColorStateList.valueOf(i10));
    }

    public void setCollapsedTitleTextColor(ColorStateList colorStateList) {
        throw null;
    }

    public void setCollapsedTitleTextSize(float f10) {
        throw null;
    }

    public void setCollapsedTitleTypeface(Typeface typeface) {
        throw null;
    }

    public void setContentScrim(Drawable drawable) {
        Drawable drawable2 = this.f11310i;
        if (drawable2 != drawable) {
            if (drawable2 != null) {
                drawable2.setCallback(null);
            }
            Drawable drawableMutate = drawable != null ? drawable.mutate() : null;
            this.f11310i = drawableMutate;
            if (drawableMutate != null) {
                drawableMutate.setBounds(0, 0, getWidth(), getHeight());
                this.f11310i.setCallback(this);
                this.f11310i.setAlpha(this.f11311k);
            }
            postInvalidateOnAnimation();
        }
    }

    public void setContentScrimColor(int i10) {
        setContentScrim(new ColorDrawable(i10));
    }

    public void setContentScrimResource(int i10) {
        setContentScrim(getContext().getDrawable(i10));
    }

    public void setExpandedSubtitleColor(int i10) {
        setExpandedSubtitleTextColor(ColorStateList.valueOf(i10));
    }

    public void setExpandedSubtitleTextAppearance(int i10) {
        throw null;
    }

    public void setExpandedSubtitleTextColor(ColorStateList colorStateList) {
        throw null;
    }

    public void setExpandedSubtitleTextSize(float f10) {
        throw null;
    }

    public void setExpandedSubtitleTypeface(Typeface typeface) {
        throw null;
    }

    public void setExpandedTitleColor(int i10) {
        setExpandedTitleTextColor(ColorStateList.valueOf(i10));
    }

    public void setExpandedTitleGravity(int i10) {
        throw null;
    }

    public void setExpandedTitleMarginBottom(int i10) {
        this.f11306e = i10;
        requestLayout();
    }

    public void setExpandedTitleMarginEnd(int i10) {
        this.f11305d = i10;
        requestLayout();
    }

    public void setExpandedTitleMarginStart(int i10) {
        this.f11303b = i10;
        requestLayout();
    }

    public void setExpandedTitleMarginTop(int i10) {
        this.f11304c = i10;
        requestLayout();
    }

    public void setExpandedTitleSpacing(int i10) {
        this.f11307f = i10;
        requestLayout();
    }

    public void setExpandedTitleTextAppearance(int i10) {
        throw null;
    }

    public void setExpandedTitleTextColor(ColorStateList colorStateList) {
        throw null;
    }

    public void setExpandedTitleTextSize(float f10) {
        throw null;
    }

    public void setExpandedTitleTypeface(Typeface typeface) {
        throw null;
    }

    public void setExtraMultilineHeightEnabled(boolean z10) {
    }

    public void setForceApplySystemWindowInsetTop(boolean z10) {
        this.f11316p = z10;
    }

    public void setHyphenationFrequency(int i10) {
        throw null;
    }

    public void setLineSpacingAdd(float f10) {
        throw null;
    }

    public void setLineSpacingMultiplier(float f10) {
        throw null;
    }

    public void setMaxLines(int i10) {
        throw null;
    }

    public void setRtlTextDirectionHeuristicsEnabled(boolean z10) {
        throw null;
    }

    public void setScrimAlpha(int i10) {
        if (i10 != this.f11311k) {
            this.f11311k = i10;
            postInvalidateOnAnimation();
        }
    }

    public void setScrimAnimationDuration(long j) {
        this.f11313m = j;
    }

    public void setScrimVisibleHeightTrigger(int i10) {
        if (this.f11314n != i10) {
            this.f11314n = i10;
            b();
        }
    }

    public void setScrimsShown(boolean z10) {
        boolean z11 = isLaidOut() && !isInEditMode();
        if (this.f11312l != z10) {
            if (z11) {
                throw null;
            }
            setScrimAlpha(z10 ? SnappyFramed.STREAM_IDENTIFIER_FLAG : 0);
            this.f11312l = z10;
        }
    }

    public void setStaticLayoutBuilderConfigurer(b bVar) {
        throw null;
    }

    public void setStatusBarScrim(Drawable drawable) {
        Drawable drawable2 = this.j;
        if (drawable2 != drawable) {
            if (drawable2 != null) {
                drawable2.setCallback(null);
            }
            Drawable drawableMutate = drawable != null ? drawable.mutate() : null;
            this.j = drawableMutate;
            if (drawableMutate != null) {
                if (drawableMutate.isStateful()) {
                    this.j.setState(getDrawableState());
                }
                m0.a.c(this.j, getLayoutDirection());
                this.j.setVisible(getVisibility() == 0, false);
                this.j.setCallback(this);
                this.j.setAlpha(this.f11311k);
            }
            postInvalidateOnAnimation();
        }
    }

    public void setStatusBarScrimColor(int i10) {
        setStatusBarScrim(new ColorDrawable(i10));
    }

    public void setStatusBarScrimResource(int i10) {
        setStatusBarScrim(getContext().getDrawable(i10));
    }

    public void setSubtitle(CharSequence charSequence) {
        throw null;
    }

    public void setTitle(CharSequence charSequence) {
        throw null;
    }

    public void setTitleCollapseMode(int i10) {
        this.f11315o = i10;
        throw null;
    }

    public void setTitleEllipsize(TextUtils.TruncateAt truncateAt) {
        throw null;
    }

    public void setTitleEnabled(boolean z10) {
        if (z10 != this.f11308g) {
            this.f11308g = z10;
            setContentDescription(getTitle());
            if (!this.f11308g) {
                ViewParent parent = this.f11302a.getParent();
                if (parent instanceof ViewGroup) {
                    ((ViewGroup) parent).removeView(this.f11302a);
                }
            }
            requestLayout();
        }
    }

    public void setTitlePositionInterpolator(TimeInterpolator timeInterpolator) {
        throw null;
    }

    @Override // android.view.View
    public void setVisibility(int i10) {
        super.setVisibility(i10);
        boolean z10 = i10 == 0;
        Drawable drawable = this.j;
        if (drawable != null && drawable.isVisible() != z10) {
            this.j.setVisible(z10, false);
        }
        Drawable drawable2 = this.f11310i;
        if (drawable2 == null || drawable2.isVisible() == z10) {
            return;
        }
        this.f11310i.setVisible(z10, false);
    }

    @Override // android.view.View
    public final boolean verifyDrawable(Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == this.f11310i || drawable == this.j;
    }
}
