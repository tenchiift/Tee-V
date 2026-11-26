package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class n extends l {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final AppCompatSeekBar f2099d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Drawable f2100e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public ColorStateList f2101f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public PorterDuff.Mode f2102g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f2103h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f2104i;

    public n(AppCompatSeekBar appCompatSeekBar) {
        super(appCompatSeekBar);
        this.f2101f = null;
        this.f2102g = null;
        this.f2103h = false;
        this.f2104i = false;
        this.f2099d = appCompatSeekBar;
    }

    @Override // androidx.appcompat.widget.l
    public final void a(AttributeSet attributeSet, int i10) {
        super.a(attributeSet, R.attr.seekBarStyle);
        AppCompatSeekBar appCompatSeekBar = this.f2099d;
        Context context = appCompatSeekBar.getContext();
        int[] iArr = i.a.f24163g;
        q0 q0VarE = q0.e(context, attributeSet, iArr, R.attr.seekBarStyle);
        TypedArray typedArray = q0VarE.f2114b;
        t0.i0.p(appCompatSeekBar, appCompatSeekBar.getContext(), iArr, attributeSet, q0VarE.f2114b, R.attr.seekBarStyle);
        Drawable drawableC = q0VarE.c(0);
        if (drawableC != null) {
            appCompatSeekBar.setThumb(drawableC);
        }
        Drawable drawableB = q0VarE.b(1);
        Drawable drawable = this.f2100e;
        if (drawable != null) {
            drawable.setCallback(null);
        }
        this.f2100e = drawableB;
        if (drawableB != null) {
            drawableB.setCallback(appCompatSeekBar);
            m0.a.c(drawableB, appCompatSeekBar.getLayoutDirection());
            if (drawableB.isStateful()) {
                drawableB.setState(appCompatSeekBar.getDrawableState());
            }
            c();
        }
        appCompatSeekBar.invalidate();
        if (typedArray.hasValue(3)) {
            this.f2102g = b0.c(typedArray.getInt(3, -1), this.f2102g);
            this.f2104i = true;
        }
        if (typedArray.hasValue(2)) {
            this.f2101f = q0VarE.a(2);
            this.f2103h = true;
        }
        q0VarE.f();
        c();
    }

    public final void c() {
        Drawable drawable = this.f2100e;
        if (drawable != null) {
            if (this.f2103h || this.f2104i) {
                Drawable drawableG = m0.a.g(drawable.mutate());
                this.f2100e = drawableG;
                if (this.f2103h) {
                    drawableG.setTintList(this.f2101f);
                }
                if (this.f2104i) {
                    this.f2100e.setTintMode(this.f2102g);
                }
                if (this.f2100e.isStateful()) {
                    this.f2100e.setState(this.f2099d.getDrawableState());
                }
            }
        }
    }

    public final void d(Canvas canvas) {
        if (this.f2100e != null) {
            AppCompatSeekBar appCompatSeekBar = this.f2099d;
            int max = appCompatSeekBar.getMax();
            if (max > 1) {
                int intrinsicWidth = this.f2100e.getIntrinsicWidth();
                int intrinsicHeight = this.f2100e.getIntrinsicHeight();
                int i10 = intrinsicWidth >= 0 ? intrinsicWidth / 2 : 1;
                int i11 = intrinsicHeight >= 0 ? intrinsicHeight / 2 : 1;
                this.f2100e.setBounds(-i10, -i11, i10, i11);
                float width = ((appCompatSeekBar.getWidth() - appCompatSeekBar.getPaddingLeft()) - appCompatSeekBar.getPaddingRight()) / max;
                int iSave = canvas.save();
                canvas.translate(appCompatSeekBar.getPaddingLeft(), appCompatSeekBar.getHeight() / 2);
                for (int i12 = 0; i12 <= max; i12++) {
                    this.f2100e.draw(canvas);
                    canvas.translate(width, 0.0f);
                }
                canvas.restoreToCount(iSave);
            }
        }
    }
}
