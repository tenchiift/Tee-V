package androidx.constraintlayout.utils.widget;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Typeface;
import android.util.TypedValue;
import android.view.View;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class MotionLabel extends View {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f2282a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f2283b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f2284c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f2285d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f2286e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f2287f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public String f2288g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f2289h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f2290i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f2291k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f2292l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f2293m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public float f2294n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f2295o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public float f2296p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public float f2297q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public float f2298r;

    private float getHorizontalOffset() {
        Float.isNaN(this.f2287f);
        this.f2288g.length();
        throw null;
    }

    private float getVerticalOffset() {
        Float.isNaN(this.f2287f);
        throw null;
    }

    private void setUpTheme(Context context) {
        context.getTheme().resolveAttribute(R.attr.colorPrimary, new TypedValue(), true);
        throw null;
    }

    public final void a() {
        Float.isNaN(this.f2295o);
        Float.isNaN(this.f2296p);
        Float.isNaN(this.f2297q);
        Float.isNaN(this.f2298r);
        throw null;
    }

    public float getRound() {
        return this.f2285d;
    }

    public float getRoundPercent() {
        return this.f2284c;
    }

    public float getScaleFromTextSize() {
        return this.f2287f;
    }

    public float getTextBackgroundPanX() {
        return this.f2295o;
    }

    public float getTextBackgroundPanY() {
        return this.f2296p;
    }

    public float getTextBackgroundRotate() {
        return this.f2298r;
    }

    public float getTextBackgroundZoom() {
        return this.f2297q;
    }

    public int getTextOutlineColor() {
        return this.f2282a;
    }

    public float getTextPanX() {
        return this.f2293m;
    }

    public float getTextPanY() {
        return this.f2294n;
    }

    public float getTextureHeight() {
        return this.f2291k;
    }

    public float getTextureWidth() {
        return this.f2292l;
    }

    public Typeface getTypeface() {
        throw null;
    }

    @Override // android.view.View
    public final void layout(int i10, int i11, int i12, int i13) {
        super.layout(i10, i11, i12, i13);
        boolean zIsNaN = Float.isNaN(this.f2287f);
        float f10 = zIsNaN ? 1.0f : this.f2286e / this.f2287f;
        boolean z10 = this.f2283b;
        if (z10 || !zIsNaN) {
            if (z10 || f10 != 1.0f) {
                throw null;
            }
        }
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        float f10 = Float.isNaN(this.f2287f) ? 1.0f : this.f2286e / this.f2287f;
        super.onDraw(canvas);
        boolean z10 = this.f2283b;
        if (!z10 && f10 == 1.0f) {
            canvas.drawText(this.f2288g, 0.0f + this.f2289h + getHorizontalOffset(), this.f2290i + getVerticalOffset(), null);
        } else {
            if (z10) {
                throw null;
            }
            getHorizontalOffset();
            getVerticalOffset();
            throw null;
        }
    }

    @Override // android.view.View
    public final void onMeasure(int i10, int i11) {
        int mode = View.MeasureSpec.getMode(i10);
        int mode2 = View.MeasureSpec.getMode(i11);
        int size = View.MeasureSpec.getSize(i10);
        int size2 = View.MeasureSpec.getSize(i11);
        this.f2289h = getPaddingLeft();
        getPaddingRight();
        this.f2290i = getPaddingTop();
        getPaddingBottom();
        if (mode == 1073741824 && mode2 == 1073741824) {
            setMeasuredDimension(size, size2);
        } else {
            this.f2288g.getClass();
            throw null;
        }
    }

    @SuppressLint({"RtlHardcoded"})
    public void setGravity(int i10) {
        if ((i10 & 8388615) == 0) {
            i10 |= 8388611;
        }
        if ((i10 & 112) == 0) {
            i10 |= 48;
        }
        if (i10 != this.j) {
            invalidate();
        }
        this.j = i10;
        int i11 = i10 & 112;
        if (i11 == 48) {
            this.f2294n = -1.0f;
        } else if (i11 != 80) {
            this.f2294n = 0.0f;
        } else {
            this.f2294n = 1.0f;
        }
        int i12 = i10 & 8388615;
        if (i12 != 3) {
            if (i12 != 5) {
                if (i12 != 8388611) {
                    if (i12 != 8388613) {
                        this.f2293m = 0.0f;
                        return;
                    }
                }
            }
            this.f2293m = 1.0f;
            return;
        }
        this.f2293m = -1.0f;
    }

    public void setRound(float f10) {
        if (Float.isNaN(f10)) {
            this.f2285d = f10;
            float f11 = this.f2284c;
            this.f2284c = -1.0f;
            setRoundPercent(f11);
            return;
        }
        boolean z10 = this.f2285d != f10;
        this.f2285d = f10;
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
        boolean z10 = this.f2284c != f10;
        this.f2284c = f10;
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

    public void setScaleFromTextSize(float f10) {
        this.f2287f = f10;
    }

    public void setText(CharSequence charSequence) {
        this.f2288g = charSequence.toString();
        invalidate();
    }

    public void setTextBackgroundPanX(float f10) {
        this.f2295o = f10;
        a();
        throw null;
    }

    public void setTextBackgroundPanY(float f10) {
        this.f2296p = f10;
        a();
        throw null;
    }

    public void setTextBackgroundRotate(float f10) {
        this.f2298r = f10;
        a();
        throw null;
    }

    public void setTextBackgroundZoom(float f10) {
        this.f2297q = f10;
        a();
        throw null;
    }

    public void setTextFillColor(int i10) {
        invalidate();
    }

    public void setTextOutlineColor(int i10) {
        this.f2282a = i10;
        this.f2283b = true;
        invalidate();
    }

    public void setTextOutlineThickness(float f10) {
        this.f2283b = true;
        if (Float.isNaN(f10)) {
            this.f2283b = false;
        }
        invalidate();
    }

    public void setTextPanX(float f10) {
        this.f2293m = f10;
        invalidate();
    }

    public void setTextPanY(float f10) {
        this.f2294n = f10;
        invalidate();
    }

    public void setTextSize(float f10) {
        this.f2286e = f10;
        Float.isNaN(this.f2287f);
        throw null;
    }

    public void setTextureHeight(float f10) {
        this.f2291k = f10;
        a();
        throw null;
    }

    public void setTextureWidth(float f10) {
        this.f2292l = f10;
        a();
        throw null;
    }

    public void setTypeface(Typeface typeface) {
        throw null;
    }
}
