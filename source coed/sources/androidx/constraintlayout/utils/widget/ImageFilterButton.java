package androidx.constraintlayout.utils.widget;

import android.graphics.Matrix;
import android.graphics.drawable.Drawable;
import android.widget.ImageView;
import androidx.appcompat.widget.AppCompatImageButton;
import cc.f;

/* JADX INFO: loaded from: classes.dex */
public class ImageFilterButton extends AppCompatImageButton {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f2264d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f2265e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f2266f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Drawable f2267g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Drawable f2268h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f2269i;
    public float j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f2270k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f2271l;

    private void setOverlay(boolean z10) {
    }

    public final void a() {
        if (Float.isNaN(this.f2269i) && Float.isNaN(this.j) && Float.isNaN(this.f2270k) && Float.isNaN(this.f2271l)) {
            return;
        }
        float f10 = Float.isNaN(this.f2269i) ? 0.0f : this.f2269i;
        float f11 = Float.isNaN(this.j) ? 0.0f : this.j;
        float f12 = Float.isNaN(this.f2270k) ? 1.0f : this.f2270k;
        float f13 = Float.isNaN(this.f2271l) ? 0.0f : this.f2271l;
        Matrix matrix = new Matrix();
        matrix.reset();
        float intrinsicWidth = getDrawable().getIntrinsicWidth();
        float intrinsicHeight = getDrawable().getIntrinsicHeight();
        float width = getWidth();
        float height = getHeight();
        float f14 = f12 * (intrinsicWidth * height < intrinsicHeight * width ? width / intrinsicWidth : height / intrinsicHeight);
        matrix.postScale(f14, f14);
        float f15 = intrinsicWidth * f14;
        float f16 = f14 * intrinsicHeight;
        matrix.postTranslate(((((width - f15) * f10) + width) - f15) * 0.5f, ((((height - f16) * f11) + height) - f16) * 0.5f);
        matrix.postRotate(f13, width / 2.0f, height / 2.0f);
        setImageMatrix(matrix);
        setScaleType(ImageView.ScaleType.MATRIX);
    }

    public final void b() {
        if (Float.isNaN(this.f2269i) && Float.isNaN(this.j) && Float.isNaN(this.f2270k) && Float.isNaN(this.f2271l)) {
            setScaleType(ImageView.ScaleType.FIT_CENTER);
        } else {
            a();
        }
    }

    public float getContrast() {
        throw null;
    }

    public float getCrossfade() {
        return this.f2264d;
    }

    public float getImagePanX() {
        return this.f2269i;
    }

    public float getImagePanY() {
        return this.j;
    }

    public float getImageRotate() {
        return this.f2271l;
    }

    public float getImageZoom() {
        return this.f2270k;
    }

    public float getRound() {
        return this.f2266f;
    }

    public float getRoundPercent() {
        return this.f2265e;
    }

    public float getSaturation() {
        throw null;
    }

    public float getWarmth() {
        throw null;
    }

    @Override // android.view.View
    public final void layout(int i10, int i11, int i12, int i13) {
        super.layout(i10, i11, i12, i13);
        a();
    }

    public void setAltImageResource(int i10) {
        this.f2267g = f.d(i10, getContext()).mutate();
        throw null;
    }

    public void setBrightness(float f10) {
        throw null;
    }

    public void setContrast(float f10) {
        throw null;
    }

    public void setCrossfade(float f10) {
        this.f2264d = f10;
    }

    @Override // androidx.appcompat.widget.AppCompatImageButton, android.widget.ImageView
    public void setImageDrawable(Drawable drawable) {
        if (this.f2267g == null || drawable == null) {
            super.setImageDrawable(drawable);
        } else {
            this.f2268h = drawable.mutate();
            throw null;
        }
    }

    public void setImagePanX(float f10) {
        this.f2269i = f10;
        b();
    }

    public void setImagePanY(float f10) {
        this.j = f10;
        b();
    }

    @Override // androidx.appcompat.widget.AppCompatImageButton, android.widget.ImageView
    public void setImageResource(int i10) {
        if (this.f2267g == null) {
            super.setImageResource(i10);
        } else {
            this.f2268h = f.d(i10, getContext()).mutate();
            throw null;
        }
    }

    public void setImageRotate(float f10) {
        this.f2271l = f10;
        b();
    }

    public void setImageZoom(float f10) {
        this.f2270k = f10;
        b();
    }

    public void setRound(float f10) {
        if (Float.isNaN(f10)) {
            this.f2266f = f10;
            float f11 = this.f2265e;
            this.f2265e = -1.0f;
            setRoundPercent(f11);
            return;
        }
        boolean z10 = this.f2266f != f10;
        this.f2266f = f10;
        if (f10 != 0.0f) {
            setClipToOutline(true);
            getWidth();
            getHeight();
            throw null;
        }
        setClipToOutline(false);
        if (z10) {
            invalidateOutline();
        }
    }

    public void setRoundPercent(float f10) {
        boolean z10 = this.f2265e != f10;
        this.f2265e = f10;
        if (f10 != 0.0f) {
            setClipToOutline(true);
            Math.min(getWidth(), getHeight());
            throw null;
        }
        setClipToOutline(false);
        if (z10) {
            invalidateOutline();
        }
    }

    public void setSaturation(float f10) {
        throw null;
    }

    public void setWarmth(float f10) {
        throw null;
    }
}
