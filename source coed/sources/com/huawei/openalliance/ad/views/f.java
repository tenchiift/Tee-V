package com.huawei.openalliance.ad.views;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.utils.bb;

/* JADX INFO: loaded from: classes3.dex */
public class f extends Drawable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Paint f20795a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private float f20796b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private float f20797c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private float f20798d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private float f20799e;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f20803i;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private long f20804k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private LinearGradient f20805l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private float f20806m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private boolean f20807n;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f20800f = 1728053247;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f20801g = true;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private float f20802h = 0.0f;
    private boolean j = false;

    public f() {
        B();
    }

    public f(float f10) {
        this.f20806m = f10;
        B();
    }

    private void B() {
        Paint paint = new Paint();
        this.f20795a = paint;
        paint.setAntiAlias(true);
        this.f20795a.setStyle(Paint.Style.FILL);
        this.f20796b = 0.0f;
        this.f20798d = 0.0f;
        V(2);
        this.f20807n = bb.C();
    }

    private boolean C() {
        return this.f20803i == 2;
    }

    private void Code(float f10, float f11) {
        float f12 = f11 - f10;
        this.f20796b = f12;
        float level = (f12 * getLevel()) / 10000.0f;
        this.f20797c = level;
        float f13 = this.f20796b * 0.3f;
        this.f20798d = f13;
        this.f20802h = (f13 + level) / 2000.0f;
        a();
        L();
    }

    private void Code(long j) {
        this.f20804k = j;
    }

    private long D() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        long j = jCurrentTimeMillis - this.f20804k;
        Code(jCurrentTimeMillis);
        if (j < 0) {
            return 0L;
        }
        return j;
    }

    private void F() {
        this.f20802h = (this.f20798d + this.f20797c) / 2000.0f;
        if (this.f20801g) {
            this.f20801g = false;
        }
    }

    private void L() {
        int i10 = this.f20800f;
        int i11 = 16777215 & i10;
        LinearGradient linearGradient = new LinearGradient(0.0f, 0.0f, this.f20798d, 0.0f, new int[]{i11, i10, i11}, new float[]{0.0f, 0.93f, 1.0f}, Shader.TileMode.CLAMP);
        this.f20805l = linearGradient;
        this.f20795a.setShader(linearGradient);
    }

    private boolean S() {
        return this.j && this.f20801g;
    }

    private void V(int i10) {
        this.f20803i = i10;
    }

    private void a() {
        this.f20799e = -this.f20798d;
    }

    public void Code() {
        if (ex.Code()) {
            ex.Code("HwFlickerDrawable", "start()");
        }
        if (this.f20803i == 0) {
            return;
        }
        this.j = false;
        Code(System.currentTimeMillis());
        invalidateSelf();
        V(0);
    }

    public void I() {
        if (ex.Code()) {
            ex.Code("HwFlickerDrawable", "stop()");
        }
        a();
        V(2);
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        if (C()) {
            this.j = false;
            return;
        }
        F();
        float fD = this.f20799e + (this.f20802h * D());
        if (Float.compare(fD, this.f20797c) > 0) {
            float f10 = this.f20797c;
            if (((int) f10) != 0) {
                fD = (fD % ((int) f10)) - this.f20798d;
            }
            this.f20801g = true;
        }
        this.f20799e = fD;
        Rect bounds = getBounds();
        if (Float.compare(this.f20806m, 0.0f) > 0) {
            RectF rectF = new RectF();
            rectF.set(bounds);
            Path path = new Path();
            float f11 = this.f20806m;
            path.addRoundRect(rectF, f11, f11, Path.Direction.CW);
            canvas.clipPath(path);
        }
        if (this.f20807n) {
            canvas.scale(-1.0f, 1.0f, bounds.width() / 2.0f, bounds.height() / 2.0f);
        }
        canvas.save();
        canvas.translate(fD, 0.0f);
        float f12 = Float.compare(this.f20798d + fD, this.f20797c) > 0 ? this.f20797c - fD : this.f20798d;
        if (Float.compare(fD, 0.0f) < 0) {
            int i10 = bounds.left;
            canvas.clipRect(i10 - fD, bounds.top, (i10 - fD) + f12, bounds.bottom);
        }
        int i11 = bounds.left;
        canvas.drawRect(i11, bounds.top, i11 + f12, bounds.bottom, this.f20795a);
        canvas.restore();
        invalidateSelf();
        if (S()) {
            this.j = false;
            I();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public boolean onLevelChange(int i10) {
        this.f20797c = (this.f20796b * i10) / 10000.0f;
        return false;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i10) {
    }

    @Override // android.graphics.drawable.Drawable
    public void setBounds(int i10, int i11, int i12, int i13) {
        super.setBounds(i10, i11, i12, i13);
        Code(i10, i12);
    }

    @Override // android.graphics.drawable.Drawable
    public void setBounds(Rect rect) {
        super.setBounds(rect);
        Code(rect.left, rect.right);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
    }
}
