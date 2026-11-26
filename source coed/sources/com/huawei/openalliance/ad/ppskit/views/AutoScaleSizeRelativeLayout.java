package com.huawei.openalliance.ad.ppskit.views;

import android.annotation.TargetApi;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RelativeLayout;

/* JADX INFO: loaded from: classes3.dex */
public class AutoScaleSizeRelativeLayout extends RelativeLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Float f18922a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final RectF f18923b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private float f18924c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Path f18925d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f18926e;

    public AutoScaleSizeRelativeLayout(Context context) {
        super(context);
        this.f18923b = new RectF();
        this.f18924c = 0.0f;
        this.f18926e = true;
        a(context, null);
    }

    public AutoScaleSizeRelativeLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f18923b = new RectF();
        this.f18924c = 0.0f;
        this.f18926e = true;
        a(context, attributeSet);
    }

    public AutoScaleSizeRelativeLayout(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f18923b = new RectF();
        this.f18924c = 0.0f;
        this.f18926e = true;
        a(context, attributeSet);
    }

    @TargetApi(21)
    public AutoScaleSizeRelativeLayout(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.f18923b = new RectF();
        this.f18924c = 0.0f;
        this.f18926e = true;
        a(context, attributeSet);
    }

    private void a(Context context, AttributeSet attributeSet) {
        TypedArray typedArrayObtainStyledAttributes;
        if (attributeSet != null && (typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ga.d.f23387e)) != null) {
            try {
                this.f18924c = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
                typedArrayObtainStyledAttributes.recycle();
            } catch (Throwable th2) {
                typedArrayObtainStyledAttributes.recycle();
                throw th2;
            }
        }
        setWillNotDraw(false);
        this.f18925d = new Path();
    }

    private void f() {
        this.f18925d.reset();
        Path path = this.f18925d;
        RectF rectF = this.f18923b;
        float f10 = this.f18924c;
        path.addRoundRect(rectF, f10, f10, Path.Direction.CW);
    }

    @Override // android.view.View
    public void draw(Canvas canvas) {
        if (this.f18924c > 0.01f) {
            canvas.clipPath(this.f18925d);
        }
        super.draw(canvas);
    }

    public float getRatio() {
        Float f10 = this.f18922a;
        if (f10 != null) {
            return f10.floatValue();
        }
        return 0.0f;
    }

    @Override // android.widget.RelativeLayout, android.view.ViewGroup, android.view.View
    public void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        super.onLayout(z10, i10, i11, i12, i13);
        this.f18923b.set(0.0f, 0.0f, getMeasuredWidth(), getMeasuredHeight());
        f();
    }

    @Override // android.widget.RelativeLayout, android.view.View
    public void onMeasure(int i10, int i11) {
        int iFloatValue;
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (!this.f18926e && layoutParams != null && layoutParams.width == -1 && layoutParams.height == -1) {
            super.onMeasure(i10, i11);
            return;
        }
        Float f10 = this.f18922a;
        if (f10 != null && f10.floatValue() > 0.01f) {
            int size = View.MeasureSpec.getSize(i10);
            int size2 = View.MeasureSpec.getSize(i11);
            if (View.MeasureSpec.getMode(i11) == 1073741824 || (size > 0 && size2 > 0)) {
                float f11 = size * 1.0f;
                float f12 = size2;
                if (f11 / f12 > this.f18922a.floatValue()) {
                    size = (int) (this.f18922a.floatValue() * f12);
                } else {
                    size2 = (int) (f11 / this.f18922a.floatValue());
                }
                iFloatValue = size2;
            } else {
                iFloatValue = (int) ((size * 1.0f) / this.f18922a.floatValue());
            }
            i10 = View.MeasureSpec.makeMeasureSpec(size, 1073741824);
            i11 = View.MeasureSpec.makeMeasureSpec(iFloatValue, 1073741824);
        }
        super.onMeasure(i10, i11);
    }

    public void setRatio(Float f10) {
        this.f18922a = f10;
    }

    public void setRectCornerRadius(float f10) {
        this.f18924c = f10;
        f();
        postInvalidate();
    }

    public void setUseRatioInMatchParentMode(boolean z10) {
        this.f18926e = z10;
    }
}
