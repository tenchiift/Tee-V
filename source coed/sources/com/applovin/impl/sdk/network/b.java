package com.applovin.impl.sdk.network;

import android.content.Intent;
import android.content.IntentFilter;
import android.text.TextUtils;
import com.applovin.impl.a9;
import com.applovin.impl.f6;
import com.applovin.impl.k5;
import com.applovin.impl.q7;
import com.applovin.impl.sdk.AppLovinBroadcastManager;
import com.applovin.impl.sdk.SessionTracker;
import com.applovin.impl.sdk.l;
import com.applovin.impl.sdk.p;
import com.applovin.impl.u6;
import com.applovin.impl.v2;
import com.applovin.impl.z4;
import com.applovin.sdk.AppLovinPostbackListener;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class b implements AppLovinBroadcastManager.Receiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final l f8485a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final p f8486b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int f8487c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final c f8488d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Object f8489e = new Object();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final List f8490f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Set f8491g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final List f8492h;

    public class a implements AppLovinPostbackListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ d f8493a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ AppLovinPostbackListener f8494b;

        public a(d dVar, AppLovinPostbackListener appLovinPostbackListener) {
            this.f8493a = dVar;
            this.f8494b = appLovinPostbackListener;
        }

        @Override // com.applovin.sdk.AppLovinPostbackListener
        public void onPostbackFailure(String str, int i10) {
            p unused = b.this.f8486b;
            if (p.a()) {
                b.this.f8486b.d("PersistentPostbackManager", "Failed to submit postback: " + this.f8493a + " with error code: " + i10 + "; will retry later...");
            }
            b.this.d(this.f8493a);
            v2.a(this.f8494b, str, i10);
            if (this.f8493a.c() == 1) {
                b.this.f8485a.E().a("dispatchPostback", str, i10, (String) null);
            }
        }

        @Override // com.applovin.sdk.AppLovinPostbackListener
        public void onPostbackSuccess(String str) {
            b.this.a(this.f8493a);
            p unused = b.this.f8486b;
            if (p.a()) {
                b.this.f8486b.a("PersistentPostbackManager", "Successfully submit postback: " + this.f8493a);
            }
            b.this.c();
            v2.a(this.f8494b, str);
        }
    }

    public b(l lVar) {
        ArrayList arrayList = new ArrayList();
        this.f8490f = arrayList;
        this.f8491g = new HashSet();
        this.f8492h = new ArrayList();
        if (lVar == null) {
            throw new IllegalArgumentException("No sdk specified");
        }
        this.f8485a = lVar;
        this.f8486b = lVar.Q();
        int iIntValue = ((Integer) lVar.a(z4.N2)).intValue();
        this.f8487c = iIntValue;
        if (!((Boolean) lVar.a(z4.Q2)).booleanValue()) {
            this.f8488d = null;
            return;
        }
        c cVar = new c(this, lVar);
        this.f8488d = cVar;
        arrayList.addAll(cVar.a(iIntValue));
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter(SessionTracker.ACTION_APPLICATION_PAUSED));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(d dVar) {
        synchronized (this.f8489e) {
            this.f8491g.remove(dVar);
            this.f8490f.remove(dVar);
        }
        if (p.a()) {
            this.f8486b.a("PersistentPostbackManager", "Dequeued postback: " + dVar);
        }
    }

    private void a(d dVar, AppLovinPostbackListener appLovinPostbackListener) {
        if (p.a()) {
            this.f8486b.a("PersistentPostbackManager", "Preparing to submit postback: " + dVar);
        }
        if (this.f8485a.G0() && !dVar.m()) {
            if (p.a()) {
                this.f8486b.a("PersistentPostbackManager", "Skipping postback dispatch because SDK is still initializing - postback will be dispatched afterwards");
                return;
            }
            return;
        }
        if (TextUtils.isEmpty(dVar.k())) {
            if (p.a()) {
                this.f8486b.b("PersistentPostbackManager", "Skipping empty postback dispatch...");
                return;
            }
            return;
        }
        synchronized (this.f8489e) {
            try {
                if (this.f8491g.contains(dVar)) {
                    if (p.a()) {
                        this.f8486b.a("PersistentPostbackManager", "Skipping in progress postback: " + dVar.k());
                    }
                    return;
                }
                dVar.l();
                Integer num = (Integer) this.f8485a.a(z4.M2);
                if (dVar.c() > num.intValue()) {
                    if (p.a()) {
                        this.f8486b.k("PersistentPostbackManager", "Exceeded maximum persisted attempt count of " + num + ". Dequeuing postback: " + dVar);
                    }
                    a(dVar);
                    return;
                }
                synchronized (this.f8489e) {
                    this.f8491g.add(dVar);
                }
                e.b(this.f8485a).b(dVar.k()).a(dVar.d()).b(dVar.i()).c(dVar.h()).a(dVar.g()).a(dVar.j() != null ? new JSONObject(dVar.j()) : null).b(dVar.o()).a(dVar.n()).a(dVar.f()).h(dVar.p()).e(dVar.e()).a();
                if (p.a()) {
                    this.f8486b.a("PersistentPostbackManager", "Submitting postback: " + dVar);
                }
                this.f8485a.i0();
                new a(dVar, appLovinPostbackListener);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void a(Runnable runnable, boolean z10, boolean z11) {
        if (!z10) {
            runnable.run();
        } else {
            this.f8485a.s0().a((k5) new u6(this.f8485a, z11, "runPostbackTask", runnable), f6.b.OTHER);
        }
    }

    private void b(d dVar) {
        a(dVar, (AppLovinPostbackListener) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(d dVar, AppLovinPostbackListener appLovinPostbackListener) {
        synchronized (this.f8489e) {
            c(dVar);
            a(dVar, appLovinPostbackListener);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        synchronized (this.f8489e) {
            try {
                Iterator it = this.f8492h.iterator();
                while (it.hasNext()) {
                    b((d) it.next());
                }
                this.f8492h.clear();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void c(d dVar) {
        synchronized (this.f8489e) {
            while (this.f8490f.size() > this.f8487c) {
                try {
                    this.f8490f.remove(0);
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            this.f8490f.add(dVar);
        }
        if (p.a()) {
            this.f8486b.a("PersistentPostbackManager", "Enqueued postback: " + dVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d(d dVar) {
        synchronized (this.f8489e) {
            this.f8491g.remove(dVar);
            this.f8492h.add(dVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void e() {
        synchronized (this.f8489e) {
            try {
                ArrayList arrayList = new ArrayList(this.f8490f);
                int size = arrayList.size();
                int i10 = 0;
                while (i10 < size) {
                    Object obj = arrayList.get(i10);
                    i10++;
                    b((d) obj);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a() {
        synchronized (this.f8489e) {
            this.f8490f.clear();
            this.f8492h.clear();
        }
        this.f8485a.s0().a((k5) this.f8488d, f6.b.OTHER);
    }

    public void a(d dVar, boolean z10) {
        a(dVar, z10, (AppLovinPostbackListener) null);
    }

    public void a(final d dVar, boolean z10, final AppLovinPostbackListener appLovinPostbackListener) {
        if (TextUtils.isEmpty(dVar.k())) {
            if (p.a()) {
                this.f8486b.b("PersistentPostbackManager", "Requested a postback dispatch for empty URL; nothing to do...");
            }
        } else {
            if (z10) {
                dVar.a();
            }
            a(new Runnable() { // from class: com.applovin.impl.sdk.network.f
                @Override // java.lang.Runnable
                public final void run() {
                    this.f8527a.b(dVar, appLovinPostbackListener);
                }
            }, q7.i(), dVar.m());
        }
    }

    public void b() {
        a((Runnable) new a9(this, 3), true, false);
    }

    public List d() {
        ArrayList arrayList = new ArrayList();
        synchronized (this.f8489e) {
            try {
                if (((Boolean) this.f8485a.a(z4.P2)).booleanValue()) {
                    arrayList.ensureCapacity(this.f8492h.size());
                    arrayList.addAll(this.f8492h);
                } else {
                    arrayList.ensureCapacity(this.f8490f.size());
                    arrayList.addAll(this.f8490f);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return arrayList;
    }

    public void e(d dVar) {
        a(dVar, true);
    }

    @Override // com.applovin.impl.sdk.AppLovinBroadcastManager.Receiver
    public void onReceive(Intent intent, Map map) {
        this.f8485a.s0().a((k5) this.f8488d, f6.b.OTHER);
    }
}
