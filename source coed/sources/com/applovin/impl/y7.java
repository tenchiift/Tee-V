package com.applovin.impl;

import com.applovin.impl.sdk.utils.JsonUtils;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class y7 implements s4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f8964a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f8965b;

    private y7(String str, String str2) {
        this.f8964a = str;
        this.f8965b = str2;
    }

    public static y7 a(q8 q8Var, com.applovin.impl.sdk.l lVar) {
        if (q8Var == null) {
            throw new IllegalArgumentException("No node specified.");
        }
        if (lVar == null) {
            throw new IllegalArgumentException("No sdk specified.");
        }
        try {
            return new y7((String) q8Var.a().get("apiFramework"), q8Var.d());
        } catch (Throwable th2) {
            lVar.Q();
            if (com.applovin.impl.sdk.p.a()) {
                lVar.Q().a("VastJavaScriptResource", "Error occurred while initializing", th2);
            }
            lVar.E().a("VastJavaScriptResource", th2);
            return null;
        }
    }

    public static y7 a(JSONObject jSONObject, com.applovin.impl.sdk.l lVar) {
        if (jSONObject == null) {
            return null;
        }
        return new y7(JsonUtils.getString(jSONObject, "api_framework", null), JsonUtils.getString(jSONObject, "javascript_resource_url", null));
    }

    @Override // com.applovin.impl.s4
    public JSONObject a() {
        JSONObject jSONObject = new JSONObject();
        JsonUtils.putString(jSONObject, "api_framework", this.f8964a);
        JsonUtils.putString(jSONObject, "javascript_resource_url", this.f8965b);
        return jSONObject;
    }

    public String b() {
        return this.f8964a;
    }

    public String c() {
        return this.f8965b;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            y7 y7Var = (y7) obj;
            String str = this.f8964a;
            if (str == null ? y7Var.f8964a != null : !str.equals(y7Var.f8964a)) {
                return false;
            }
            String str2 = this.f8965b;
            String str3 = y7Var.f8965b;
            if (str2 != null) {
                return str2.equals(str3);
            }
            if (str3 == null) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        String str = this.f8964a;
        int iHashCode = (str != null ? str.hashCode() : 0) * 31;
        String str2 = this.f8965b;
        return iHashCode + (str2 != null ? str2.hashCode() : 0);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("VastJavaScriptResource{apiFramework='");
        sb2.append(this.f8964a);
        sb2.append("', javascriptResourceUrl='");
        return a0.a.c(sb2, this.f8965b, "'}");
    }
}
