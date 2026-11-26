package com.google.android.gms.cast.framework.internal.featurehighlight;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.drawable.Drawable;
import androidx.annotation.Keep;

/* JADX INFO: loaded from: classes.dex */
class OuterHighlightDrawable extends Drawable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float f10536a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f10537b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f10538c;

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        canvas.drawCircle(this.f10537b + 0.0f, this.f10538c + 0.0f, 0.0f * this.f10536a, null);
    }

    @Override // android.graphics.drawable.Drawable
    public final int getAlpha() {
        throw null;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i10) {
        throw null;
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        throw null;
    }

    @Keep
    public void setScale(float f10) {
        this.f10536a = f10;
        invalidateSelf();
    }

    @Keep
    public void setTranslationX(float f10) {
        this.f10537b = f10;
        invalidateSelf();
    }

    @Keep
    public void setTranslationY(float f10) {
        this.f10538c = f10;
        invalidateSelf();
    }
}
