package com.huawei.openalliance.ad.views;

import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes3.dex */
public class h extends g {
    private float D;
    private float L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Path f20808a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private RectF f20809b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private RectF f20810c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Rect f20811d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private float f20812e;

    public h(Drawable drawable, int i10, int i11) {
        super(drawable, i10, i11);
        this.f20808a = new Path();
        this.f20809b = new RectF();
        this.f20810c = new RectF();
        I();
    }

    private void B(float f10) {
        this.f20808a.reset();
        this.f20808a.addArc(this.f20809b, 90.0f, 180.0f);
        float f11 = this.f20811d.right - this.f20812e;
        if (Float.compare(Code(), V()) != 0) {
            Path path = this.f20808a;
            Rect rect = this.f20811d;
            path.addRect(rect.left + this.f20812e, rect.top, f11, rect.bottom, Path.Direction.CCW);
        }
        float fV = Float.compare(Code(), 0.0f) != 0 ? ((f10 - V()) / Code()) * this.f20812e : 0.0f;
        Rect rect2 = this.f20811d;
        this.f20810c.set(f11 - fV, rect2.top, f11 + fV, rect2.bottom);
        this.f20808a.addArc(this.f20810c, 270.0f, 180.0f);
    }

    private float C(float f10) {
        return f10 / 2.0f;
    }

    private void Code(float f10) {
        this.D = f10;
    }

    private void I() {
        Rect bounds = getBounds();
        this.f20811d = bounds;
        int i10 = bounds.left;
        Code(i10, bounds.top, bounds.height() + i10, this.f20811d.bottom);
        this.f20812e = C(this.f20811d.height());
    }

    private void I(float f10) {
        this.f20808a.reset();
        this.f20808a.addArc(this.f20809b, 90.0f, 180.0f);
        float fCode = Float.compare(Code(), 0.0f) != 0 ? (f10 / Code()) * this.f20812e : 0.0f;
        Rect rect = this.f20811d;
        float fHeight = (rect.height() + rect.left) - fCode;
        RectF rectF = this.f20810c;
        Rect rect2 = this.f20811d;
        rectF.set(rect2.left + fCode, rect2.top, fHeight, rect2.bottom);
        this.f20808a.addArc(this.f20810c, 270.0f, -180.0f);
    }

    private void V(float f10) {
        this.L = f10;
    }

    private void Z(float f10) {
        this.f20808a.reset();
        this.f20808a.addArc(this.f20809b, 90.0f, 180.0f);
        Rect rect = this.f20811d;
        float f11 = rect.left + this.f20812e;
        float fWidth = rect.width() * f10;
        Rect rect2 = this.f20811d;
        this.f20808a.addRect(f11, rect2.top, fWidth + rect2.left, rect2.bottom, Path.Direction.CCW);
    }

    public float Code() {
        return this.D;
    }

    public void Code(float f10, float f11, float f12, float f13) {
        this.f20809b.set(f10, f11, f12, f13);
    }

    public void Code(int i10, int i11, int i12, int i13) {
        this.f20811d.set(i10, i11, i12, i13);
        int i14 = i13 - i11;
        Code(i10, i11, i10 + i14, i13);
        this.f20812e = C(i14);
    }

    public float V() {
        return this.L;
    }

    @Override // com.huawei.openalliance.ad.views.g
    public Path V(int i10) {
        float f10 = i10 / 10000.0f;
        if (Float.compare(f10, Code()) < 0) {
            I(f10);
        } else if (Float.compare(f10, V()) < 0) {
            Z(f10);
        } else {
            B(f10);
        }
        return this.f20808a;
    }

    @Override // com.huawei.openalliance.ad.views.g, android.graphics.drawable.Drawable
    public void setBounds(int i10, int i11, int i12, int i13) {
        super.setBounds(i10, i11, i12, i13);
        Code(i10, i11, i12, i13);
        int i14 = i12 - i10;
        if (i14 != 0) {
            Code(this.f20812e / i14);
            V(1.0f - Code());
        }
    }
}
