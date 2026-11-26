package com.huawei.openalliance.ad.ppskit.views;

import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes3.dex */
public class h extends g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19665a = "HwRoundRectEclipseClipDrawable";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f19666b = 10000;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f19667c = 90;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f19668d = 270;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f19669e = 180;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f19670f = -180;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final float f19671g = 1.0f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f19672h = 2;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private float f19673i;
    private float j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private Path f19674k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private RectF f19675l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private RectF f19676m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private Rect f19677n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private float f19678o;

    public h(Drawable drawable, int i10, int i11) {
        super(drawable, i10, i11);
        this.f19674k = new Path();
        this.f19675l = new RectF();
        this.f19676m = new RectF();
        c();
    }

    private void a(float f10) {
        this.f19673i = f10;
    }

    private void b(float f10) {
        this.j = f10;
    }

    private void c() {
        Rect bounds = getBounds();
        this.f19677n = bounds;
        int i10 = bounds.left;
        a(i10, bounds.top, bounds.height() + i10, this.f19677n.bottom);
        this.f19678o = f(this.f19677n.height());
    }

    private void c(float f10) {
        this.f19674k.reset();
        this.f19674k.addArc(this.f19675l, 90.0f, 180.0f);
        float fA = Float.compare(a(), 0.0f) != 0 ? (f10 / a()) * this.f19678o : 0.0f;
        Rect rect = this.f19677n;
        float fHeight = (rect.height() + rect.left) - fA;
        RectF rectF = this.f19676m;
        Rect rect2 = this.f19677n;
        rectF.set(rect2.left + fA, rect2.top, fHeight, rect2.bottom);
        this.f19674k.addArc(this.f19676m, 270.0f, -180.0f);
    }

    private void d(float f10) {
        this.f19674k.reset();
        this.f19674k.addArc(this.f19675l, 90.0f, 180.0f);
        Rect rect = this.f19677n;
        float f11 = rect.left + this.f19678o;
        float fWidth = rect.width() * f10;
        Rect rect2 = this.f19677n;
        this.f19674k.addRect(f11, rect2.top, fWidth + rect2.left, rect2.bottom, Path.Direction.CCW);
    }

    private void e(float f10) {
        this.f19674k.reset();
        this.f19674k.addArc(this.f19675l, 90.0f, 180.0f);
        float f11 = this.f19677n.right - this.f19678o;
        if (Float.compare(a(), b()) != 0) {
            Path path = this.f19674k;
            Rect rect = this.f19677n;
            path.addRect(rect.left + this.f19678o, rect.top, f11, rect.bottom, Path.Direction.CCW);
        }
        float fB = Float.compare(a(), 0.0f) != 0 ? ((f10 - b()) / a()) * this.f19678o : 0.0f;
        Rect rect2 = this.f19677n;
        this.f19676m.set(f11 - fB, rect2.top, f11 + fB, rect2.bottom);
        this.f19674k.addArc(this.f19676m, 270.0f, 180.0f);
    }

    private float f(float f10) {
        return f10 / 2.0f;
    }

    public float a() {
        return this.f19673i;
    }

    public void a(float f10, float f11, float f12, float f13) {
        this.f19675l.set(f10, f11, f12, f13);
    }

    public void a(int i10, int i11, int i12, int i13) {
        this.f19677n.set(i10, i11, i12, i13);
        int i14 = i13 - i11;
        a(i10, i11, i10 + i14, i13);
        this.f19678o = f(i14);
    }

    public float b() {
        return this.j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.g
    public Path b(int i10) {
        float f10 = i10 / 10000.0f;
        if (Float.compare(f10, a()) < 0) {
            c(f10);
        } else if (Float.compare(f10, b()) < 0) {
            d(f10);
        } else {
            e(f10);
        }
        return this.f19674k;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.g, android.graphics.drawable.Drawable
    public void setBounds(int i10, int i11, int i12, int i13) {
        super.setBounds(i10, i11, i12, i13);
        a(i10, i11, i12, i13);
        int i14 = i12 - i10;
        if (i14 != 0) {
            a(this.f19678o / i14);
            b(1.0f - a());
        }
    }
}
