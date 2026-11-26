package com.huawei.openalliance.ad.ppskit.views;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.dh;

/* JADX INFO: loaded from: classes3.dex */
public class f extends Drawable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19634a = "HwFlickerDrawable";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final float f19635b = 0.3f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f19636c = 2000;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f19637d = 10000;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f19638e = 1728053247;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final float f19639f = 0.93f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f19640g = 16777215;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f19641h = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f19642i = 1;
    private static final int j = 2;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private Paint f19643k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private float f19644l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private float f19645m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private float f19646n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private float f19647o;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private int f19651s;
    private long u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private LinearGradient f19653v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private float f19654w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private boolean f19655x;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private int f19648p = f19638e;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private boolean f19649q = true;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private float f19650r = 0.0f;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private boolean f19652t = false;

    public f() {
        e();
    }

    public f(float f10) {
        this.f19654w = f10;
        e();
    }

    private void a(float f10, float f11) {
        float f12 = f11 - f10;
        this.f19644l = f12;
        float level = (f12 * getLevel()) / 10000.0f;
        this.f19645m = level;
        float f13 = this.f19644l * f19635b;
        this.f19646n = f13;
        this.f19650r = (f13 + level) / 2000.0f;
        k();
        j();
    }

    private void a(long j10) {
        this.u = j10;
    }

    private void b(int i10) {
        this.f19651s = i10;
    }

    private void e() {
        Paint paint = new Paint();
        this.f19643k = paint;
        paint.setAntiAlias(true);
        this.f19643k.setStyle(Paint.Style.FILL);
        this.f19644l = 0.0f;
        this.f19646n = 0.0f;
        b(2);
        this.f19655x = dh.l();
    }

    private boolean f() {
        return this.f19651s == 2;
    }

    private boolean g() {
        return this.f19652t && this.f19649q;
    }

    private void h() {
        this.f19650r = (this.f19646n + this.f19645m) / 2000.0f;
        if (this.f19649q) {
            this.f19649q = false;
        }
    }

    private long i() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        long j10 = jCurrentTimeMillis - this.u;
        a(jCurrentTimeMillis);
        if (j10 < 0) {
            return 0L;
        }
        return j10;
    }

    private void j() {
        int i10 = this.f19648p;
        int i11 = f19640g & i10;
        float[] fArr = {0.0f, f19639f, 1.0f};
        LinearGradient linearGradient = new LinearGradient(0.0f, 0.0f, this.f19646n, 0.0f, new int[]{i11, i10, i11}, fArr, Shader.TileMode.CLAMP);
        this.f19653v = linearGradient;
        this.f19643k.setShader(linearGradient);
    }

    private void k() {
        this.f19647o = -this.f19646n;
    }

    public void a() {
        if (lw.a()) {
            lw.a(f19634a, "start()");
        }
        if (this.f19651s == 0) {
            return;
        }
        this.f19652t = false;
        a(System.currentTimeMillis());
        invalidateSelf();
        b(0);
    }

    public void a(int i10) {
        if (this.f19648p != i10) {
            this.f19648p = i10;
            j();
        }
    }

    public void b() {
        if (lw.a()) {
            lw.a(f19634a, "pause()");
        }
        if (this.f19651s == 1) {
            return;
        }
        this.f19652t = true;
        b(1);
    }

    public void c() {
        if (lw.a()) {
            lw.a(f19634a, "stop()");
        }
        k();
        b(2);
    }

    public boolean d() {
        return this.f19651s != 2;
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        if (f()) {
            this.f19652t = false;
            return;
        }
        h();
        float fI = this.f19647o + (this.f19650r * i());
        if (Float.compare(fI, this.f19645m) > 0) {
            float f10 = this.f19645m;
            if (((int) f10) != 0) {
                fI = (fI % ((int) f10)) - this.f19646n;
            }
            this.f19649q = true;
        }
        this.f19647o = fI;
        Rect bounds = getBounds();
        if (Float.compare(this.f19654w, 0.0f) > 0) {
            RectF rectF = new RectF();
            rectF.set(bounds);
            Path path = new Path();
            float f11 = this.f19654w;
            path.addRoundRect(rectF, f11, f11, Path.Direction.CW);
            canvas.clipPath(path);
        }
        if (this.f19655x) {
            canvas.scale(-1.0f, 1.0f, bounds.width() / 2.0f, bounds.height() / 2.0f);
        }
        canvas.save();
        canvas.translate(fI, 0.0f);
        float f12 = Float.compare(this.f19646n + fI, this.f19645m) > 0 ? this.f19645m - fI : this.f19646n;
        if (Float.compare(fI, 0.0f) < 0) {
            int i10 = bounds.left;
            canvas.clipRect(i10 - fI, bounds.top, (i10 - fI) + f12, bounds.bottom);
        }
        int i11 = bounds.left;
        canvas.drawRect(i11, bounds.top, i11 + f12, bounds.bottom, this.f19643k);
        canvas.restore();
        invalidateSelf();
        if (g()) {
            this.f19652t = false;
            c();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public boolean onLevelChange(int i10) {
        this.f19645m = (this.f19644l * i10) / 10000.0f;
        return false;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i10) {
    }

    @Override // android.graphics.drawable.Drawable
    public void setBounds(int i10, int i11, int i12, int i13) {
        super.setBounds(i10, i11, i12, i13);
        a(i10, i12);
    }

    @Override // android.graphics.drawable.Drawable
    public void setBounds(Rect rect) {
        super.setBounds(rect);
        a(rect.left, rect.right);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
    }
}
