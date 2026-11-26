package com.google.android.gms.cast.framework.internal.featurehighlight;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.drawable.Drawable;
import androidx.annotation.Keep;

/* JADX INFO: loaded from: classes.dex */
class InnerZoneDrawable extends Drawable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float f10534a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f10535b;

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        if (this.f10535b > 0.0f) {
            throw null;
        }
        canvas.drawCircle(0.0f, 0.0f, this.f10534a * 0.0f, null);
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
    public void setPulseAlpha(float f10) {
        this.f10535b = f10;
        invalidateSelf();
    }

    @Keep
    public void setPulseScale(float f10) {
        invalidateSelf();
    }

    @Keep
    public void setScale(float f10) {
        this.f10534a = f10;
        invalidateSelf();
    }
}
