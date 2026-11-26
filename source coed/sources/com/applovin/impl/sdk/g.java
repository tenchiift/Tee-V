package com.applovin.impl.sdk;

import android.content.Intent;
import android.content.IntentFilter;
import com.applovin.impl.j7;
import com.applovin.impl.t3;
import java.lang.ref.WeakReference;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class g implements AppLovinBroadcastManager.Receiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private j7 f8290a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Object f8291b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final AtomicBoolean f8292c = new AtomicBoolean();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f8293d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final l f8294e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final WeakReference f8295f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private long f8296g;

    public interface a {
        void onAdRefresh();
    }

    public g(l lVar, a aVar) {
        this.f8295f = new WeakReference(aVar);
        this.f8294e = lVar;
    }

    private void e() {
        if (((Boolean) this.f8294e.a(t3.O7)).booleanValue()) {
            k();
        }
    }

    private void f() {
        if (((Boolean) this.f8294e.a(t3.O7)).booleanValue()) {
            synchronized (this.f8291b) {
                try {
                    if (this.f8293d) {
                        this.f8294e.Q();
                        if (p.a()) {
                            this.f8294e.Q().a("AdRefreshManager", "Fullscreen ad dismissed but banner ad refresh paused by publisher. Waiting for publisher to resume banner ad refresh.");
                        }
                    } else if (this.f8294e.o0().isApplicationPaused()) {
                        this.f8294e.Q();
                        if (p.a()) {
                            this.f8294e.Q().a("AdRefreshManager", "Waiting for the application to enter foreground to resume the timer.");
                        }
                    } else {
                        j7 j7Var = this.f8290a;
                        if (j7Var != null) {
                            j7Var.e();
                        }
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void i() {
        l();
        if (((a) this.f8295f.get()) != null) {
        }
    }

    private void k() {
        synchronized (this.f8291b) {
            try {
                j7 j7Var = this.f8290a;
                if (j7Var != null) {
                    j7Var.d();
                } else {
                    this.f8294e.Q();
                    if (p.a()) {
                        this.f8294e.Q().a("AdRefreshManager", "An ad load is in progress. Will pause refresh once the ad finishes loading.");
                    }
                    this.f8292c.set(true);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void l() {
        synchronized (this.f8291b) {
            try {
                this.f8290a = null;
                if (!((Boolean) this.f8294e.a(t3.P7)).booleanValue()) {
                    AppLovinBroadcastManager.unregisterReceiver(this);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void n() {
        synchronized (this.f8291b) {
            try {
                j7 j7Var = this.f8290a;
                if (j7Var != null) {
                    j7Var.e();
                } else {
                    this.f8292c.set(false);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a() {
        synchronized (this.f8291b) {
            try {
                j7 j7Var = this.f8290a;
                if (j7Var != null) {
                    j7Var.a();
                    l();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(long j) {
        synchronized (this.f8291b) {
            try {
                a();
                this.f8296g = j;
                this.f8290a = j7.a(j, this.f8294e, new ah.o(this, 5));
                if (!((Boolean) this.f8294e.a(t3.P7)).booleanValue()) {
                    AppLovinBroadcastManager.registerReceiver(this, new IntentFilter(SessionTracker.ACTION_APPLICATION_PAUSED));
                    AppLovinBroadcastManager.registerReceiver(this, new IntentFilter(SessionTracker.ACTION_APPLICATION_RESUMED));
                    AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.fullscreen_ad_displayed"));
                    AppLovinBroadcastManager.registerReceiver(this, new IntentFilter("com.applovin.fullscreen_ad_hidden"));
                }
                if (((Boolean) this.f8294e.a(t3.O7)).booleanValue() && (this.f8294e.J().d() || this.f8294e.o0().isApplicationPaused())) {
                    this.f8290a.d();
                }
                if (this.f8292c.compareAndSet(true, false) && ((Boolean) this.f8294e.a(t3.Q7)).booleanValue()) {
                    this.f8294e.Q();
                    if (p.a()) {
                        this.f8294e.Q().a("AdRefreshManager", "Pausing refresh for a previous request.");
                    }
                    this.f8290a.d();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public long b() {
        long jC;
        synchronized (this.f8291b) {
            try {
                j7 j7Var = this.f8290a;
                jC = j7Var != null ? j7Var.c() : -1L;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return jC;
    }

    public void c() {
        if (((Boolean) this.f8294e.a(t3.N7)).booleanValue()) {
            k();
        }
    }

    public void d() {
        boolean z10;
        if (((Boolean) this.f8294e.a(t3.N7)).booleanValue()) {
            synchronized (this.f8291b) {
                try {
                    if (this.f8293d) {
                        this.f8294e.Q();
                        if (p.a()) {
                            this.f8294e.Q().a("AdRefreshManager", "Application resumed but banner ad refresh paused by publisher. Waiting for publisher to resume banner ad refresh.");
                        }
                        return;
                    }
                    if (this.f8294e.J().d()) {
                        this.f8294e.Q();
                        if (p.a()) {
                            this.f8294e.Q().a("AdRefreshManager", "Waiting for the full screen ad to be dismissed to resume the timer.");
                        }
                        return;
                    }
                    if (this.f8290a != null) {
                        long jB = this.f8296g - b();
                        long jLongValue = ((Long) this.f8294e.a(t3.M7)).longValue();
                        if (jLongValue < 0 || jB <= jLongValue) {
                            this.f8290a.e();
                            z10 = false;
                        } else {
                            a();
                            z10 = true;
                        }
                    } else {
                        z10 = false;
                    }
                    if (z10 && ((a) this.f8295f.get()) == null) {
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    public boolean g() {
        return this.f8293d;
    }

    public boolean h() {
        boolean z10;
        synchronized (this.f8291b) {
            z10 = this.f8290a != null;
        }
        return z10;
    }

    public void j() {
        synchronized (this.f8291b) {
            k();
            this.f8293d = true;
        }
    }

    public void m() {
        synchronized (this.f8291b) {
            n();
            this.f8293d = false;
        }
    }

    @Override // com.applovin.impl.sdk.AppLovinBroadcastManager.Receiver
    public void onReceive(Intent intent, Map map) {
        String action = intent.getAction();
        if (SessionTracker.ACTION_APPLICATION_PAUSED.equals(action)) {
            c();
            return;
        }
        if (SessionTracker.ACTION_APPLICATION_RESUMED.equals(action)) {
            d();
        } else if ("com.applovin.fullscreen_ad_displayed".equals(action)) {
            e();
        } else if ("com.applovin.fullscreen_ad_hidden".equals(action)) {
            f();
        }
    }
}
