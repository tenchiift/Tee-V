package com.applovin.impl.sdk;

import com.applovin.impl.sdk.ad.AppLovinAdImpl;
import java.util.LinkedList;
import java.util.Queue;

/* JADX INFO: loaded from: classes.dex */
class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Queue f8553a = new LinkedList();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Object f8554b = new Object();

    public AppLovinAdImpl a() {
        AppLovinAdImpl appLovinAdImpl;
        synchronized (this.f8554b) {
            try {
                appLovinAdImpl = !c() ? (AppLovinAdImpl) this.f8553a.poll() : null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return appLovinAdImpl;
    }

    public void a(AppLovinAdImpl appLovinAdImpl) {
        synchronized (this.f8554b) {
            try {
                if (b() <= 25) {
                    this.f8553a.offer(appLovinAdImpl);
                } else {
                    p.h("AppLovinSdk", "Maximum queue capacity reached - discarding ad...");
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public int b() {
        int size;
        synchronized (this.f8554b) {
            size = this.f8553a.size();
        }
        return size;
    }

    public void b(AppLovinAdImpl appLovinAdImpl) {
        synchronized (this.f8554b) {
            this.f8553a.remove(appLovinAdImpl);
        }
    }

    public boolean c() {
        boolean z10;
        synchronized (this.f8554b) {
            z10 = b() == 0;
        }
        return z10;
    }

    public AppLovinAdImpl d() {
        AppLovinAdImpl appLovinAdImpl;
        synchronized (this.f8554b) {
            appLovinAdImpl = (AppLovinAdImpl) this.f8553a.peek();
        }
        return appLovinAdImpl;
    }
}
