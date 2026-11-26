package com.google.android.material.progressindicator;

import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.ProgressBar;
import h9.a;
import h9.b;
import h9.e;
import h9.f;
import h9.g;
import java.util.ArrayList;
import java.util.Arrays;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public abstract class BaseProgressIndicator extends ProgressBar {
    private f<S> getCurrentDrawingDelegate() {
        if (isIndeterminate()) {
            if (getIndeterminateDrawable() == null) {
                return null;
            }
            getIndeterminateDrawable().getClass();
            return null;
        }
        if (getProgressDrawable() == null) {
            return null;
        }
        getProgressDrawable().getClass();
        return null;
    }

    public final boolean a() {
        if (!isAttachedToWindow() || getWindowVisibility() != 0) {
            return false;
        }
        View view = this;
        while (view.getVisibility() == 0) {
            Object parent = view.getParent();
            if (parent == null) {
                return getWindowVisibility() == 0;
            }
            if (!(parent instanceof View)) {
                return true;
            }
            view = (View) parent;
        }
        return false;
    }

    @Override // android.widget.ProgressBar
    public Drawable getCurrentDrawable() {
        return isIndeterminate() ? getIndeterminateDrawable() : getProgressDrawable();
    }

    public int getHideAnimationBehavior() {
        throw null;
    }

    @Override // android.widget.ProgressBar
    public g<S> getIndeterminateDrawable() {
        return (g) super.getIndeterminateDrawable();
    }

    public int[] getIndicatorColor() {
        throw null;
    }

    public int getIndicatorTrackGapSize() {
        throw null;
    }

    @Override // android.widget.ProgressBar
    public b<S> getProgressDrawable() {
        return (b) super.getProgressDrawable();
    }

    public int getShowAnimationBehavior() {
        throw null;
    }

    public int getTrackColor() {
        throw null;
    }

    public int getTrackCornerRadius() {
        throw null;
    }

    public float getTrackCornerRadiusFraction() {
        throw null;
    }

    public int getTrackThickness() {
        throw null;
    }

    public int getWaveAmplitude() {
        throw null;
    }

    public int getWaveSpeed() {
        throw null;
    }

    public int getWavelengthDeterminate() {
        throw null;
    }

    public int getWavelengthIndeterminate() {
        throw null;
    }

    @Override // android.view.View
    public final void invalidate() {
        super.invalidate();
        if (getCurrentDrawable() != null) {
            getCurrentDrawable().invalidateSelf();
        }
    }

    @Override // android.widget.ProgressBar, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (getProgressDrawable() != null && getIndeterminateDrawable() != null) {
            getIndeterminateDrawable();
            throw null;
        }
        if (getProgressDrawable() != null) {
            b progressDrawable = getProgressDrawable();
            if (progressDrawable.f23861c == null) {
                progressDrawable.f23861c = new ArrayList();
            }
            if (!progressDrawable.f23861c.contains(null)) {
                progressDrawable.f23861c.add(null);
            }
        }
        if (getIndeterminateDrawable() != null) {
            g indeterminateDrawable = getIndeterminateDrawable();
            if (indeterminateDrawable.f23861c == null) {
                indeterminateDrawable.f23861c = new ArrayList();
            }
            if (!indeterminateDrawable.f23861c.contains(null)) {
                indeterminateDrawable.f23861c.add(null);
            }
        }
        if (a()) {
            setVisibility(0);
        }
    }

    @Override // android.widget.ProgressBar, android.view.View
    public final void onDetachedFromWindow() {
        removeCallbacks(null);
        removeCallbacks(null);
        ((e) getCurrentDrawable()).getClass();
        throw null;
    }

    @Override // android.widget.ProgressBar, android.view.View
    public final synchronized void onDraw(Canvas canvas) {
        try {
            int iSave = canvas.save();
            if (getPaddingLeft() != 0 || getPaddingTop() != 0) {
                canvas.translate(getPaddingLeft(), getPaddingTop());
            }
            if (getPaddingRight() != 0 || getPaddingBottom() != 0) {
                canvas.clipRect(0, 0, getWidth() - (getPaddingLeft() + getPaddingRight()), getHeight() - (getPaddingTop() + getPaddingBottom()));
            }
            getCurrentDrawable().draw(canvas);
            canvas.restoreToCount(iSave);
        } catch (Throwable th2) {
            throw th2;
        }
    }

    @Override // android.view.View
    public void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        super.onLayout(z10, i10, i11, i12, i13);
        getCurrentDrawingDelegate();
        throw null;
    }

    @Override // android.widget.ProgressBar, android.view.View
    public final synchronized void onMeasure(int i10, int i11) {
        getCurrentDrawingDelegate();
    }

    @Override // android.view.View
    public final void onVisibilityChanged(View view, int i10) {
        super.onVisibilityChanged(view, i10);
    }

    @Override // android.view.View
    public final void onWindowVisibilityChanged(int i10) {
        super.onWindowVisibilityChanged(i10);
    }

    public void setAnimatorDurationScaleProvider(a aVar) {
        if (getProgressDrawable() != null) {
            getProgressDrawable().getClass();
        }
        if (getIndeterminateDrawable() != null) {
            getIndeterminateDrawable().getClass();
        }
    }

    public void setHideAnimationBehavior(int i10) {
        throw null;
    }

    @Override // android.widget.ProgressBar
    public synchronized void setIndeterminate(boolean z10) {
        if (z10 == isIndeterminate()) {
            return;
        }
        if (((e) getCurrentDrawable()) != null) {
            throw null;
        }
        super.setIndeterminate(z10);
        e eVar = (e) getCurrentDrawable();
        if (eVar != null) {
            a();
            throw null;
        }
        if ((eVar instanceof g) && a()) {
            throw null;
        }
    }

    public void setIndeterminateAnimatorDurationScale(float f10) {
        throw null;
    }

    @Override // android.widget.ProgressBar
    public void setIndeterminateDrawable(Drawable drawable) {
        if (drawable instanceof g) {
            throw null;
        }
        super.setIndeterminateDrawable(drawable);
    }

    public void setIndicatorColor(int... iArr) {
        if (iArr.length == 0) {
            iArr = new int[]{ah.a.e(getContext(), R.attr.colorPrimary, -1)};
        }
        if (!Arrays.equals(getIndicatorColor(), iArr)) {
            throw null;
        }
    }

    public void setIndicatorTrackGapSize(int i10) {
        throw null;
    }

    @Override // android.widget.ProgressBar
    public synchronized void setProgress(int i10) {
        if (isIndeterminate()) {
            return;
        }
        if (!isIndeterminate()) {
            super.setProgress(i10);
            if (getProgressDrawable() != null) {
                getProgressDrawable().getClass();
                throw null;
            }
        } else if (getProgressDrawable() != null) {
            if (getIndeterminateDrawable().isVisible()) {
                getContext().getContentResolver();
                throw null;
            }
            getIndeterminateDrawable();
            throw null;
        }
    }

    @Override // android.widget.ProgressBar
    public void setProgressDrawable(Drawable drawable) {
        if (drawable instanceof b) {
            throw null;
        }
        super.setProgressDrawable(drawable);
    }

    public void setShowAnimationBehavior(int i10) {
        throw null;
    }

    public void setTrackColor(int i10) {
        throw null;
    }

    public void setTrackCornerRadius(int i10) {
        throw null;
    }

    public void setTrackCornerRadiusFraction(float f10) {
        throw null;
    }

    public void setTrackThickness(int i10) {
        throw null;
    }

    public void setVisibilityAfterHide(int i10) {
        if (i10 != 0 && i10 != 4 && i10 != 8) {
            throw new IllegalArgumentException("The component's visibility must be one of VISIBLE, INVISIBLE, and GONE defined in View.");
        }
    }

    public void setWaveAmplitude(int i10) {
        throw null;
    }

    public void setWaveSpeed(int i10) {
        throw null;
    }

    public void setWavelength(int i10) {
        setWavelengthDeterminate(i10);
        setWavelengthIndeterminate(i10);
    }

    public void setWavelengthDeterminate(int i10) {
        throw null;
    }

    public void setWavelengthIndeterminate(int i10) {
        throw null;
    }
}
