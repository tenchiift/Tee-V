package com.applovin.impl.sdk;

import com.applovin.impl.sdk.ad.AppLovinAdImpl;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final l f8285a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final p f8286b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Map f8288d = new HashMap();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Map f8289e = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Object f8287c = new Object();

    public f(l lVar) {
        this.f8285a = lVar;
        this.f8286b = lVar.Q();
        for (com.applovin.impl.u uVar : com.applovin.impl.u.a()) {
            this.f8288d.put(uVar, new r());
            this.f8289e.put(uVar, new r());
        }
    }

    private r b(com.applovin.impl.u uVar) {
        r rVar;
        synchronized (this.f8287c) {
            try {
                rVar = (r) this.f8289e.get(uVar);
                if (rVar == null) {
                    rVar = new r();
                    this.f8289e.put(uVar, rVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return rVar;
    }

    private r c(com.applovin.impl.u uVar) {
        synchronized (this.f8287c) {
            try {
                r rVarB = b(uVar);
                if (rVarB.b() > 0) {
                    return rVarB;
                }
                return d(uVar);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private r d(com.applovin.impl.u uVar) {
        r rVar;
        synchronized (this.f8287c) {
            try {
                rVar = (r) this.f8288d.get(uVar);
                if (rVar == null) {
                    rVar = new r();
                    this.f8288d.put(uVar, rVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return rVar;
    }

    public AppLovinAdImpl a(com.applovin.impl.u uVar) {
        AppLovinAdImpl appLovinAdImplA;
        synchronized (this.f8287c) {
            appLovinAdImplA = c(uVar).a();
        }
        return appLovinAdImplA;
    }

    public void a(AppLovinAdImpl appLovinAdImpl) {
        synchronized (this.f8287c) {
            try {
                d(appLovinAdImpl.getAdZone()).a(appLovinAdImpl);
                if (p.a()) {
                    this.f8286b.a("AdPreloadManager", "Ad enqueued: " + appLovinAdImpl);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void b(AppLovinAdImpl appLovinAdImpl) {
        synchronized (this.f8287c) {
            c(appLovinAdImpl.getAdZone()).b(appLovinAdImpl);
        }
    }

    public AppLovinAdImpl e(com.applovin.impl.u uVar) {
        com.applovin.impl.sdk.ad.c cVar;
        synchronized (this.f8287c) {
            try {
                r rVarD = d(uVar);
                if (rVarD.b() > 0) {
                    b(uVar).a(rVarD.a());
                    cVar = new com.applovin.impl.sdk.ad.c(uVar, this.f8285a);
                } else {
                    cVar = null;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        if (cVar != null) {
            if (p.a()) {
                this.f8286b.a("AdPreloadManager", "Retrieved ad of zone " + uVar + "...");
                return cVar;
            }
        } else if (p.a()) {
            this.f8286b.a("AdPreloadManager", "Unable to retrieve ad of zone " + uVar + "...");
        }
        return cVar;
    }

    public AppLovinAdBase f(com.applovin.impl.u uVar) {
        AppLovinAdImpl appLovinAdImplD;
        synchronized (this.f8287c) {
            appLovinAdImplD = c(uVar).d();
        }
        return appLovinAdImplD;
    }
}
