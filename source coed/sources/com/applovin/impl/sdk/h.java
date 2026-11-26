package com.applovin.impl.sdk;

import com.applovin.impl.a3;
import com.applovin.impl.m1;
import com.applovin.impl.sdk.utils.JsonUtils;
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Map f8297a = new HashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Object f8298b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Map f8299c = new HashMap();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Object f8300d = new Object();

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private long f8301a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final JSONObject f8302b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final ArrayDeque f8303c;

        private b(a3 a3Var, c cVar) {
            JSONObject jSONObject = new JSONObject();
            this.f8302b = jSONObject;
            ArrayDeque arrayDeque = new ArrayDeque();
            this.f8303c = arrayDeque;
            a(cVar);
            JsonUtils.putString(jSONObject, "ad_unit_id", a3Var.getAdUnitId());
            JsonUtils.putString(jSONObject, "ad_format", a3Var.getFormat().getLabel());
            JsonUtils.putString(jSONObject, "network_name", a3Var.c());
            JsonUtils.putString(jSONObject, "adapter_class", a3Var.b());
            JsonUtils.putString(jSONObject, "adapter_version", a3Var.A());
            JsonUtils.putString(jSONObject, "bcode", a3Var.C());
            JsonUtils.putString(jSONObject, "creative_id", a3Var.getCreativeId());
            JsonUtils.putString(jSONObject, "operation", arrayDeque.toString());
        }

        private String a(String str) {
            return JsonUtils.getString(this.f8302b, str, "");
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void a(c cVar) {
            this.f8301a = System.currentTimeMillis();
            this.f8303c.add(cVar);
            JsonUtils.putString(this.f8302b, "operation", cVar.toString());
        }

        public JSONObject a() {
            return this.f8302b;
        }

        public String b() {
            return JsonUtils.getString(this.f8302b, "bcode", "");
        }

        public c c() {
            return (c) this.f8303c.getLast();
        }

        public String toString() {
            return "AdInfo{states='" + this.f8303c.toString() + "', adUnitId='" + a("ad_unit_id") + "', format='" + a("ad_format") + "', adapterName='" + a("network_name") + "', adapterClass='" + a("adapter_class") + "', adapterVersion='" + a("adapter_version") + "', bCode='" + b() + "', creativeId='" + a("creative_id") + "', updated=" + this.f8301a + '}';
        }
    }

    public enum c {
        LOADING("loading"),
        LOAD("load"),
        SHOW("show"),
        HIDE("hide"),
        CLICK("click"),
        DESTROY("destroy"),
        SHOW_ERROR("show_error");


        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final String f8312a;

        c(String str) {
            this.f8312a = str;
        }

        @Override // java.lang.Enum
        public String toString() {
            return this.f8312a;
        }
    }

    public interface d {
        void a(b bVar);
    }

    public h() {
        a();
    }

    private Set a(c cVar) {
        synchronized (this.f8298b) {
            try {
                Set set = (Set) this.f8297a.get(cVar);
                if (m1.a(set)) {
                    return set;
                }
                return new HashSet();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void a(b bVar, c cVar) {
        Iterator it = b(cVar).iterator();
        while (it.hasNext()) {
            ((d) it.next()).a(bVar);
        }
    }

    private Set b(c cVar) {
        HashSet hashSet;
        synchronized (this.f8298b) {
            hashSet = new HashSet(a(cVar));
        }
        return hashSet;
    }

    public void a() {
        synchronized (this.f8298b) {
            try {
                for (c cVar : c.values()) {
                    this.f8297a.put(cVar, new HashSet());
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(a3 a3Var, c cVar) {
        synchronized (this.f8300d) {
            try {
                String strC = a3Var.C();
                b bVar = (b) this.f8299c.get(strC);
                if (bVar == null) {
                    if (cVar == c.DESTROY) {
                        return;
                    }
                    bVar = new b(a3Var, cVar);
                    this.f8299c.put(strC, bVar);
                } else if (bVar.c() == cVar) {
                    return;
                } else {
                    bVar.a(cVar);
                }
                if (cVar == c.DESTROY) {
                    this.f8299c.remove(strC);
                }
                a(bVar, cVar);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(d dVar) {
        synchronized (this.f8298b) {
            try {
                Iterator it = this.f8297a.keySet().iterator();
                while (it.hasNext()) {
                    a((c) it.next()).remove(dVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(d dVar, Set set) {
        synchronized (this.f8298b) {
            try {
                Iterator it = set.iterator();
                while (it.hasNext()) {
                    a((c) it.next()).add(dVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
