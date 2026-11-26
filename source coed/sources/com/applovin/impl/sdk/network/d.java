package com.applovin.impl.sdk.network;

import com.applovin.impl.sdk.l;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.w4;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import j$.util.DesugarCollections;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private String f8499a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f8500b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f8501c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f8502d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Map f8503e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Map f8504f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Map f8505g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private w4.a f8506h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f8507i;
    private boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f8508k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f8509l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private String f8510m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private int f8511n;

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f8512a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f8513b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private String f8514c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private String f8515d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private Map f8516e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private Map f8517f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private Map f8518g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private w4.a f8519h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private boolean f8520i;
        private boolean j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        private boolean f8521k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        private boolean f8522l;

        public b a(w4.a aVar) {
            this.f8519h = aVar;
            return this;
        }

        public b a(String str) {
            this.f8515d = str;
            return this;
        }

        public b a(Map map) {
            this.f8517f = map;
            return this;
        }

        public b a(boolean z10) {
            this.f8520i = z10;
            return this;
        }

        public d a() {
            return new d(this);
        }

        public b b(String str) {
            this.f8512a = str;
            return this;
        }

        public b b(Map map) {
            this.f8516e = map;
            return this;
        }

        public b b(boolean z10) {
            this.f8522l = z10;
            return this;
        }

        public b c(String str) {
            this.f8513b = str;
            return this;
        }

        public b c(Map map) {
            this.f8518g = map;
            return this;
        }

        public b c(boolean z10) {
            this.j = z10;
            return this;
        }

        public b d(String str) {
            this.f8514c = str;
            return this;
        }

        public b d(boolean z10) {
            this.f8521k = z10;
            return this;
        }
    }

    private d(b bVar) {
        this.f8499a = UUID.randomUUID().toString();
        this.f8500b = bVar.f8513b;
        this.f8501c = bVar.f8514c;
        this.f8502d = bVar.f8515d;
        this.f8503e = bVar.f8516e;
        this.f8504f = bVar.f8517f;
        this.f8505g = bVar.f8518g;
        this.f8506h = bVar.f8519h;
        this.f8507i = bVar.f8520i;
        this.j = bVar.j;
        this.f8508k = bVar.f8521k;
        this.f8509l = bVar.f8522l;
        this.f8510m = bVar.f8512a;
        this.f8511n = 0;
    }

    public d(JSONObject jSONObject, l lVar) throws JSONException {
        String string = JsonUtils.getString(jSONObject, ContentRecord.UNIQUE_ID, UUID.randomUUID().toString());
        String string2 = JsonUtils.getString(jSONObject, "communicatorRequestId", "");
        String string3 = JsonUtils.getString(jSONObject, "httpMethod", "");
        String string4 = jSONObject.getString("targetUrl");
        String string5 = JsonUtils.getString(jSONObject, "backupUrl", "");
        int i10 = jSONObject.getInt("attemptNumber");
        Map mapSynchronizedMap = JsonUtils.valueExists(jSONObject, "parameters") ? DesugarCollections.synchronizedMap(JsonUtils.toStringMap(jSONObject.getJSONObject("parameters"))) : new HashMap();
        Map mapSynchronizedMap2 = JsonUtils.valueExists(jSONObject, "httpHeaders") ? DesugarCollections.synchronizedMap(JsonUtils.toStringMap(jSONObject.getJSONObject("httpHeaders"))) : new HashMap();
        Map mapSynchronizedMap3 = JsonUtils.valueExists(jSONObject, "requestBody") ? DesugarCollections.synchronizedMap(JsonUtils.toStringObjectMap(jSONObject.getJSONObject("requestBody"))) : new HashMap();
        this.f8499a = string;
        this.f8500b = string3;
        this.f8510m = string2;
        this.f8501c = string4;
        this.f8502d = string5;
        this.f8503e = mapSynchronizedMap;
        this.f8504f = mapSynchronizedMap2;
        this.f8505g = mapSynchronizedMap3;
        this.f8506h = w4.a.a(jSONObject.optInt("encodingType", w4.a.DEFAULT.b()));
        this.f8507i = jSONObject.optBoolean("isEncodingEnabled", false);
        this.j = jSONObject.optBoolean("gzipBodyEncoding", false);
        this.f8508k = jSONObject.optBoolean("isAllowedPreInitEvent", false);
        this.f8509l = jSONObject.optBoolean("shouldFireInWebView", false);
        this.f8511n = i10;
    }

    public static b b() {
        return new b();
    }

    public void a() {
        Map map = CollectionUtils.map(this.f8503e);
        map.put("postback_ts", String.valueOf(System.currentTimeMillis()));
        this.f8503e = map;
    }

    public int c() {
        return this.f8511n;
    }

    public String d() {
        return this.f8502d;
    }

    public String e() {
        return this.f8510m;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        return this.f8499a.equals(((d) obj).f8499a);
    }

    public w4.a f() {
        return this.f8506h;
    }

    public Map g() {
        return this.f8504f;
    }

    public String h() {
        return this.f8500b;
    }

    public int hashCode() {
        return this.f8499a.hashCode();
    }

    public Map i() {
        return this.f8503e;
    }

    public Map j() {
        return this.f8505g;
    }

    public String k() {
        return this.f8501c;
    }

    public void l() {
        this.f8511n++;
    }

    public boolean m() {
        return this.f8508k;
    }

    public boolean n() {
        return this.f8507i;
    }

    public boolean o() {
        return this.j;
    }

    public boolean p() {
        return this.f8509l;
    }

    public JSONObject q() throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(ContentRecord.UNIQUE_ID, this.f8499a);
        jSONObject.put("communicatorRequestId", this.f8510m);
        jSONObject.put("httpMethod", this.f8500b);
        jSONObject.put("targetUrl", this.f8501c);
        jSONObject.put("backupUrl", this.f8502d);
        jSONObject.put("encodingType", this.f8506h);
        jSONObject.put("isEncodingEnabled", this.f8507i);
        jSONObject.put("gzipBodyEncoding", this.j);
        jSONObject.put("isAllowedPreInitEvent", this.f8508k);
        jSONObject.put("attemptNumber", this.f8511n);
        if (this.f8503e != null) {
            jSONObject.put("parameters", new JSONObject(this.f8503e));
        }
        if (this.f8504f != null) {
            jSONObject.put("httpHeaders", new JSONObject(this.f8504f));
        }
        if (this.f8505g != null) {
            jSONObject.put("requestBody", new JSONObject(this.f8505g));
        }
        return jSONObject;
    }

    public String toString() {
        return "PostbackRequest{uniqueId='" + this.f8499a + "', communicatorRequestId='" + this.f8510m + "', httpMethod='" + this.f8500b + "', targetUrl='" + this.f8501c + "', backupUrl='" + this.f8502d + "', attemptNumber=" + this.f8511n + ", isEncodingEnabled=" + this.f8507i + ", isGzipBodyEncoding=" + this.j + ", isAllowedPreInitEvent=" + this.f8508k + ", shouldFireInWebView=" + this.f8509l + '}';
    }
}
