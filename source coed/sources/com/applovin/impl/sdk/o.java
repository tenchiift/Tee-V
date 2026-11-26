package com.applovin.impl.sdk;

import android.app.ActivityManager;
import com.applovin.impl.a3;
import com.applovin.impl.f2;
import com.applovin.impl.h2;
import com.applovin.impl.q7;
import com.applovin.impl.sdk.ad.AppLovinAdImpl;
import com.applovin.impl.ta;
import com.applovin.impl.y3;
import com.applovin.impl.z4;
import com.applovin.sdk.AppLovinSdkUtils;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class o {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final a f8530l = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final l f8531a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private long f8533c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Long f8534d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private long f8535e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private long f8538h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Object f8539i;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final AtomicBoolean f8532b = new AtomicBoolean();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final Object f8536f = new Object();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final AtomicBoolean f8537g = new AtomicBoolean();
    private final Map j = new HashMap();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final Object f8540k = new Object();

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private long f8541a = -1;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f8542b;

        public static /* synthetic */ int a(a aVar) {
            int i10 = aVar.f8542b;
            aVar.f8542b = i10 + 1;
            return i10;
        }

        public int a() {
            return this.f8542b;
        }

        public boolean a(Object obj) {
            return obj instanceof a;
        }

        public long b() {
            return this.f8541a;
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            return aVar.a((Object) this) && b() == aVar.b() && a() == aVar.a();
        }

        public int hashCode() {
            long jB = b();
            return a() + ((((int) (jB ^ (jB >>> 32))) + 59) * 59);
        }

        public String toString() {
            return "FullScreenAdTracker.LostShowAttemptsData(lastAttemptedTimeMillis=" + b() + ", attemptCount=" + a() + ")";
        }
    }

    public o(l lVar) {
        this.f8531a = lVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(Long l10) {
        if (e() && System.currentTimeMillis() - this.f8538h >= l10.longValue()) {
            this.f8531a.Q();
            if (p.a()) {
                this.f8531a.Q().a("FullScreenAdTracker", "Resetting \"pending display\" state...");
            }
            this.f8537g.set(false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(Long l10, Object obj) {
        if (this.f8532b.get() && System.currentTimeMillis() - this.f8533c >= l10.longValue()) {
            this.f8531a.Q();
            if (p.a()) {
                this.f8531a.Q().a("FullScreenAdTracker", "Resetting \"display\" state...");
            }
            HashMap map = new HashMap();
            if (obj instanceof com.applovin.impl.sdk.ad.b) {
                map.putAll(h2.a((AppLovinAdImpl) obj));
            } else if (obj instanceof a3) {
                map.putAll(h2.a((a3) obj));
            }
            this.f8531a.E().a(f2.f6590j1, "fullscreenAdDisplayStateTimeout", map);
            b(obj);
        }
    }

    public Object a() {
        return this.f8539i;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0066  */
    public void a(Object obj) {
        if (!y3.a(obj) && this.f8532b.compareAndSet(false, true)) {
            this.f8539i = obj;
            this.f8533c = System.currentTimeMillis();
            this.f8531a.Q();
            if (p.a()) {
                this.f8531a.Q().a("FullScreenAdTracker", "Setting fullscreen ad displayed: " + this.f8533c);
            }
            ActivityManager.MemoryInfo memoryInfoA = q7.a((ActivityManager) l.p().getSystemService("activity"));
            if (memoryInfoA != null) {
                long j = this.f8535e;
                if (j > 0) {
                    this.f8534d = Long.valueOf(j - memoryInfoA.availMem);
                    this.f8535e = 0L;
                } else {
                    this.f8534d = null;
                }
            } else {
                this.f8534d = null;
            }
            AppLovinBroadcastManager.sendBroadcastWithAdObject("com.applovin.fullscreen_ad_displayed", obj);
            Long l10 = (Long) this.f8531a.a(z4.O1);
            if (l10.longValue() >= 0) {
                AppLovinSdkUtils.runOnUiThreadDelayed(new d0(this, l10, obj, 0), l10.longValue());
            }
        }
    }

    public void a(String str) {
        synchronized (this.f8540k) {
            this.j.remove(str);
        }
    }

    public void a(boolean z10) {
        synchronized (this.f8536f) {
            try {
                this.f8537g.set(z10);
                if (z10) {
                    this.f8538h = System.currentTimeMillis();
                    this.f8531a.Q();
                    if (p.a()) {
                        this.f8531a.Q().a("FullScreenAdTracker", "Setting fullscreen ad pending display: " + this.f8538h);
                    }
                    ActivityManager.MemoryInfo memoryInfoA = q7.a((ActivityManager) l.p().getSystemService("activity"));
                    if (memoryInfoA != null) {
                        this.f8535e = memoryInfoA.availMem;
                    }
                    Long l10 = (Long) this.f8531a.a(z4.N1);
                    if (l10.longValue() >= 0) {
                        AppLovinSdkUtils.runOnUiThreadDelayed(new ta(1, this, l10), l10.longValue());
                    }
                } else {
                    this.f8538h = 0L;
                    this.f8531a.Q();
                    if (p.a()) {
                        this.f8531a.Q().a("FullScreenAdTracker", "Setting fullscreen ad not pending display: " + System.currentTimeMillis());
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public long b() {
        return this.f8533c;
    }

    public a b(String str) {
        a aVar;
        synchronized (this.f8540k) {
            aVar = (a) this.j.get(str);
            if (aVar == null) {
                aVar = f8530l;
            }
        }
        return aVar;
    }

    public void b(Object obj) {
        if (!y3.a(obj) && this.f8532b.compareAndSet(true, false)) {
            this.f8539i = null;
            this.f8531a.Q();
            if (p.a()) {
                this.f8531a.Q().a("FullScreenAdTracker", "Setting fullscreen ad hidden: " + System.currentTimeMillis());
            }
            AppLovinBroadcastManager.sendBroadcastWithAdObject("com.applovin.fullscreen_ad_hidden", obj);
        }
    }

    public Long c() {
        return this.f8534d;
    }

    public void c(String str) {
        synchronized (this.f8540k) {
            try {
                a aVar = (a) this.j.get(str);
                if (aVar == null) {
                    aVar = new a();
                    this.j.put(str, aVar);
                }
                aVar.f8541a = System.currentTimeMillis();
                a.a(aVar);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public boolean d() {
        return this.f8532b.get();
    }

    public boolean e() {
        return this.f8537g.get();
    }
}
