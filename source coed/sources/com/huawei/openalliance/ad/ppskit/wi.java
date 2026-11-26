package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;

/* JADX INFO: loaded from: classes3.dex */
public class wi implements SensorEventListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20059a = "PhoneAccelerometerDetec";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final float f20060b = 9.80665f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private SensorManager f20061c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Sensor f20062d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private a f20063e;

    public interface a {
        void a(float f10, float f11, float f12);
    }

    public wi(Context context) {
        SensorManager sensorManager = (SensorManager) context.getSystemService("sensor");
        this.f20061c = sensorManager;
        this.f20062d = sensorManager.getDefaultSensor(1);
    }

    public void a() {
        Sensor sensor = this.f20062d;
        if (sensor != null) {
            this.f20061c.registerListener(this, sensor, 2);
        }
    }

    public void a(a aVar) {
        this.f20063e = aVar;
    }

    public void b() {
        try {
            this.f20061c.unregisterListener(this, this.f20062d);
        } catch (Throwable th2) {
            lw.c(f20059a, "unregister err: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // android.hardware.SensorEventListener
    public void onAccuracyChanged(Sensor sensor, int i10) {
    }

    @Override // android.hardware.SensorEventListener
    public void onSensorChanged(SensorEvent sensorEvent) {
        if (1 == sensorEvent.sensor.getType()) {
            float[] fArr = sensorEvent.values;
            float f10 = fArr[0];
            float f11 = fArr[1];
            float f12 = fArr[2];
            lw.a(f20059a, "onSensorChanged x:" + f10 + " y:" + f11 + " z:" + f12);
            a aVar = this.f20063e;
            if (aVar != null) {
                aVar.a(f10, f11, f12);
            }
        }
    }
}
