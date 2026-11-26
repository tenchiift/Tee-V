package f7;

import android.opengl.Matrix;
import d7.f0;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float[] f22734a = new float[16];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float[] f22735b = new float[16];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final f0<float[]> f22736c = new f0();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f22737d;

    public static void a(float[] fArr, float[] fArr2) {
        Matrix.setIdentityM(fArr, 0);
        float f10 = fArr2[10];
        float f11 = fArr2[8];
        float fSqrt = (float) Math.sqrt((f11 * f11) + (f10 * f10));
        float f12 = fArr2[10] / fSqrt;
        fArr[0] = f12;
        float f13 = fArr2[8];
        fArr[2] = f13 / fSqrt;
        fArr[8] = (-f13) / fSqrt;
        fArr[10] = f12;
    }
}
