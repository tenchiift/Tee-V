package com.applovin.impl.sdk;

import android.content.Intent;
import android.content.IntentFilter;
import android.os.SystemClock;
import com.applovin.impl.a9;
import com.applovin.impl.b5;
import com.applovin.impl.f2;
import com.applovin.impl.f6;
import com.applovin.impl.ia;
import com.applovin.impl.k5;
import com.applovin.impl.m1;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.impl.u6;
import com.applovin.impl.z4;
import com.applovin.sdk.AppLovinAdType;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class e implements AppLovinBroadcastManager.Receiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final l f8282a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final d f8283b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final List f8284c = DesugarCollections.synchronizedList(new ArrayList());

    public interface a {
        void a(com.applovin.impl.sdk.ad.b bVar);
    }

    public e(l lVar) {
        this.f8282a = lVar;
        this.f8283b = new d(lVar);
    }

    private d.a a(AppLovinAdType appLovinAdType) {
        d.a aVar;
        synchronized (this.f8284c) {
            try {
                Iterator it = this.f8284c.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        aVar = null;
                        break;
                    }
                    aVar = (d.a) it.next();
                    if (aVar.f().equals(appLovinAdType) && !a(aVar) && b(aVar)) {
                        break;
                    }
                }
                this.f8284c.remove(aVar);
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return aVar;
    }

    private void a() {
        synchronized (this.f8284c) {
            this.f8283b.a(new ArrayList(this.f8284c));
        }
    }

    private void a(a aVar, com.applovin.impl.sdk.ad.b bVar, d.a aVar2) {
        if (aVar == null) {
            return;
        }
        this.f8282a.Q();
        if (p.a()) {
            this.f8282a.Q().a("AdPersistenceManager", "Loading persisted ad");
        }
        aVar.a(bVar);
        this.f8283b.b(aVar2);
        this.f8282a.g().a(f2.Y, bVar);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(a aVar, d.a aVar2, com.applovin.impl.u uVar, com.applovin.impl.sdk.ad.b bVar, String str) {
        if (bVar == null || StringUtils.isValidString(str)) {
            a(aVar, aVar2, uVar, str);
        } else {
            a(aVar, bVar, aVar2);
        }
    }

    private void a(a aVar, d.a aVar2, com.applovin.impl.u uVar, String str) {
        if (aVar == null) {
            return;
        }
        this.f8282a.Q();
        if (p.a()) {
            this.f8282a.Q().a("AdPersistenceManager", str);
        }
        aVar.a(null);
        this.f8283b.b(aVar2);
        this.f8282a.g().a(f2.Z, uVar, new AppLovinError(-1, str));
    }

    private boolean a(d.a aVar) {
        return ((Long) this.f8282a.a(z4.f9022e1)).longValue() + SystemClock.elapsedRealtime() >= aVar.c();
    }

    private boolean b(d.a aVar) {
        long jB = aVar.b();
        return (jB == 0 || jB == l.o()) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c() {
        e();
        a();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(d.a aVar) {
        if (aVar == null) {
            this.f8282a.Q();
            if (p.a()) {
                this.f8282a.Q().a("AdPersistenceManager", "Ad failed to persist");
                return;
            }
            return;
        }
        this.f8284c.add(aVar);
        if (((Boolean) this.f8282a.a(z4.f9004c1)).booleanValue()) {
            h();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d() {
        this.f8282a.r0().b(b5.E);
        this.f8283b.a();
    }

    private void d(d.a aVar) {
        if (aVar != null && this.f8284c.remove(aVar)) {
            this.f8283b.b(aVar);
        }
    }

    private void e() {
        String str = (String) this.f8282a.r0().a(b5.E);
        if (str == null) {
            return;
        }
        JSONArray jsonArray = JsonUtils.toJsonArray(str, new JSONArray());
        for (int length = jsonArray.length() - 1; length >= 0; length--) {
            try {
                d.a aVarA = d.a.a(JsonUtils.getJSONObject(jsonArray, length, new JSONObject()), this.f8282a);
                if (aVarA != null) {
                    if (a(aVarA)) {
                        long jC = aVarA.c() - SystemClock.elapsedRealtime();
                        this.f8282a.g().d(f2.f6564a0, CollectionUtils.map("details", "ttl = " + jC + "ms"));
                    } else {
                        this.f8284c.add(0, aVarA);
                    }
                }
            } catch (Throwable th2) {
                this.f8282a.Q();
                if (p.a()) {
                    this.f8282a.Q().a("AdPersistenceManager", "Failed to deserialize persisted ad file path", th2);
                }
                this.f8282a.E().a("AdPersistenceManager", "deserializePersistedAdFilePath", th2);
            }
        }
    }

    private void f() {
        this.f8282a.s0().a((k5) new u6(this.f8282a, "loadPersistedAdFilesQueueAndCleanupAsync", new a9(this, 2)), f6.b.OTHER);
    }

    private void h() {
        ArrayList arrayList = new ArrayList();
        synchronized (this.f8284c) {
            try {
                Iterator it = this.f8284c.iterator();
                while (it.hasNext()) {
                    try {
                        arrayList.add(((d.a) it.next()).a());
                    } catch (Throwable th2) {
                        this.f8282a.Q();
                        if (p.a()) {
                            this.f8282a.Q().a("AdPersistenceManager", "Failed to serialize persisted ad file path", th2);
                        }
                        this.f8282a.E().a("AdPersistenceManager", "serializePersistedAdFilePath", th2);
                    }
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
        this.f8282a.r0().b(b5.E, new JSONArray((Collection) arrayList).toString());
    }

    public void a(com.applovin.impl.sdk.ad.b bVar) {
        if (bVar == null) {
            return;
        }
        d(d.a.a(bVar));
    }

    public void a(final com.applovin.impl.u uVar, final a aVar) {
        if (aVar == null) {
            this.f8282a.Q();
            if (p.a()) {
                this.f8282a.Q().b("AdPersistenceManager", "Persisted ad could not be retrieved: listener is null");
            }
            m1.a("Persisted ad could not be retrieved: listener is null", new Object[0]);
            return;
        }
        if (uVar == null) {
            a(aVar, null, null, "Persisted ad could not be retrieved: adZone is null");
            return;
        }
        this.f8282a.g().a(f2.X, uVar, (AppLovinError) null);
        final d.a aVarA = a(uVar.g());
        this.f8283b.a(aVarA, new d.c() { // from class: com.applovin.impl.sdk.w
            @Override // com.applovin.impl.sdk.d.c
            public final void a(com.applovin.impl.sdk.ad.b bVar, String str) {
                this.f8576a.a(aVar, aVarA, uVar, bVar, str);
            }
        });
    }

    public void b() {
        f();
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter(SessionTracker.ACTION_APPLICATION_PAUSED));
    }

    public void b(com.applovin.impl.sdk.ad.b bVar) {
        if (bVar == null) {
            return;
        }
        this.f8282a.g().a(f2.U, bVar);
        this.f8283b.b(bVar, new c5.r(this));
    }

    public void g() {
        this.f8282a.s0().a((k5) new u6(this.f8282a, "resetManagerState", new ia(this, 1)), f6.b.OTHER);
    }

    @Override // com.applovin.impl.sdk.AppLovinBroadcastManager.Receiver
    public void onReceive(Intent intent, Map map) {
        h();
    }
}
