package com.google.android.exoplayer2.video.spherical;

import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.opengl.Matrix;
import android.view.Display;
import f7.c;

/* JADX INFO: loaded from: classes.dex */
public final class a implements SensorEventListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float[] f10306a = new float[16];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float[] f10307b = new float[16];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float[] f10308c = new float[16];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float[] f10309d = new float[3];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Display f10310e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final InterfaceC0090a[] f10311f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f10312g;

    /* JADX INFO: renamed from: com.google.android.exoplayer2.video.spherical.a$a, reason: collision with other inner class name */
    public interface InterfaceC0090a {
        void a(float[] fArr, float f10);
    }

    public a(Display display, InterfaceC0090a... interfaceC0090aArr) {
        this.f10310e = display;
        this.f10311f = interfaceC0090aArr;
    }

    @Override // android.hardware.SensorEventListener
    public final void onAccuracyChanged(Sensor sensor, int i10) {
    }

    @Override // android.hardware.SensorEventListener
    public final void onSensorChanged(SensorEvent sensorEvent) {
        int i10;
        float[] fArr = sensorEvent.values;
        float[] fArr2 = this.f10306a;
        SensorManager.getRotationMatrixFromVector(fArr2, fArr);
        int rotation = this.f10310e.getRotation();
        float[] fArr3 = this.f10307b;
        if (rotation != 0) {
            int i11 = 129;
            if (rotation != 1) {
                i10 = 130;
                if (rotation != 2) {
                    if (rotation != 3) {
                        throw new IllegalStateException();
                    }
                    i11 = 130;
                    i10 = 1;
                }
            } else {
                i11 = 2;
                i10 = 129;
            }
            System.arraycopy(fArr2, 0, fArr3, 0, fArr3.length);
            SensorManager.remapCoordinateSystem(fArr3, i11, i10, fArr2);
        }
        SensorManager.remapCoordinateSystem(fArr2, 1, 131, fArr3);
        float[] fArr4 = this.f10309d;
        SensorManager.getOrientation(fArr3, fArr4);
        float f10 = fArr4[2];
        Matrix.rotateM(fArr2, 0, 90.0f, 1.0f, 0.0f, 0.0f);
        boolean z10 = this.f10312g;
        float[] fArr5 = this.f10308c;
        if (!z10) {
            c.a(fArr5, fArr2);
            this.f10312g = true;
        }
        System.arraycopy(fArr2, 0, fArr3, 0, fArr3.length);
        Matrix.multiplyMM(fArr2, 0, fArr3, 0, fArr5, 0);
        for (int i12 = 0; i12 < 2; i12++) {
            this.f10311f[i12].a(fArr2, f10);
        }
    }
}
