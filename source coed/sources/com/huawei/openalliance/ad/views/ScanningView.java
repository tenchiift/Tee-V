package com.huawei.openalliance.ad.views;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.util.AttributeSet;
import android.view.View;
import com.huawei.hms.ads.ed;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.splash.R;

/* JADX INFO: loaded from: classes3.dex */
public class ScanningView extends View {
    private Bitmap B;
    private Bitmap C;
    private PorterDuffXfermode D;
    private Paint F;
    private int I;
    private float L;
    private Paint S;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private float f20743a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private float f20744b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ValueAnimator f20745c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Animator.AnimatorListener f20746d;

    public ScanningView(Context context) {
        super(context);
        Z();
    }

    public ScanningView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ScanningView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        Z();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.ScanningView);
        this.I = typedArrayObtainStyledAttributes.getResourceId(R.styleable.ScanningView_lightImage, R.drawable.hiad_arrow_scan);
        typedArrayObtainStyledAttributes.recycle();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void B() {
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(this.f20743a, this.f20744b);
        this.f20745c = valueAnimatorOfFloat;
        valueAnimatorOfFloat.setInterpolator(new ed(0.33f, 0.0f, 0.67f, 1.0f));
        this.f20745c.setDuration(2500L);
        this.f20745c.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.huawei.openalliance.ad.views.ScanningView.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                ScanningView.this.L = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                ScanningView.this.postInvalidate();
            }
        });
        this.f20745c.addListener(new AnimatorListenerAdapter() { // from class: com.huawei.openalliance.ad.views.ScanningView.2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                ScanningView.this.setVisibility(8);
                if (ScanningView.this.f20746d != null) {
                    ScanningView.this.f20746d.onAnimationCancel(animator);
                }
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                ScanningView.this.setVisibility(8);
                if (ScanningView.this.f20746d != null) {
                    ScanningView.this.f20746d.onAnimationEnd(animator);
                }
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                ScanningView.this.setVisibility(0);
                if (ScanningView.this.f20746d != null) {
                    ScanningView.this.f20746d.onAnimationStart(animator);
                }
            }
        });
    }

    private void I() {
        this.C = BitmapFactory.decodeResource(getResources(), this.I);
    }

    private void Z() {
        Paint paint = new Paint(1);
        this.S = paint;
        paint.setDither(true);
        this.S.setFilterBitmap(true);
        Paint paint2 = new Paint(1);
        this.F = paint2;
        paint2.setDither(true);
        this.F.setStyle(Paint.Style.FILL);
        this.F.setColor(-1);
        this.F.setFilterBitmap(true);
        this.D = new PorterDuffXfermode(PorterDuff.Mode.DST_IN);
    }

    public void Code() {
        if (this.B == null) {
            ex.V("ScanningView", "start, mSrcBitmap is null");
        } else {
            post(new Runnable() { // from class: com.huawei.openalliance.ad.views.ScanningView.3
                @Override // java.lang.Runnable
                public void run() {
                    if (ScanningView.this.f20745c == null) {
                        ScanningView.this.B();
                    } else if (ScanningView.this.f20745c.isRunning()) {
                        ScanningView.this.f20745c.cancel();
                    }
                    ScanningView.this.f20745c.start();
                }
            });
        }
    }

    public void V() {
        ValueAnimator valueAnimator = this.f20745c;
        if (valueAnimator != null && valueAnimator.isRunning()) {
            this.f20745c.cancel();
        }
        this.L = this.f20743a;
        postInvalidate();
    }

    @Override // android.view.View
    public void draw(Canvas canvas) {
        Canvas canvas2;
        if (this.B == null) {
            return;
        }
        try {
            canvas2 = canvas;
            try {
                int iSaveLayer = canvas2.saveLayer(0.0f, 0.0f, getWidth(), getHeight(), this.S, 31);
                canvas2.drawBitmap(this.C, 0.0f, this.L, this.S);
                this.S.setXfermode(this.D);
                canvas2.drawBitmap(this.B, 0.0f, 0.0f, this.S);
                this.S.setXfermode(null);
                canvas2.restoreToCount(iSaveLayer);
            } catch (Throwable th2) {
                th = th2;
                ex.I("ScanningView", "draw exception: %s", th.getClass().getSimpleName());
            }
        } catch (Throwable th3) {
            th = th3;
            canvas2 = canvas;
        }
        super.draw(canvas2);
    }

    public Bitmap getSrcBitmap() {
        return this.B;
    }

    @Override // android.view.View
    public void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        I();
        float f10 = i11;
        this.f20743a = f10;
        this.L = f10;
        this.f20744b = -i11;
    }

    public void setAnimatorListener(Animator.AnimatorListener animatorListener) {
        this.f20746d = animatorListener;
    }

    public void setSrcBitmap(Bitmap bitmap) {
        this.B = bitmap;
    }
}
