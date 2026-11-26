package com.applovin.impl.mediation;

import android.app.Activity;
import com.applovin.impl.b5;
import com.applovin.impl.f2;
import com.applovin.impl.f6;
import com.applovin.impl.h2;
import com.applovin.impl.l6;
import com.applovin.impl.m1;
import com.applovin.impl.m3;
import com.applovin.impl.m5;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.impl.t3;
import com.applovin.impl.u4;
import com.applovin.impl.z4;
import com.applovin.mediation.adapter.MaxAdapter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f7458a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.applovin.impl.sdk.p f7459b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final AtomicBoolean f7460c = new AtomicBoolean();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Set f7461d = new HashSet();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Object f7462e = new Object();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final JSONArray f7463f = new JSONArray();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final LinkedHashMap f7464g = new LinkedHashMap();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Object f7465h = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final Map f7466i = new HashMap();
    private final Map j = new HashMap();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final Object f7467k = new Object();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private List f7468l;

    public f(com.applovin.impl.sdk.l lVar) {
        this.f7458a = lVar;
        this.f7459b = lVar.Q();
    }

    private m3 a(m3 m3Var) {
        List<m3> list;
        if (((Boolean) this.f7458a.a(t3.I8)).booleanValue()) {
            m3 m3Var2 = (m3) this.f7466i.get(m3Var.b());
            return m3Var2 != null ? m3Var2 : m3Var;
        }
        if (!this.f7458a.u0().c() || (list = this.f7468l) == null) {
            return m3Var;
        }
        for (m3 m3Var3 : list) {
            if (m3Var3.b().equals(m3Var.b())) {
                return m3Var3;
            }
        }
        return null;
    }

    private List a(JSONArray jSONArray, JSONObject jSONObject) {
        ArrayList arrayList = new ArrayList(jSONArray.length());
        for (int i10 = 0; i10 < jSONArray.length(); i10++) {
            arrayList.add(new m3(Collections.EMPTY_MAP, JsonUtils.getJSONObject(jSONArray, i10, (JSONObject) null), jSONObject, this.f7458a));
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(u4 u4Var, MaxAdapter.InitializationStatus initializationStatus, String str) {
        if (initializationStatus == null || initializationStatus == MaxAdapter.InitializationStatus.INITIALIZING) {
            m1.a("Adapters should never report a null or INITIALIZING status.", new Object[0]);
            u4Var.a("Adapter reported INITIALIZING");
        } else if (initializationStatus == MaxAdapter.InitializationStatus.INITIALIZED_FAILURE) {
            u4Var.a(str);
        } else {
            u4Var.b(initializationStatus);
        }
    }

    private void c(m3 m3Var) {
        String strB = m3Var.b();
        synchronized (this.f7462e) {
            try {
                if (this.f7461d.contains(strB)) {
                    return;
                }
                this.f7461d.add(strB);
                this.f7458a.R().d(f2.f6572d0, h2.a(m3Var));
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public u4 a(m3 m3Var, Activity activity) {
        m3 m3VarA = a(m3Var);
        if (m3VarA == null) {
            return u4.a("AdapterInitialization:" + m3Var.c(), MaxAdapter.InitializationStatus.DOES_NOT_APPLY);
        }
        String strB = m3Var.b();
        synchronized (this.f7467k) {
            try {
                u4 u4Var = (u4) this.j.get(strB);
                if (u4Var != null) {
                    boolean z10 = false;
                    boolean z11 = m3VarA.q() && u4Var.e();
                    if (((Boolean) this.f7458a.a(z4.Y6)).booleanValue() && u4Var.a()) {
                        z10 = true;
                    }
                    if (!z11 && !z10) {
                        return u4Var;
                    }
                }
                u4 u4Var2 = new u4("AdapterInitialization:" + m3Var.c());
                this.j.put(strB, u4Var2);
                h hVarA = this.f7458a.V().a(m3VarA);
                if (hVarA == null) {
                    u4Var2.a("Adapter implementation not found");
                    return u4Var2;
                }
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7459b.d("MediationAdapterInitializationManager", "Initializing adapter " + m3VarA);
                }
                c(m3VarA);
                hVarA.a(MaxAdapterParametersImpl.a(m3VarA), activity, new c5.s(u4Var2));
                l6.a(m3VarA.m(), u4Var2, "The adapter (" + m3Var.c() + ") timed out initializing", "MediationAdapterInitializationManager", this.f7458a);
                return u4Var2;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Integer a(String str) {
        Integer num;
        synchronized (this.f7465h) {
            num = (Integer) this.f7464g.get(str);
        }
        return num;
    }

    public Set a() {
        HashSet hashSet;
        synchronized (this.f7465h) {
            hashSet = new HashSet(this.f7464g.keySet());
        }
        return hashSet;
    }

    public void a(Activity activity) {
        if (this.f7460c.compareAndSet(false, true)) {
            String str = (String) this.f7458a.a(b5.G);
            if (StringUtils.isValidString(str)) {
                try {
                    JSONObject jSONObject = new JSONObject(str);
                    List<m3> listA = a(JsonUtils.getJSONArray(jSONObject, this.f7458a.u0().c() ? "test_mode_auto_init_adapters" : "auto_init_adapters", new JSONArray()), jSONObject);
                    this.f7468l = listA;
                    for (m3 m3Var : listA) {
                        this.f7466i.put(m3Var.b(), m3Var);
                    }
                    long j = StringUtils.parseLong(this.f7458a.p0().getExtraParameters().get("adapter_initialization_delay_ms"), -1L);
                    m5 m5Var = new m5(listA, activity, this.f7458a);
                    if (j > 0) {
                        this.f7458a.s0().a(m5Var, f6.b.MEDIATION, j);
                    } else {
                        this.f7458a.s0().a(m5Var);
                    }
                } catch (JSONException e10) {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f7459b.a("MediationAdapterInitializationManager", "Failed to parse auto-init adapters JSON", e10);
                    }
                    m1.a((Throwable) e10);
                }
            }
        }
    }

    public void a(m3 m3Var, long j, MaxAdapter.InitializationStatus initializationStatus, String str) {
        boolean zB;
        if (initializationStatus == null || initializationStatus == MaxAdapter.InitializationStatus.INITIALIZING) {
            return;
        }
        synchronized (this.f7465h) {
            try {
                zB = b(m3Var);
                if (!zB) {
                    this.f7464g.put(m3Var.b(), Integer.valueOf(initializationStatus.getCode()));
                    JSONObject jSONObject = new JSONObject();
                    JsonUtils.putString(jSONObject, "class", m3Var.b());
                    JsonUtils.putString(jSONObject, "init_status", String.valueOf(initializationStatus.getCode()));
                    JsonUtils.putLong(jSONObject, "init_time_ms", j);
                    JsonUtils.putString(jSONObject, "error_message", JSONObject.quote(str));
                    this.f7463f.put(jSONObject);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        if (zB) {
            return;
        }
        this.f7458a.a(m3Var);
        this.f7458a.Z();
        this.f7458a.u().a(initializationStatus, m3Var.b());
    }

    public void a(MaxAdapter.InitializationStatus initializationStatus) {
        synchronized (this.f7465h) {
            this.f7464g.put("com.applovin.mediation.adapters.AppLovinMediationAdapter", Integer.valueOf(initializationStatus.getCode()));
        }
        this.f7458a.u().a(initializationStatus, "com.applovin.mediation.adapters.AppLovinMediationAdapter");
    }

    public JSONArray b() {
        JSONArray jSONArrayShallowCopy;
        synchronized (this.f7465h) {
            jSONArrayShallowCopy = JsonUtils.shallowCopy(this.f7463f);
        }
        return jSONArrayShallowCopy;
    }

    public boolean b(m3 m3Var) {
        boolean zContainsKey;
        synchronized (this.f7465h) {
            zContainsKey = this.f7464g.containsKey(m3Var.b());
        }
        return zContainsKey;
    }

    public boolean c() {
        return this.f7460c.get();
    }
}
