package com.applovin.impl;

import android.content.Intent;
import android.content.IntentFilter;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import com.applovin.impl.sdk.AppLovinBroadcastManager;
import com.applovin.impl.sdk.SessionTracker;
import java.util.Map;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class y4 implements SensorEventListener, AppLovinBroadcastManager.Receiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final int f8953a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final float f8954b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final h0 f8955c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Sensor f8956d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Sensor f8957e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f8958f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private float[] f8959g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private float f8960h;

    public y4(com.applovin.impl.sdk.l lVar) {
        this.f8958f = lVar;
        h0 h0Var = new h0();
        this.f8955c = h0Var;
        this.f8956d = h0Var.a(9);
        this.f8957e = h0Var.a(4);
        this.f8953a = ((Integer) lVar.a(z4.f9105n4)).intValue();
        this.f8954b = ((Float) lVar.a(z4.f9096m4)).floatValue();
    }

    public float a() {
        float[] fArr = this.f8959g;
        if (fArr == null) {
            return 0.0f;
        }
        return (float) Math.toDegrees(Math.acos(fArr[2] / 9.81f));
    }

    public float b() {
        return this.f8960h;
    }

    public void c() {
        if (Boolean.parseBoolean(this.f8958f.p0().getExtraParameters().get("disable_sensor_data_collection"))) {
            return;
        }
        this.f8955c.b(this);
        if (((Boolean) this.f8958f.q0().a(z4.f9078k4)).booleanValue()) {
            this.f8955c.b(this, this.f8956d, (int) TimeUnit.MILLISECONDS.toMicros(this.f8953a), this.f8958f.Q());
        }
        if (((Boolean) this.f8958f.q0().a(z4.f9087l4)).booleanValue()) {
            this.f8955c.b(this, this.f8957e, (int) TimeUnit.MILLISECONDS.toMicros(this.f8953a), this.f8958f.Q());
        }
        AppLovinBroadcastManager.unregisterReceiver(this);
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter(SessionTracker.ACTION_APPLICATION_PAUSED));
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter(SessionTracker.ACTION_APPLICATION_RESUMED));
    }

    @Override // android.hardware.SensorEventListener
    public void onAccuracyChanged(Sensor sensor, int i10) {
    }

    @Override // com.applovin.impl.sdk.AppLovinBroadcastManager.Receiver
    public void onReceive(Intent intent, Map map) {
        String action = intent.getAction();
        if (SessionTracker.ACTION_APPLICATION_PAUSED.equals(action)) {
            this.f8955c.b(this);
        } else if (SessionTracker.ACTION_APPLICATION_RESUMED.equals(action)) {
            c();
        }
    }

    @Override // android.hardware.SensorEventListener
    public void onSensorChanged(SensorEvent sensorEvent) {
        if (sensorEvent.sensor.getType() == 9) {
            this.f8959g = sensorEvent.values;
            return;
        }
        if (sensorEvent.sensor.getType() == 4) {
            float f10 = this.f8960h * this.f8954b;
            this.f8960h = f10;
            this.f8960h = Math.abs(sensorEvent.values[2]) + Math.abs(sensorEvent.values[1]) + Math.abs(sensorEvent.values[0]) + f10;
        }
    }
}
