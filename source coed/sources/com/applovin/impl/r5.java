package com.applovin.impl;

import android.content.Context;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.mediation.MaxError;
import com.applovin.sdk.AppLovinSdkUtils;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class r5 extends k5 {
    private static JSONObject j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final Object f8021k = new Object();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final Map f8022l = DesugarCollections.synchronizedMap(new HashMap());

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final c3 f8023g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Context f8024h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final b f8025i;

    public interface b {
        void a(JSONArray jSONArray);
    }

    public static class c implements e5.a, Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final b f8026a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final Object f8027b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f8028c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final AtomicBoolean f8029d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final Collection f8030e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private final com.applovin.impl.sdk.l f8031f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private final com.applovin.impl.sdk.p f8032g;

        private c(int i10, b bVar, com.applovin.impl.sdk.l lVar) {
            this.f8028c = i10;
            this.f8026a = bVar;
            this.f8031f = lVar;
            this.f8032g = lVar.Q();
            this.f8027b = new Object();
            this.f8030e = new ArrayList(i10);
            this.f8029d = new AtomicBoolean();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void a() {
            ArrayList arrayList;
            synchronized (this.f8027b) {
                arrayList = new ArrayList(this.f8030e);
            }
            JSONArray jSONArray = new JSONArray();
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                e5 e5Var = (e5) obj;
                try {
                    JSONObject jSONObject = new JSONObject();
                    f5 f5VarF = e5Var.f();
                    jSONObject.put("name", f5VarF.c());
                    jSONObject.put("class", f5VarF.b());
                    jSONObject.put("adapter_version", e5Var.a());
                    jSONObject.put("sdk_version", e5Var.d());
                    JSONObject jSONObject2 = new JSONObject();
                    MaxError maxErrorC = e5Var.c();
                    if (maxErrorC != null) {
                        jSONObject2.put("error_message", maxErrorC.getMessage());
                    } else {
                        jSONObject2.put("signal", e5Var.e());
                    }
                    jSONObject2.put("signal_collection_time_ms", e5Var.b());
                    jSONObject2.put("is_cached", e5Var.g());
                    jSONObject.put("data", jSONObject2);
                    jSONArray.put(jSONObject);
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f8032g.a("TaskCollectSignals", "Collected signal from " + f5VarF);
                    }
                } catch (JSONException e10) {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f8032g.a("TaskCollectSignals", "Failed to create signal data", e10);
                    }
                    this.f8031f.E().a("TaskCollectSignals", "createSignalsData", e10);
                }
            }
            a(jSONArray);
        }

        private void a(JSONArray jSONArray) {
            b bVar = this.f8026a;
            if (bVar != null) {
                bVar.a(jSONArray);
            }
        }

        @Override // com.applovin.impl.e5.a
        public void a(e5 e5Var) {
            boolean z10;
            synchronized (this.f8027b) {
                this.f8030e.add(e5Var);
                int i10 = this.f8028c - 1;
                this.f8028c = i10;
                z10 = i10 < 1;
            }
            if (z10 && this.f8029d.compareAndSet(false, true)) {
                if (q7.i() && ((Boolean) this.f8031f.a(z4.P)).booleanValue()) {
                    this.f8031f.s0().a((k5) new u6(this.f8031f, "handleSignalCollectionCompleted", new bb(this, 0)), f6.b.MEDIATION);
                } else {
                    a();
                }
            }
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.f8029d.compareAndSet(false, true)) {
                a();
            }
        }
    }

    public r5(c3 c3Var, Context context, com.applovin.impl.sdk.l lVar, b bVar) {
        super("TaskCollectSignals", lVar);
        this.f8023g = c3Var;
        this.f8024h = context;
        this.f8025i = bVar;
    }

    private void a(f5 f5Var, e5.a aVar) {
        if (f5Var.r()) {
            AppLovinSdkUtils.runOnUiThread(new com.applovin.impl.mediation.ads.i(this, f5Var, aVar, 2));
        } else {
            this.f7029a.Z().collectSignal(f5Var, this.f8024h, aVar);
        }
    }

    private void a(String str, Throwable th2) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "No signals collected: " + str, th2);
        }
        b bVar = this.f8025i;
        if (bVar != null) {
            bVar.a(new JSONArray());
        }
    }

    private void a(JSONArray jSONArray, JSONObject jSONObject) throws JSONException {
        c cVar = new c(jSONArray.length(), this.f8025i, this.f7029a);
        this.f7029a.s0().a(new u6(this.f7029a, "timeoutCollectSignal", cVar), f6.b.TIMEOUT, ((Long) this.f7029a.a(t3.H7)).longValue());
        for (int i10 = 0; i10 < jSONArray.length(); i10++) {
            a(new f5(this.f8023g, jSONArray.getJSONObject(i10), jSONObject, this.f7029a), cVar);
        }
    }

    public static void a(JSONObject jSONObject) {
        synchronized (f8021k) {
            j = jSONObject;
        }
    }

    public static void a(JSONObject jSONObject, com.applovin.impl.sdk.l lVar) {
        try {
            JSONObject jSONObject2 = JsonUtils.getJSONObject(jSONObject, "ad_unit_signal_providers", (JSONObject) null);
            if (jSONObject2 != null) {
                for (String str : JsonUtils.toList(jSONObject2.names())) {
                    f8022l.put(str, new HashSet(JsonUtils.getList(jSONObject2, str, null)));
                }
            }
        } catch (JSONException e10) {
            com.applovin.impl.sdk.p.c("TaskCollectSignals", "Failed to parse ad unit signal providers for JSON object: " + jSONObject, e10);
            lVar.E().a("TaskCollectSignals", "parseAdUnitSignalProvidersJSON", e10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(f5 f5Var, e5.a aVar) {
        this.f7029a.Z().collectSignal(f5Var, this.f8024h, aVar);
    }

    private void b(JSONArray jSONArray, JSONObject jSONObject) throws JSONException {
        Set set = (Set) f8022l.get(this.f8023g.b());
        if (set == null || set.isEmpty()) {
            a("No signal providers found for ad unit: " + this.f8023g.b(), (Throwable) null);
            return;
        }
        JSONArray jSONArray2 = new JSONArray();
        for (int i10 = 0; i10 < jSONArray.length(); i10++) {
            JSONObject jSONObject2 = jSONArray.getJSONObject(i10);
            if (set.contains(JsonUtils.getString(jSONObject2, "name", null))) {
                jSONArray2.put(jSONObject2);
            }
        }
        a(jSONArray2, jSONObject);
    }

    @Override // java.lang.Runnable
    public void run() {
        JSONArray jSONArray;
        try {
            synchronized (f8021k) {
                jSONArray = JsonUtils.getJSONArray(j, "signal_providers", null);
            }
            if (jSONArray != null && jSONArray.length() > 0) {
                if (f8022l.size() > 0) {
                    b(jSONArray, j);
                    return;
                } else {
                    a(jSONArray, j);
                    return;
                }
            }
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.k(this.f7030b, "Unable to find cached signal providers, fetching signal providers from SharedPreferences.");
            }
            JSONObject jSONObject = new JSONObject((String) this.f7029a.a(b5.F, JsonUtils.EMPTY_JSON));
            JSONArray jSONArray2 = JsonUtils.getJSONArray(jSONObject, "signal_providers", null);
            if (jSONArray2 != null && jSONArray2.length() != 0) {
                if (f8022l.size() > 0) {
                    b(jSONArray2, jSONObject);
                    return;
                } else {
                    a(jSONArray2, jSONObject);
                    return;
                }
            }
            a("No signal providers found", (Throwable) null);
        } catch (InterruptedException e10) {
            a("Failed to wait for signals", e10);
            this.f7029a.E().a("TaskCollectSignals", "waitForSignals", e10);
        } catch (JSONException e11) {
            a("Failed to parse signals JSON", e11);
            this.f7029a.E().a("TaskCollectSignals", "parseSignalsJSON", e11);
        } catch (Throwable th2) {
            a("Failed to collect signals", th2);
            this.f7029a.E().a("TaskCollectSignals", "collectSignals", th2);
        }
    }
}
