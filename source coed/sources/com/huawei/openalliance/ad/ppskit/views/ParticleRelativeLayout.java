package com.huawei.openalliance.ad.ppskit.views;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.Keyframe;
import android.animation.PropertyValuesHolder;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.AttributeSet;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.tf;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.yc;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ParticleRelativeLayout extends AutoScaleSizeRelativeLayout implements yc {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final long f19374a = 1400;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final long f19375b = 1500;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f19376c = "ParticleRelativeLayout";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f19377d = 2131231170;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f19378e = 2131231175;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f19379f = 36;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f19380g = 1002;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f19381h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Bitmap f19382i;
    private Paint j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private Paint f19383k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private ValueAnimator f19384l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private List<l> f19385m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private PorterDuffXfermode f19386n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private View f19387o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private ContentRecord f19388p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private boolean f19389q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private boolean f19390r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private Handler f19391s;

    public ParticleRelativeLayout(Context context) {
        super(context);
        this.f19389q = false;
        this.f19390r = true;
        this.f19391s = new Handler(Looper.myLooper(), new Handler.Callback() { // from class: com.huawei.openalliance.ad.ppskit.views.ParticleRelativeLayout.1
            @Override // android.os.Handler.Callback
            public boolean handleMessage(Message message) {
                if (br.a(ParticleRelativeLayout.this.f19385m)) {
                    return true;
                }
                for (l lVar : ParticleRelativeLayout.this.f19385m) {
                    if (lVar.a() != null) {
                        lVar.a().start();
                    }
                }
                return true;
            }
        });
        d();
    }

    public ParticleRelativeLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ParticleRelativeLayout(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f19389q = false;
        this.f19390r = true;
        this.f19391s = new Handler(Looper.myLooper(), new Handler.Callback() { // from class: com.huawei.openalliance.ad.ppskit.views.ParticleRelativeLayout.1
            @Override // android.os.Handler.Callback
            public boolean handleMessage(Message message) {
                if (br.a(ParticleRelativeLayout.this.f19385m)) {
                    return true;
                }
                for (l lVar : ParticleRelativeLayout.this.f19385m) {
                    if (lVar.a() != null) {
                        lVar.a().start();
                    }
                }
                return true;
            }
        });
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ga.d.f23388f);
        this.f19381h = typedArrayObtainStyledAttributes.getDimensionPixelOffset(0, 36);
        typedArrayObtainStyledAttributes.recycle();
        d();
    }

    private Bitmap a(int i10) {
        Drawable drawable = getResources().getDrawable(i10);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
        drawable.draw(canvas);
        return bitmapCreateBitmap;
    }

    private void a(Canvas canvas) {
        try {
            for (l lVar : this.f19385m) {
                canvas.drawBitmap(lVar.h(), (Rect) null, new RectF(lVar.b(), lVar.c(), lVar.d(), lVar.e()), this.f19383k);
            }
        } catch (Throwable th2) {
            lw.c(f19376c, "drawBitmaps: %s", th2.getClass().getSimpleName());
        }
    }

    private void a(int[] iArr, float[][] fArr, int i10) {
        if (this.f19385m != null) {
            this.f19385m.add(new l(fArr, iArr, a(i10), this));
        }
    }

    private void d() {
        lw.b(f19376c, "init");
        try {
            this.f19385m = new ArrayList();
            Paint paint = new Paint(1);
            this.f19383k = paint;
            paint.setDither(true);
            this.f19383k.setFilterBitmap(true);
            Paint paint2 = new Paint(1);
            this.j = paint2;
            paint2.setDither(true);
            this.j.setStyle(Paint.Style.FILL);
            this.j.setColor(-1);
            this.j.setFilterBitmap(true);
            this.f19386n = new PorterDuffXfermode(PorterDuff.Mode.DST_IN);
        } catch (Throwable th2) {
            lw.c(f19376c, "init exception: %s", th2.getClass().getSimpleName());
        }
    }

    private void e() {
        if (getHeight() <= 0 || getWidth() <= 0) {
            return;
        }
        try {
            this.f19382i = Bitmap.createBitmap(getWidth(), getHeight(), Bitmap.Config.ARGB_8888);
            new Canvas(this.f19382i).drawRoundRect(new RectF(0.0f, 0.0f, getWidth(), getHeight()), ay.a(getContext(), this.f19381h), ay.a(getContext(), this.f19381h), this.j);
        } catch (Throwable th2) {
            lw.c(f19376c, "createBitMapException: %s", th2.getClass().getSimpleName());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void f() {
        try {
            k();
            g();
        } catch (Throwable th2) {
            lw.c(f19376c, "init animator exception: %s", th2.getClass().getSimpleName());
        }
    }

    private void g() {
        try {
            if (getHeight() == 0 || getWidth() == 0) {
                lw.b(f19376c, "not support particle animator");
            } else if (i()) {
                j();
            } else {
                h();
            }
        } catch (Throwable th2) {
            lw.c(f19376c, "initParticleAnimator error: %s", th2.getClass().getSimpleName());
        }
    }

    private void h() {
        int i10 = f19378e;
        a(new int[]{0, 300}, new float[][]{new float[]{0.375f, 0.239f}, new float[]{0.75f, 1.119f}, new float[]{0.0f, 0.9f}}, i10);
        a(new int[]{50, 300}, new float[][]{new float[]{0.314f, 0.083f}, new float[]{0.369f, -0.065f}, new float[]{0.0f, 0.5f}}, i10);
        int i11 = f19377d;
        a(new int[]{0, 300}, new float[][]{new float[]{0.683f, 0.825f}, new float[]{0.315f, -0.155f}, new float[]{0.0f, 1.0f}}, i11);
        a(new int[]{0, 250}, new float[][]{new float[]{0.436f, 0.369f}, new float[]{0.298f, -0.107f}, new float[]{0.0f, 0.7f}}, i11);
        a(new int[]{50, 300}, new float[][]{new float[]{0.244f, 0.05f}, new float[]{0.667f, 1.054f}, new float[]{0.0f, 0.4f}}, i11);
        a(new int[]{0, 300}, new float[][]{new float[]{0.692f, 0.953f}, new float[]{0.708f, 1.089f}, new float[]{0.0f, 0.7f}}, i11);
    }

    private boolean i() {
        return tf.d(this.f19388p.T()) == 2 || ay.h(getContext());
    }

    private void j() {
        int i10 = f19377d;
        a(new int[]{50, 250}, new float[][]{new float[]{0.668f, 0.74f}, new float[]{0.363f, -0.131f}, new float[]{0.0f, 1.0f}}, i10);
        a(new int[]{100, 300}, new float[][]{new float[]{0.535f, 0.582f}, new float[]{0.797f, 1.12f}, new float[]{0.0f, 1.0f}}, i10);
        a(new int[]{0, 250}, new float[][]{new float[]{0.488f, 0.465f}, new float[]{0.268f, -0.107f}, new float[]{0.0f, 0.9f}}, i10);
        a(new int[]{50, 250}, new float[][]{new float[]{0.171f, 0.073f}, new float[]{0.429f, -0.107f}, new float[]{0.0f, 0.6f}}, i10);
        a(new int[]{150, 200}, new float[][]{new float[]{0.299f, 0.253f}, new float[]{0.268f, -0.071f}, new float[]{0.0f, 0.4f}}, i10);
        a(new int[]{0, 250}, new float[][]{new float[]{0.124f, 0.017f}, new float[]{0.369f, -0.155f}, new float[]{0.0f, 1.0f}}, i10);
        a(new int[]{100, 200}, new float[][]{new float[]{0.204f, 0.168f}, new float[]{0.762f, 1.054f}, new float[]{0.0f, 0.4f}}, i10);
        a(new int[]{0, 250}, new float[][]{new float[]{0.15f, 0.11f}, new float[]{0.702f, 1.071f}, new float[]{0.0f, 0.5f}}, i10);
        a(new int[]{50, 350}, new float[][]{new float[]{0.58f, 0.654f}, new float[]{0.446f, -0.065f}, new float[]{0.0f, 0.45f}}, i10);
        a(new int[]{0, 250}, new float[][]{new float[]{0.655f, 0.685f}, new float[]{0.774f, 1.065f}, new float[]{0.0f, 0.4f}}, i10);
        a(new int[]{50, 200}, new float[][]{new float[]{0.884f, 1.01f}, new float[]{0.506f, -0.077f}, new float[]{0.0f, 0.8f}}, i10);
        int i11 = f19378e;
        a(new int[]{0, 250}, new float[][]{new float[]{0.465f, 0.431f}, new float[]{0.786f, 1.071f}, new float[]{0.0f, 0.5f}}, i11);
        a(new int[]{50, 250}, new float[][]{new float[]{0.261f, 0.203f}, new float[]{0.357f, -0.077f}, new float[]{0.0f, 0.6f}}, i11);
        a(new int[]{0, 250}, new float[][]{new float[]{0.778f, 0.854f}, new float[]{0.357f, -0.101f}, new float[]{0.0f, 0.8f}}, i11);
        a(new int[]{50, 250}, new float[][]{new float[]{0.711f, 0.794f}, new float[]{0.429f, -0.054f}, new float[]{0.0f, 0.4f}}, i11);
        a(new int[]{100, 300}, new float[][]{new float[]{0.809f, 0.885f}, new float[]{0.72f, 1.125f}, new float[]{0.0f, 1.0f}}, i11);
    }

    private void k() {
        ValueAnimator valueAnimatorOfPropertyValuesHolder = ValueAnimator.ofPropertyValuesHolder(PropertyValuesHolder.ofKeyframe(View.SCALE_X, Keyframe.ofFloat(0.0f, 1.0f), Keyframe.ofFloat(0.2f, 0.95f), Keyframe.ofFloat(0.4f, 1.0f), Keyframe.ofFloat(1.0f, 1.0f)), PropertyValuesHolder.ofKeyframe(View.SCALE_Y, Keyframe.ofFloat(0.0f, 1.0f), Keyframe.ofFloat(0.2f, 0.95f), Keyframe.ofFloat(0.4f, 1.0f), Keyframe.ofFloat(1.0f, 1.0f)));
        this.f19384l = valueAnimatorOfPropertyValuesHolder;
        valueAnimatorOfPropertyValuesHolder.setDuration(f19375b);
        this.f19384l.setTarget(this.f19387o);
        if (this.f19389q) {
            this.f19384l.setRepeatCount(-1);
        }
        this.f19384l.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.huawei.openalliance.ad.ppskit.views.ParticleRelativeLayout.3
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                if (ParticleRelativeLayout.this.f19387o == null || ParticleRelativeLayout.this.f19384l == null) {
                    return;
                }
                ParticleRelativeLayout.this.f19387o.setScaleY(((Float) ParticleRelativeLayout.this.f19384l.getAnimatedValue()).floatValue());
                ParticleRelativeLayout.this.f19387o.setScaleX(((Float) ParticleRelativeLayout.this.f19384l.getAnimatedValue()).floatValue());
            }
        });
        this.f19384l.addListener(new AnimatorListenerAdapter() { // from class: com.huawei.openalliance.ad.ppskit.views.ParticleRelativeLayout.4
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
                if (ParticleRelativeLayout.this.f19391s != null) {
                    ParticleRelativeLayout.this.f19391s.sendEmptyMessageDelayed(1002, 300L);
                }
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator, boolean z10) {
                if (ParticleRelativeLayout.this.f19391s != null) {
                    ParticleRelativeLayout.this.f19391s.sendEmptyMessageDelayed(1002, 300L);
                }
            }
        });
    }

    private void l() {
        if (br.a(this.f19385m)) {
            return;
        }
        this.f19385m.clear();
    }

    @Override // com.huawei.openalliance.ad.ppskit.yc
    public void a() {
    }

    @Override // com.huawei.openalliance.ad.ppskit.yc
    public void a(View view, ContentRecord contentRecord) {
        if (view == null || contentRecord == null) {
            lw.b(f19376c, "view or adLandingPageData is null");
            return;
        }
        lw.b(f19376c, "start");
        this.f19387o = view;
        this.f19388p = contentRecord;
        post(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.ParticleRelativeLayout.2
            @Override // java.lang.Runnable
            public void run() {
                try {
                    if (ParticleRelativeLayout.this.f19384l == null) {
                        ParticleRelativeLayout.this.f();
                    } else if (ParticleRelativeLayout.this.f19384l.isRunning()) {
                        ParticleRelativeLayout.this.f19384l.cancel();
                    }
                    ParticleRelativeLayout.this.f19384l.start();
                } catch (Throwable th2) {
                    lw.c(ParticleRelativeLayout.f19376c, "start animator exception: %s", th2.getClass().getSimpleName());
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.yc
    public void b() {
        lw.b(f19376c, "stop");
        try {
            ValueAnimator valueAnimator = this.f19384l;
            if (valueAnimator != null && valueAnimator.isRunning()) {
                this.f19384l.cancel();
            }
        } catch (Throwable th2) {
            lw.c(f19376c, "cancel animator exception: %s", th2.getClass().getSimpleName());
        }
        postInvalidate();
    }

    @Override // com.huawei.openalliance.ad.ppskit.yc
    public boolean c() {
        ValueAnimator valueAnimator = this.f19384l;
        return valueAnimator != null && valueAnimator.isRunning();
    }

    @Override // android.view.ViewGroup, android.view.View
    public void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
        if (this.f19382i == null) {
            return;
        }
        try {
            int iSaveLayer = canvas.saveLayer(0.0f, 0.0f, getWidth(), getHeight(), this.f19383k, 31);
            a(canvas);
            this.f19383k.setXfermode(this.f19386n);
            canvas.drawBitmap(this.f19382i, 0.0f, 0.0f, this.f19383k);
            this.f19383k.setXfermode(null);
            canvas.restoreToCount(iSaveLayer);
        } catch (Throwable th2) {
            lw.c(f19376c, "dispatchDraw exception: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        try {
            ValueAnimator valueAnimator = this.f19384l;
            if (valueAnimator != null && valueAnimator.isRunning()) {
                this.f19384l.cancel();
            }
            this.f19388p = null;
            this.f19387o = null;
            l();
        } catch (Throwable th2) {
            lw.c(f19376c, "onDetachedFromWindow exception: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // android.view.View
    public void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        lw.b(f19376c, "onSizeChanged");
        e();
        if (!this.f19390r && this.f19389q && this.f19388p != null) {
            l();
            g();
        }
        if (i10 == 0 || i11 == 0) {
            return;
        }
        this.f19390r = false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yc
    public void setAutoRepeat(boolean z10) {
        this.f19389q = z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yc
    public void setRadius(int i10) {
        this.f19381h = i10;
        setRectCornerRadius(ay.a(getContext(), i10));
    }
}
