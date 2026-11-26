package com.google.android.material.timepicker;

import android.animation.ValueAnimator;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import d9.m;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
class ClockHandView extends View {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final /* synthetic */ int f12279n = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ValueAnimator f12280a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f12281b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f12282c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f12283d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f12284e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Paint f12285f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final RectF f12286g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f12287h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f12288i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public double f12289k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f12290l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f12291m;

    public interface a {
        void a(float f10);
    }

    public ClockHandView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, R.attr.materialClockStyle);
        ValueAnimator valueAnimator = new ValueAnimator();
        this.f12280a = valueAnimator;
        this.f12282c = new ArrayList();
        Paint paint = new Paint();
        this.f12285f = paint;
        this.f12286g = new RectF();
        this.f12291m = 1;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, n8.a.f28931g, R.attr.materialClockStyle, R.style.Widget_MaterialComponents_TimePicker_Clock);
        f9.c.c(context, R.attr.motionDurationLong2, 200);
        f9.c.d(context, R.attr.motionEasingEmphasizedInterpolator, o8.a.f29733b);
        this.f12290l = typedArrayObtainStyledAttributes.getDimensionPixelSize(1, 0);
        this.f12283d = typedArrayObtainStyledAttributes.getDimensionPixelSize(2, 0);
        Resources resources = getResources();
        this.f12287h = resources.getDimensionPixelSize(R.dimen.material_clock_hand_stroke_width);
        this.f12284e = resources.getDimensionPixelSize(R.dimen.material_clock_hand_center_dot_radius);
        int color = typedArrayObtainStyledAttributes.getColor(0, 0);
        paint.setAntiAlias(true);
        paint.setColor(color);
        b(0.0f);
        ViewConfiguration.get(context).getScaledTouchSlop();
        setImportantForAccessibility(2);
        typedArrayObtainStyledAttributes.recycle();
        valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.google.android.material.timepicker.c
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator2) {
                int i10 = ClockHandView.f12279n;
                ClockHandView clockHandView = this.f12300a;
                clockHandView.getClass();
                clockHandView.c(((Float) valueAnimator2.getAnimatedValue()).floatValue(), true);
            }
        });
        valueAnimator.addListener(new d());
    }

    public final int a(int i10) {
        return i10 == 2 ? Math.round(this.f12290l * 0.66f) : this.f12290l;
    }

    public final void b(float f10) {
        this.f12280a.cancel();
        c(f10, false);
    }

    public final void c(float f10, boolean z10) {
        float f11 = f10 % 360.0f;
        this.f12288i = f11;
        this.f12289k = Math.toRadians(f11 - 90.0f);
        int height = getHeight() / 2;
        int width = getWidth() / 2;
        float fA = a(this.f12291m);
        float fCos = (((float) Math.cos(this.f12289k)) * fA) + width;
        float fSin = (fA * ((float) Math.sin(this.f12289k))) + height;
        float f12 = this.f12283d;
        this.f12286g.set(fCos - f12, fSin - f12, fCos + f12, fSin + f12);
        ArrayList arrayList = this.f12282c;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            ((a) obj).a(f11);
        }
        invalidate();
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int height = getHeight() / 2;
        int width = getWidth() / 2;
        int iA = a(this.f12291m);
        float f10 = width;
        float f11 = iA;
        float fCos = (((float) Math.cos(this.f12289k)) * f11) + f10;
        float f12 = height;
        float fSin = (f11 * ((float) Math.sin(this.f12289k))) + f12;
        Paint paint = this.f12285f;
        paint.setStrokeWidth(0.0f);
        int i10 = this.f12283d;
        canvas.drawCircle(fCos, fSin, i10, paint);
        double dSin = Math.sin(this.f12289k);
        double d10 = iA - i10;
        paint.setStrokeWidth(this.f12287h);
        canvas.drawLine(f10, f12, width + ((int) (Math.cos(this.f12289k) * d10)), height + ((int) (d10 * dSin)), paint);
        canvas.drawCircle(f10, f12, this.f12284e, paint);
    }

    @Override // android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        super.onLayout(z10, i10, i11, i12, i13);
        if (this.f12280a.isRunning()) {
            return;
        }
        b(this.f12288i);
    }

    @Override // android.view.View
    @SuppressLint({"ClickableViewAccessibility"})
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        boolean z10;
        boolean z11;
        int actionMasked = motionEvent.getActionMasked();
        float x2 = motionEvent.getX();
        float y8 = motionEvent.getY();
        boolean z12 = false;
        if (actionMasked != 0) {
            if (actionMasked == 1 || actionMasked == 2) {
                z10 = this.j;
                if (this.f12281b) {
                    this.f12291m = ((float) Math.hypot((double) (x2 - ((float) (getWidth() / 2))), (double) (y8 - ((float) (getHeight() / 2))))) <= ((float) a(2)) + m.a(12, getContext()) ? 2 : 1;
                }
            } else {
                z10 = false;
            }
            z11 = false;
        } else {
            this.j = false;
            z10 = false;
            z11 = true;
        }
        boolean z13 = this.j;
        int degrees = (int) Math.toDegrees(Math.atan2(y8 - (getHeight() / 2), x2 - (getWidth() / 2)));
        int i10 = degrees + 90;
        if (i10 < 0) {
            i10 = degrees + 450;
        }
        float f10 = i10;
        boolean z14 = this.f12288i != f10;
        if (z11 && z14) {
            z12 = true;
        } else if (z14 || z10) {
            b(f10);
            z12 = true;
        }
        this.j = z13 | z12;
        return true;
    }
}
