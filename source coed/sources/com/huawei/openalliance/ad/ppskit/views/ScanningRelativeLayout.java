package com.huawei.openalliance.ad.ppskit.views;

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
import com.huawei.openalliance.ad.constant.bk;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.kx;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.yc;
import java.lang.ref.WeakReference;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class ScanningRelativeLayout extends AutoScaleSizeRelativeLayout implements yc {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19468a = "ScanningRelativeLayout";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f19469b = 36;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final long f19470c = 1500;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f19471d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f19472e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Bitmap f19473f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Bitmap f19474g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Paint f19475h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Paint f19476i;
    private float j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private float f19477k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private float f19478l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private ValueAnimator f19479m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private PorterDuffXfermode f19480n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f19481o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private boolean f19482p;

    public static class a implements ValueAnimator.AnimatorUpdateListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private WeakReference<ScanningRelativeLayout> f19484a;

        public a(ScanningRelativeLayout scanningRelativeLayout) {
            this.f19484a = new WeakReference<>(scanningRelativeLayout);
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(ValueAnimator valueAnimator) {
            ScanningRelativeLayout scanningRelativeLayout = this.f19484a.get();
            if (scanningRelativeLayout == null || valueAnimator == null) {
                return;
            }
            scanningRelativeLayout.setLeft(((Float) valueAnimator.getAnimatedValue()).floatValue());
            scanningRelativeLayout.postInvalidate();
        }
    }

    public ScanningRelativeLayout(Context context) {
        super(context);
        this.f19481o = false;
        this.f19482p = true;
        e();
    }

    public ScanningRelativeLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ScanningRelativeLayout(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f19481o = false;
        this.f19482p = true;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ga.d.f23388f);
        this.f19471d = typedArrayObtainStyledAttributes.getResourceId(1, R.drawable.hiad_scan);
        this.f19472e = typedArrayObtainStyledAttributes.getDimensionPixelOffset(0, 36);
        typedArrayObtainStyledAttributes.recycle();
        e();
    }

    private void e() {
        lw.b(f19468a, "init");
        try {
            Bitmap bitmapDecodeResource = BitmapFactory.decodeResource(getResources(), this.f19471d);
            this.f19474g = bitmapDecodeResource;
            float f10 = -bitmapDecodeResource.getWidth();
            this.f19477k = f10;
            this.j = f10;
            Paint paint = new Paint(1);
            this.f19476i = paint;
            paint.setDither(true);
            this.f19476i.setFilterBitmap(true);
            Paint paint2 = new Paint(1);
            this.f19475h = paint2;
            paint2.setDither(true);
            this.f19475h.setStyle(Paint.Style.FILL);
            this.f19475h.setColor(-1);
            this.f19475h.setFilterBitmap(true);
            this.f19480n = new PorterDuffXfermode(PorterDuff.Mode.DST_IN);
        } catch (Throwable th2) {
            lw.c(f19468a, "init exception: %s", th2.getClass().getSimpleName());
        }
    }

    private void f() {
        if (getWidth() <= 0 || getHeight() <= 0) {
            return;
        }
        try {
            this.f19473f = Bitmap.createBitmap(getWidth(), getHeight(), Bitmap.Config.ARGB_8888);
            new Canvas(this.f19473f).drawRoundRect(new RectF(0.0f, 0.0f, getWidth(), getHeight()), ay.a(getContext(), this.f19472e), ay.a(getContext(), this.f19472e), this.f19475h);
        } catch (Throwable th2) {
            lw.c(f19468a, "createBitMapException: %s", th2.getClass().getSimpleName());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void g() {
        try {
            ValueAnimator valueAnimatorOfPropertyValuesHolder = ValueAnimator.ofPropertyValuesHolder(PropertyValuesHolder.ofKeyframe(View.TRANSLATION_X, Keyframe.ofFloat(0.0f, this.f19477k), Keyframe.ofFloat(1.0f, this.f19478l)));
            this.f19479m = valueAnimatorOfPropertyValuesHolder;
            valueAnimatorOfPropertyValuesHolder.setInterpolator(new kx(0.2f, 0.0f, 0.2f, 1.0f));
            this.f19479m.setDuration(1500L);
            if (this.f19481o) {
                this.f19479m.setRepeatCount(-1);
            }
            this.f19479m.addUpdateListener(new a(this));
        } catch (Throwable th2) {
            lw.c(f19468a, "init animator exception: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yc
    public void a() {
        lw.b(f19468a, "start");
        post(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.ScanningRelativeLayout.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    if (ScanningRelativeLayout.this.f19479m == null) {
                        ScanningRelativeLayout.this.g();
                    } else if (ScanningRelativeLayout.this.f19479m.isRunning()) {
                        ScanningRelativeLayout.this.f19479m.cancel();
                    }
                    ScanningRelativeLayout.this.f19479m.start();
                } catch (Throwable th2) {
                    lw.c(ScanningRelativeLayout.f19468a, "start scan exception: %s", th2.getClass().getSimpleName());
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.yc
    public void a(View view, ContentRecord contentRecord) {
        a();
    }

    @Override // com.huawei.openalliance.ad.ppskit.yc
    public void b() {
        lw.b(f19468a, "stop");
        try {
            ValueAnimator valueAnimator = this.f19479m;
            if (valueAnimator != null && valueAnimator.isRunning()) {
                this.f19479m.cancel();
            }
        } catch (Throwable th2) {
            lw.c(f19468a, "cancel animation exception: %s", th2.getClass().getSimpleName());
        }
        this.j = this.f19477k;
        postInvalidate();
    }

    @Override // com.huawei.openalliance.ad.ppskit.yc
    public boolean c() {
        ValueAnimator valueAnimator = this.f19479m;
        if (valueAnimator == null) {
            return false;
        }
        return valueAnimator.isRunning();
    }

    public void d() {
        lw.b(f19468a, bk.b.Code);
        try {
            ValueAnimator valueAnimator = this.f19479m;
            if (valueAnimator == null) {
                g();
            } else if (valueAnimator.isRunning()) {
                this.f19479m.cancel();
            }
        } catch (Throwable th2) {
            lw.c(f19468a, "prepare scan exception: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
        if (this.f19473f == null) {
            return;
        }
        try {
            canvas.drawBitmap(this.f19474g, this.j, 0.0f, this.f19476i);
            int iSaveLayer = canvas.saveLayer(0.0f, 0.0f, getWidth(), getHeight(), this.f19476i, 31);
            this.f19476i.setXfermode(this.f19480n);
            canvas.drawBitmap(this.f19473f, 0.0f, 0.0f, this.f19476i);
            this.f19476i.setXfermode(null);
            canvas.restoreToCount(iSaveLayer);
        } catch (Throwable th2) {
            lw.c(f19468a, "dispatchDraw exception: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        try {
            ValueAnimator valueAnimator = this.f19479m;
            if (valueAnimator == null || !valueAnimator.isRunning()) {
                return;
            }
            this.f19479m.cancel();
        } catch (Throwable th2) {
            lw.c(f19468a, "animator cancel exception: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // android.view.View
    public void onSizeChanged(int i10, int i11, int i12, int i13) {
        ValueAnimator valueAnimator;
        super.onSizeChanged(i10, i11, i12, i13);
        lw.b(f19468a, "onSizeChanged");
        f();
        this.f19478l = i10;
        if (!this.f19482p && this.f19481o && (valueAnimator = this.f19479m) != null) {
            boolean zIsRunning = valueAnimator.isRunning();
            if (zIsRunning) {
                this.f19479m.cancel();
            }
            this.f19479m = null;
            g();
            ValueAnimator valueAnimator2 = this.f19479m;
            if (valueAnimator2 != null && zIsRunning) {
                valueAnimator2.start();
            }
        }
        if (i10 == 0 || i11 == 0) {
            return;
        }
        this.f19482p = false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yc
    public void setAutoRepeat(boolean z10) {
        this.f19481o = z10;
    }

    public void setLeft(float f10) {
        this.j = f10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yc
    public void setRadius(int i10) {
        this.f19472e = i10;
        setRectCornerRadius(ay.a(getContext(), i10));
    }
}
