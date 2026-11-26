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
public class n1 implements SensorEventListener, AppLovinBroadcastManager.Receiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f7651a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final h0 f7652b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Sensor f7653c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final a f7654d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private float f7655e;

    public interface a {
        void a();

        void b();
    }

    public n1(com.applovin.impl.sdk.l lVar, a aVar) {
        this.f7651a = lVar;
        h0 h0Var = new h0();
        this.f7652b = h0Var;
        this.f7653c = h0Var.a(1);
        this.f7654d = aVar;
    }

    public void a() {
        if (Boolean.parseBoolean(this.f7651a.p0().getExtraParameters().get("disable_sensor_data_collection"))) {
            return;
        }
        this.f7652b.b(this);
        this.f7652b.b(this, this.f7653c, (int) TimeUnit.MILLISECONDS.toMicros(50L), this.f7651a.Q());
        AppLovinBroadcastManager.unregisterReceiver(this);
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter(SessionTracker.ACTION_APPLICATION_PAUSED));
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter(SessionTracker.ACTION_APPLICATION_RESUMED));
    }

    public void b() {
        AppLovinBroadcastManager.unregisterReceiver(this);
        this.f7652b.b(this);
    }

    @Override // android.hardware.SensorEventListener
    public void onAccuracyChanged(Sensor sensor, int i10) {
    }

    @Override // com.applovin.impl.sdk.AppLovinBroadcastManager.Receiver
    public void onReceive(Intent intent, Map map) {
        String action = intent.getAction();
        if (SessionTracker.ACTION_APPLICATION_PAUSED.equals(action)) {
            this.f7652b.b(this);
        } else if (SessionTracker.ACTION_APPLICATION_RESUMED.equals(action)) {
            a();
        }
    }

    @Override // android.hardware.SensorEventListener
    public void onSensorChanged(SensorEvent sensorEvent) {
        if (sensorEvent.sensor.getType() == 1) {
            float fMax = Math.max(Math.min(sensorEvent.values[2] / 9.81f, 1.0f), -1.0f);
            float f10 = this.f7655e;
            float f11 = (fMax * 0.5f) + (f10 * 0.5f);
            this.f7655e = f11;
            if (f10 < 0.8f && f11 > 0.8f) {
                this.f7654d.a();
            } else {
                if (f10 <= -0.8f || f11 >= -0.8f) {
                    return;
                }
                this.f7654d.b();
            }
        }
    }
}
