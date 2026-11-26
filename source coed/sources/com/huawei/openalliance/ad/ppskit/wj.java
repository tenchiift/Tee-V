package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;

/* JADX INFO: loaded from: classes3.dex */
public class wj implements SensorEventListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20064a = "RotateDetector";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private SensorManager f20065b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Sensor f20066c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private a f20067d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final float[] f20068e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private float[] f20069f = new float[3];

    public interface a {
        void a(double d10, double d11, double d12);
    }

    public wj(Context context) {
        float[] fArr = new float[16];
        this.f20068e = fArr;
        SensorManager sensorManager = (SensorManager) context.getSystemService("sensor");
        this.f20065b = sensorManager;
        this.f20066c = sensorManager.getDefaultSensor(15);
        fArr[0] = 1.0f;
        fArr[4] = 1.0f;
        fArr[8] = 1.0f;
        fArr[12] = 1.0f;
    }

    public void a() {
        this.f20065b.registerListener(this, this.f20066c, 3);
    }

    public void a(a aVar) {
        this.f20067d = aVar;
    }

    public void b() {
        try {
            this.f20065b.unregisterListener(this, this.f20066c);
        } catch (Throwable th2) {
            lw.c(f20064a, "unregister err: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // android.hardware.SensorEventListener
    public void onAccuracyChanged(Sensor sensor, int i10) {
    }

    @Override // android.hardware.SensorEventListener
    public void onSensorChanged(SensorEvent sensorEvent) {
        if (sensorEvent.sensor.getType() == 15) {
            SensorManager.getRotationMatrixFromVector(this.f20068e, sensorEvent.values);
            SensorManager.getOrientation(this.f20068e, this.f20069f);
            double degrees = Math.toDegrees(this.f20069f[0]);
            double degrees2 = Math.toDegrees(this.f20069f[1]);
            double degrees3 = Math.toDegrees(this.f20069f[2]);
            lw.a(f20064a, "degree x: " + degrees2 + " y: " + degrees3 + " z: " + degrees);
            a aVar = this.f20067d;
            if (aVar != null) {
                aVar.a(degrees2, degrees3, degrees);
            }
        }
    }
}
