package com.applovin.impl.sdk;

import android.content.Intent;
import android.content.IntentFilter;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import com.applovin.impl.f2;
import com.applovin.impl.q7;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.z4;
import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.atomic.AtomicReference;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class i implements AppLovinBroadcastManager.Receiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final l f8313a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final AtomicReference f8314b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Handler f8315c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Handler f8316d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final AtomicLong f8317e = new AtomicLong(0);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private long f8318f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private long f8319g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private long f8320h;

    public enum b {
        INELIGIBLE,
        IDLE,
        MONITORING
    }

    public class c implements Runnable {
        private c() {
        }

        @Override // java.lang.Runnable
        public void run() {
            String str;
            if (i.this.f8314b.get() != b.MONITORING) {
                return;
            }
            long jCurrentTimeMillis = System.currentTimeMillis() - i.this.f8317e.get();
            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= i.this.f8318f) {
                i.this.f8316d.postDelayed(this, i.this.f8320h);
                return;
            }
            i.this.f8314b.set(b.INELIGIBLE);
            AppLovinBroadcastManager.unregisterReceiver(i.this);
            StackTraceElement[] stackTrace = Looper.getMainLooper().getThread().getStackTrace();
            if (stackTrace.length > 0) {
                StackTraceElement stackTraceElement = stackTrace[0];
                str = stackTraceElement.getClassName() + "." + stackTraceElement.getMethodName();
            } else {
                str = "None";
            }
            long seconds = TimeUnit.MILLISECONDS.toSeconds(System.currentTimeMillis() - l.o());
            HashMap map = new HashMap(3);
            map.put("top_main_method", str);
            map.put("source", i.this.f8313a.B0() ? "non_first_session" : "first_session");
            JSONObject jSONObject = new JSONObject();
            JsonUtils.putString(jSONObject, "seconds_since_app_launch", String.valueOf(seconds));
            List listA = i.this.f8313a.h().a();
            if (!CollectionUtils.isEmpty(listA)) {
                JsonUtils.putJsonArray(jSONObject, "ad_info", new JSONArray((Collection) listA));
            }
            map.put("details", jSONObject.toString());
            i.this.f8313a.E().d(f2.O0, map);
        }
    }

    public class d implements Runnable {
        private d() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (i.this.f8314b.get() != b.MONITORING) {
                return;
            }
            i.this.f8317e.set(System.currentTimeMillis());
            i.this.f8315c.postDelayed(this, i.this.f8319g);
        }
    }

    public i(l lVar) {
        this.f8313a = lVar;
        this.f8314b = new AtomicReference(!q7.c(lVar) ? b.IDLE : b.INELIGIBLE);
        this.f8315c = new Handler(l.p().getMainLooper());
        HandlerThread handlerThread = new HandlerThread("AppLovinSdk:anr_detector");
        handlerThread.start();
        this.f8316d = new Handler(handlerThread.getLooper());
    }

    private void b() {
        AtomicReference atomicReference = this.f8314b;
        b bVar = b.MONITORING;
        b bVar2 = b.IDLE;
        while (!atomicReference.compareAndSet(bVar, bVar2)) {
            if (atomicReference.get() != bVar) {
                this.f8313a.h().b(this);
            }
        }
        this.f8315c.removeCallbacksAndMessages(null);
        this.f8316d.removeCallbacksAndMessages(null);
        this.f8313a.h().b(this);
    }

    private void c() {
        if (((Boolean) this.f8313a.a(z4.f9089l6)).booleanValue() && this.f8313a.o0().getCurrentApplicationState() == SessionTracker.e.PAUSED) {
            return;
        }
        AtomicReference atomicReference = this.f8314b;
        b bVar = b.IDLE;
        b bVar2 = b.MONITORING;
        while (!atomicReference.compareAndSet(bVar, bVar2)) {
            if (atomicReference.get() != bVar) {
                this.f8313a.h().a(this);
            }
        }
        this.f8315c.post(new d());
        this.f8316d.postDelayed(new c(), this.f8320h / 2);
        this.f8313a.h().a(this);
    }

    private void d() {
        AppLovinBroadcastManager.unregisterReceiver(this);
        this.f8318f = ((Long) this.f8313a.a(z4.f9063i6)).longValue();
        this.f8319g = ((Long) this.f8313a.a(z4.f9071j6)).longValue();
        this.f8320h = ((Long) this.f8313a.a(z4.f9080k6)).longValue();
        if (((Boolean) this.f8313a.a(z4.f9089l6)).booleanValue()) {
            AppLovinBroadcastManager.registerReceiver(this, new IntentFilter(SessionTracker.ACTION_APPLICATION_PAUSED));
            AppLovinBroadcastManager.registerReceiver(this, new IntentFilter(SessionTracker.ACTION_APPLICATION_RESUMED));
        }
    }

    public void a() {
        if (this.f8314b.get() == b.INELIGIBLE) {
            return;
        }
        if (!((Boolean) this.f8313a.a(z4.f9054h6)).booleanValue()) {
            b();
        } else {
            d();
            c();
        }
    }

    @Override // com.applovin.impl.sdk.AppLovinBroadcastManager.Receiver
    public void onReceive(Intent intent, Map map) {
        String action = intent.getAction();
        if (SessionTracker.ACTION_APPLICATION_PAUSED.equals(action)) {
            b();
        } else if (SessionTracker.ACTION_APPLICATION_RESUMED.equals(action)) {
            c();
        }
    }
}
