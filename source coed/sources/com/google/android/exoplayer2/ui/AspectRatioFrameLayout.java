package com.google.android.exoplayer2.ui;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import android.widget.FrameLayout;

/* JADX INFO: loaded from: classes.dex */
public final class AspectRatioFrameLayout extends FrameLayout {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ int f10100d = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f10101a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f10102b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f10103c;

    public interface a {
    }

    public final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f10104a;

        public b() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            this.f10104a = false;
            int i10 = AspectRatioFrameLayout.f10100d;
            AspectRatioFrameLayout.this.getClass();
        }
    }

    public AspectRatioFrameLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f10103c = 0;
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = context.getTheme().obtainStyledAttributes(attributeSet, e.f10224a, 0, 0);
            try {
                this.f10103c = typedArrayObtainStyledAttributes.getInt(0, 0);
                typedArrayObtainStyledAttributes.recycle();
            } catch (Throwable th2) {
                typedArrayObtainStyledAttributes.recycle();
                throw th2;
            }
        }
        this.f10101a = new b();
    }

    public int getResizeMode() {
        return this.f10103c;
    }

    @Override // android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i10, int i11) {
        float f10;
        float f11;
        super.onMeasure(i10, i11);
        if (this.f10102b <= 0.0f) {
            return;
        }
        int measuredWidth = getMeasuredWidth();
        int measuredHeight = getMeasuredHeight();
        float f12 = measuredWidth;
        float f13 = measuredHeight;
        float f14 = (this.f10102b / (f12 / f13)) - 1.0f;
        float fAbs = Math.abs(f14);
        b bVar = this.f10101a;
        if (fAbs <= 0.01f) {
            if (bVar.f10104a) {
                return;
            }
            bVar.f10104a = true;
            AspectRatioFrameLayout.this.post(bVar);
            return;
        }
        int i12 = this.f10103c;
        if (i12 != 0) {
            if (i12 != 1) {
                if (i12 == 2) {
                    f10 = this.f10102b;
                } else if (i12 == 4) {
                    if (f14 > 0.0f) {
                        f10 = this.f10102b;
                    } else {
                        f11 = this.f10102b;
                    }
                }
                measuredWidth = (int) (f13 * f10);
            } else {
                f11 = this.f10102b;
            }
            measuredHeight = (int) (f12 / f11);
        } else if (f14 > 0.0f) {
            f11 = this.f10102b;
            measuredHeight = (int) (f12 / f11);
        } else {
            f10 = this.f10102b;
            measuredWidth = (int) (f13 * f10);
        }
        if (!bVar.f10104a) {
            bVar.f10104a = true;
            AspectRatioFrameLayout.this.post(bVar);
        }
        super.onMeasure(View.MeasureSpec.makeMeasureSpec(measuredWidth, 1073741824), View.MeasureSpec.makeMeasureSpec(measuredHeight, 1073741824));
    }

    public void setAspectRatio(float f10) {
        if (this.f10102b != f10) {
            this.f10102b = f10;
            requestLayout();
        }
    }

    public void setAspectRatioListener(a aVar) {
    }

    public void setResizeMode(int i10) {
        if (this.f10103c != i10) {
            this.f10103c = i10;
            requestLayout();
        }
    }
}
