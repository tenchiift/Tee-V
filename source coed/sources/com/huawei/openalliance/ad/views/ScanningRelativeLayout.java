package com.huawei.openalliance.ad.views;

import android.animation.Keyframe;
import android.animation.PropertyValuesHolder;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.View;
import com.huawei.hms.ads.ed;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.splash.R;
import com.huawei.openalliance.ad.constant.bk;
import com.huawei.openalliance.ad.ppskit.views.ParticleRelativeLayout;
import com.huawei.openalliance.ad.utils.w;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes3.dex */
public class ScanningRelativeLayout extends AutoScaleSizeRelativeLayout {
    private int B;
    private int C;
    private Paint D;
    private Bitmap F;
    private Paint L;
    private Bitmap S;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private float f20738a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private float f20739b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private float f20740c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private ValueAnimator f20741d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private PorterDuffXfermode f20742e;

    public static class a implements ValueAnimator.AnimatorUpdateListener {
        private WeakReference<ScanningRelativeLayout> Code;

        public a(ScanningRelativeLayout scanningRelativeLayout) {
            this.Code = new WeakReference<>(scanningRelativeLayout);
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(ValueAnimator valueAnimator) {
            ScanningRelativeLayout scanningRelativeLayout = this.Code.get();
            if (scanningRelativeLayout == null || valueAnimator == null) {
                return;
            }
            scanningRelativeLayout.setLeft(((Float) valueAnimator.getAnimatedValue()).floatValue());
            scanningRelativeLayout.postInvalidate();
        }
    }

    public ScanningRelativeLayout(Context context) {
        super(context);
        B();
    }

    public ScanningRelativeLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ScanningRelativeLayout(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.ScanningRelativeLayout);
        this.B = typedArrayObtainStyledAttributes.getResourceId(R.styleable.ScanningRelativeLayout_layoutScanImage, R.drawable.hiad_scan);
        this.C = typedArrayObtainStyledAttributes.getDimensionPixelOffset(R.styleable.ScanningRelativeLayout_layoutRadius, 36);
        typedArrayObtainStyledAttributes.recycle();
        B();
    }

    private void B() {
        ex.V("ScanningRelativeLayout", "init");
        try {
            Bitmap bitmapDecodeResource = BitmapFactory.decodeResource(getResources(), this.B);
            this.F = bitmapDecodeResource;
            float f10 = -bitmapDecodeResource.getWidth();
            this.f20739b = f10;
            this.f20738a = f10;
            Paint paint = new Paint(1);
            this.L = paint;
            paint.setDither(true);
            this.L.setFilterBitmap(true);
            Paint paint2 = new Paint(1);
            this.D = paint2;
            paint2.setDither(true);
            this.D.setStyle(Paint.Style.FILL);
            this.D.setColor(-1);
            this.D.setFilterBitmap(true);
            this.f20742e = new PorterDuffXfermode(PorterDuff.Mode.DST_IN);
        } catch (Throwable th2) {
            ex.I("ScanningRelativeLayout", "init exception: %s", th2.getClass().getSimpleName());
        }
    }

    private void C() {
        if (getWidth() <= 0 || getHeight() <= 0) {
            return;
        }
        try {
            this.S = Bitmap.createBitmap(getWidth(), getHeight(), Bitmap.Config.ARGB_8888);
            new Canvas(this.S).drawRoundRect(new RectF(0.0f, 0.0f, getWidth(), getHeight()), w.V(getContext(), this.C), w.V(getContext(), this.C), this.D);
        } catch (Throwable th2) {
            ex.I("ScanningRelativeLayout", "createBitMapException: %s", th2.getClass().getSimpleName());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void S() {
        try {
            ValueAnimator valueAnimatorOfPropertyValuesHolder = ValueAnimator.ofPropertyValuesHolder(PropertyValuesHolder.ofKeyframe(View.TRANSLATION_X, Keyframe.ofFloat(0.0f, this.f20739b), Keyframe.ofFloat(1.0f, this.f20740c)));
            this.f20741d = valueAnimatorOfPropertyValuesHolder;
            valueAnimatorOfPropertyValuesHolder.setInterpolator(new ed(0.2f, 0.0f, 0.2f, 1.0f));
            this.f20741d.setDuration(ParticleRelativeLayout.f19375b);
            this.f20741d.addUpdateListener(new a(this));
        } catch (Throwable th2) {
            ex.I("ScanningRelativeLayout", "init animator exception: %s", th2.getClass().getSimpleName());
        }
    }

    public void Code() {
        ex.V("ScanningRelativeLayout", bk.b.Code);
        try {
            ValueAnimator valueAnimator = this.f20741d;
            if (valueAnimator == null) {
                S();
            } else if (valueAnimator.isRunning()) {
                this.f20741d.cancel();
            }
        } catch (Throwable th2) {
            ex.I("ScanningRelativeLayout", "prepare scan exception: %s", th2.getClass().getSimpleName());
        }
    }

    public void I() {
        ex.V("ScanningRelativeLayout", "stop");
        try {
            ValueAnimator valueAnimator = this.f20741d;
            if (valueAnimator != null && valueAnimator.isRunning()) {
                this.f20741d.cancel();
            }
        } catch (Throwable th2) {
            ex.I("ScanningRelativeLayout", "cancel animation exception: %s", th2.getClass().getSimpleName());
        }
        this.f20738a = this.f20739b;
        postInvalidate();
    }

    public void V() {
        ex.V("ScanningRelativeLayout", "start");
        post(new Runnable() { // from class: com.huawei.openalliance.ad.views.ScanningRelativeLayout.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    if (ScanningRelativeLayout.this.f20741d == null) {
                        ScanningRelativeLayout.this.S();
                    } else if (ScanningRelativeLayout.this.f20741d.isRunning()) {
                        ScanningRelativeLayout.this.f20741d.cancel();
                    }
                    ScanningRelativeLayout.this.f20741d.start();
                } catch (Throwable th2) {
                    ex.I("ScanningRelativeLayout", "start scan exception: %s", th2.getClass().getSimpleName());
                }
            }
        });
    }

    @Override // android.view.ViewGroup, android.view.View
    public void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
        if (this.S == null) {
            return;
        }
        try {
            canvas.drawBitmap(this.F, this.f20738a, 0.0f, this.L);
            int iSaveLayer = canvas.saveLayer(0.0f, 0.0f, getWidth(), getHeight(), this.L, 31);
            this.L.setXfermode(this.f20742e);
            canvas.drawBitmap(this.S, 0.0f, 0.0f, this.L);
            this.L.setXfermode(null);
            canvas.restoreToCount(iSaveLayer);
        } catch (Throwable th2) {
            ex.I("ScanningRelativeLayout", "dispatchDraw exception: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        ValueAnimator valueAnimator = this.f20741d;
        if (valueAnimator == null || !valueAnimator.isRunning()) {
            return;
        }
        this.f20741d.cancel();
    }

    @Override // android.view.View
    public void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        C();
        this.f20740c = i10;
    }

    public void setLeft(float f10) {
        this.f20738a = f10;
    }

    public void setRadius(int i10) {
        this.C = i10;
        setRectCornerRadius(w.V(getContext(), i10));
    }
}
