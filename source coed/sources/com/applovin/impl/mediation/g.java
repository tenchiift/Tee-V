package com.applovin.impl.mediation;

import android.text.TextUtils;
import com.applovin.impl.a3;
import com.applovin.impl.m3;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.mediation.MaxAdFormat;
import com.applovin.mediation.adapter.MaxAdapter;
import com.applovin.mediation.adapters.MediationAdapterBase;
import com.applovin.sdk.AppLovinSdk;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class g {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f7472b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final com.applovin.impl.sdk.p f7473c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Map f7471a = DesugarCollections.synchronizedMap(new HashMap(16));

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Object f7474d = new Object();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Map f7475e = new HashMap();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final Set f7476f = new HashSet();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Object f7477g = new Object();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Set f7478h = new HashSet();

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final String f7479a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final String f7480b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final MaxAdFormat f7481c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final JSONObject f7482d;

        public a(String str, String str2, a3 a3Var, com.applovin.impl.sdk.l lVar) {
            this.f7479a = str;
            this.f7480b = str2;
            JSONObject jSONObject = new JSONObject();
            this.f7482d = jSONObject;
            JsonUtils.putString(jSONObject, "class", str);
            JsonUtils.putString(jSONObject, "operation", str2);
            if (a3Var == null) {
                this.f7481c = null;
            } else {
                this.f7481c = a3Var.getFormat();
                JsonUtils.putString(jSONObject, "format", a3Var.getFormat().getLabel());
            }
        }

        public JSONObject a() {
            return this.f7482d;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            a aVar = (a) obj;
            if (!this.f7479a.equals(aVar.f7479a) || !this.f7480b.equals(aVar.f7480b)) {
                return false;
            }
            MaxAdFormat maxAdFormat = this.f7481c;
            MaxAdFormat maxAdFormat2 = aVar.f7481c;
            return maxAdFormat == null ? maxAdFormat2 == null : maxAdFormat.equals(maxAdFormat2);
        }

        public int hashCode() {
            int iA = a0.a.a(this.f7479a.hashCode() * 31, 31, this.f7480b);
            MaxAdFormat maxAdFormat = this.f7481c;
            return iA + (maxAdFormat != null ? maxAdFormat.hashCode() : 0);
        }

        public String toString() {
            return "DisabledAdapterInfo{className='" + this.f7479a + "', operationTag='" + this.f7480b + "', format=" + this.f7481c + '}';
        }
    }

    public g(com.applovin.impl.sdk.l lVar) {
        if (lVar == null) {
            throw new IllegalArgumentException("No sdk specified");
        }
        this.f7472b = lVar;
        this.f7473c = lVar.Q();
    }

    private h a(m3 m3Var, Class cls, boolean z10) {
        try {
            return new h(m3Var, (MediationAdapterBase) cls.getConstructor(AppLovinSdk.class).newInstance(this.f7472b.A0()), z10, this.f7472b);
        } catch (Throwable th2) {
            com.applovin.impl.sdk.p.c("MediationAdapterManager", "Failed to load adapter: " + m3Var, th2);
            return null;
        }
    }

    private Class a(String str) {
        try {
            Class<?> cls = Class.forName(str);
            if (MaxAdapter.class.isAssignableFrom(cls)) {
                return cls.asSubclass(MaxAdapter.class);
            }
            com.applovin.impl.sdk.p.h("MediationAdapterManager", str + " error: not an instance of '" + MaxAdapter.class.getName() + "'.");
            return null;
        } catch (Throwable unused) {
            return null;
        }
    }

    public h a(m3 m3Var) {
        return a(m3Var, false);
    }

    public h a(m3 m3Var, boolean z10) {
        Class clsA;
        h hVar;
        if (m3Var == null) {
            throw new IllegalArgumentException("No adapter spec specified");
        }
        String strC = m3Var.c();
        String strB = m3Var.b();
        if (TextUtils.isEmpty(strC)) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7473c.b("MediationAdapterManager", "No adapter name provided for " + strB + ", not loading the adapter ");
            }
            return null;
        }
        if (TextUtils.isEmpty(strB)) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7473c.b("MediationAdapterManager", "Unable to find default className for '" + strC + "'");
            }
            return null;
        }
        if (z10 && (hVar = (h) this.f7471a.get(strB)) != null) {
            return hVar;
        }
        synchronized (this.f7474d) {
            try {
                if (this.f7476f.contains(strB)) {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f7473c.a("MediationAdapterManager", "Not attempting to load " + strC + " due to prior errors");
                    }
                    return null;
                }
                if (this.f7475e.containsKey(strB)) {
                    clsA = (Class) this.f7475e.get(strB);
                } else {
                    clsA = a(strB);
                    if (clsA == null) {
                        if (com.applovin.impl.sdk.p.a()) {
                            this.f7473c.k("MediationAdapterManager", "Adapter " + strC + " could not be loaded, class " + strB + " not found");
                        }
                        this.f7476f.add(strB);
                        return null;
                    }
                }
                h hVarA = a(m3Var, clsA, z10);
                if (hVarA == null) {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f7473c.b("MediationAdapterManager", "Failed to load " + strC);
                    }
                    this.f7476f.add(strB);
                    return null;
                }
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7473c.a("MediationAdapterManager", "Loaded " + strC);
                }
                this.f7475e.put(strB, clsA);
                if (z10) {
                    this.f7471a.put(m3Var.b(), hVarA);
                }
                return hVarA;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Collection a() {
        ArrayList arrayList;
        synchronized (this.f7477g) {
            try {
                arrayList = new ArrayList(this.f7478h.size());
                Iterator it = this.f7478h.iterator();
                while (it.hasNext()) {
                    arrayList.add(((a) it.next()).a());
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return arrayList;
    }

    public void a(String str, String str2, a3 a3Var) {
        synchronized (this.f7477g) {
            try {
                this.f7472b.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7472b.Q().b("MediationAdapterManager", "Adding " + str + " to list of disabled adapters.");
                }
                this.f7478h.add(new a(str, str2, a3Var, this.f7472b));
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Collection b() {
        Set setUnmodifiableSet;
        synchronized (this.f7474d) {
            setUnmodifiableSet = DesugarCollections.unmodifiableSet(this.f7476f);
        }
        return setUnmodifiableSet;
    }

    public Collection c() {
        Set setUnmodifiableSet;
        synchronized (this.f7474d) {
            try {
                HashSet hashSet = new HashSet(this.f7475e.size());
                Iterator it = this.f7475e.values().iterator();
                while (it.hasNext()) {
                    hashSet.add(((Class) it.next()).getName());
                }
                setUnmodifiableSet = DesugarCollections.unmodifiableSet(hashSet);
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return setUnmodifiableSet;
    }
}
