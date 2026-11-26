package com.huawei.hms.ads;

import android.view.animation.Interpolator;

/* JADX INFO: loaded from: classes3.dex */
public class ed implements Interpolator {
    float B;
    float C;
    float S;
    float Z;

    public ed(float f10, float f11, float f12, float f13) {
        this.Z = f10;
        this.B = f11;
        this.C = f12;
        this.S = f13;
        ex.Code("CubicBezierInterpolator", toString());
    }

    private float I(float f10) {
        float f11 = 1.0f - f10;
        float f12 = 3.0f * f11;
        return (f10 * f10 * f10) + (f12 * f10 * f10 * this.C) + (f11 * f12 * f10 * this.Z);
    }

    public float Code(float f10) {
        float f11 = 1.0f - f10;
        float f12 = 3.0f * f11;
        return (f10 * f10 * f10) + (f12 * f10 * f10 * this.S) + (f11 * f12 * f10 * this.B);
    }

    public long V(float f10) {
        long j = 0;
        long j10 = 4000;
        while (j <= j10) {
            long j11 = (j + j10) >>> 1;
            float fI = I(j11 * 2.5E-4f);
            if (fI < f10) {
                j = j11 + 1;
            } else {
                if (fI <= f10) {
                    return j11;
                }
                j10 = j11 - 1;
            }
        }
        return j;
    }

    @Override // android.animation.TimeInterpolator
    public float getInterpolation(float f10) {
        return Code(V(f10) * 2.5E-4f);
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer("CubicBezierInterpolator  mControlPoint1x = ");
        stringBuffer.append(this.Z);
        stringBuffer.append(", mControlPoint1y = ");
        stringBuffer.append(this.B);
        stringBuffer.append(", mControlPoint2x = ");
        stringBuffer.append(this.C);
        stringBuffer.append(", mControlPoint2y = ");
        stringBuffer.append(this.S);
        return stringBuffer.toString();
    }
}
