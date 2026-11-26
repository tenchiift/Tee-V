package com.huawei.openalliance.ad.ppskit;

import android.view.animation.Interpolator;

/* JADX INFO: loaded from: classes3.dex */
public class kx implements Interpolator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final boolean f16465a = true;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static final long f16466b = 4000;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static final float f16467c = 2.5E-4f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f16468h = "CubicBezierInterpolator";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    float f16469d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    float f16470e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    float f16471f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    float f16472g;

    public kx(float f10, float f11, float f12, float f13) {
        this.f16469d = f10;
        this.f16470e = f11;
        this.f16471f = f12;
        this.f16472g = f13;
        lw.a(f16468h, toString());
    }

    private float c(float f10) {
        float f11 = 1.0f - f10;
        float f12 = 3.0f * f11;
        return (f10 * f10 * f10) + (f12 * f10 * f10 * this.f16471f) + (f11 * f12 * f10 * this.f16469d);
    }

    public float a(float f10) {
        float f11 = 1.0f - f10;
        float f12 = 3.0f * f11;
        return (f10 * f10 * f10) + (f12 * f10 * f10 * this.f16472g) + (f11 * f12 * f10 * this.f16470e);
    }

    public long b(float f10) {
        long j = 0;
        long j10 = f16466b;
        while (j <= j10) {
            long j11 = (j + j10) >>> 1;
            float fC = c(j11 * f16467c);
            if (fC < f10) {
                j = j11 + 1;
            } else {
                if (fC <= f10) {
                    return j11;
                }
                j10 = j11 - 1;
            }
        }
        return j;
    }

    @Override // android.animation.TimeInterpolator
    public float getInterpolation(float f10) {
        return a(b(f10) * f16467c);
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer("CubicBezierInterpolator  mControlPoint1x = ");
        stringBuffer.append(this.f16469d);
        stringBuffer.append(", mControlPoint1y = ");
        stringBuffer.append(this.f16470e);
        stringBuffer.append(", mControlPoint2x = ");
        stringBuffer.append(this.f16471f);
        stringBuffer.append(", mControlPoint2y = ");
        stringBuffer.append(this.f16472g);
        return stringBuffer.toString();
    }
}
