package com.applovin.impl.sdk.network;

import com.applovin.impl.sdk.l;
import com.applovin.impl.w4;
import com.applovin.impl.z4;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private String f8452a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f8453b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Map f8454c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Map f8455d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final JSONObject f8456e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f8457f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Object f8458g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final int f8459h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f8460i;
    private final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final int f8461k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private final boolean f8462l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private final boolean f8463m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private final boolean f8464n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private final boolean f8465o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private final w4.a f8466p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private final boolean f8467q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private final boolean f8468r;

    /* JADX INFO: renamed from: com.applovin.impl.sdk.network.a$a, reason: collision with other inner class name */
    public static class C0078a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        String f8469a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        String f8470b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        String f8471c;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        Map f8473e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        JSONObject f8474f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        Object f8475g;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        int f8477i;
        int j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        boolean f8478k;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        boolean f8480m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        boolean f8481n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        boolean f8482o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        boolean f8483p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        w4.a f8484q;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        int f8476h = 1;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        boolean f8479l = true;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        Map f8472d = new HashMap();

        public C0078a(l lVar) {
            this.f8477i = ((Integer) lVar.a(z4.Y2)).intValue();
            this.j = ((Integer) lVar.a(z4.X2)).intValue();
            this.f8480m = ((Boolean) lVar.a(z4.f9164u3)).booleanValue();
            this.f8481n = ((Boolean) lVar.a(z4.f9123p5)).booleanValue();
            this.f8484q = w4.a.a(((Integer) lVar.a(z4.f9131q5)).intValue());
            this.f8483p = ((Boolean) lVar.a(z4.Q5)).booleanValue();
        }

        public C0078a a(int i10) {
            this.f8476h = i10;
            return this;
        }

        public C0078a a(w4.a aVar) {
            this.f8484q = aVar;
            return this;
        }

        public C0078a a(Object obj) {
            this.f8475g = obj;
            return this;
        }

        public C0078a a(String str) {
            this.f8471c = str;
            return this;
        }

        public C0078a a(Map map) {
            this.f8473e = map;
            return this;
        }

        public C0078a a(JSONObject jSONObject) {
            this.f8474f = jSONObject;
            return this;
        }

        public C0078a a(boolean z10) {
            this.f8481n = z10;
            return this;
        }

        public a a() {
            return new a(this);
        }

        public C0078a b(int i10) {
            this.j = i10;
            return this;
        }

        public C0078a b(String str) {
            this.f8470b = str;
            return this;
        }

        public C0078a b(Map map) {
            this.f8472d = map;
            return this;
        }

        public C0078a b(boolean z10) {
            this.f8483p = z10;
            return this;
        }

        public C0078a c(int i10) {
            this.f8477i = i10;
            return this;
        }

        public C0078a c(String str) {
            this.f8469a = str;
            return this;
        }

        public C0078a c(boolean z10) {
            this.f8478k = z10;
            return this;
        }

        public C0078a d(boolean z10) {
            this.f8479l = z10;
            return this;
        }

        public C0078a e(boolean z10) {
            this.f8480m = z10;
            return this;
        }

        public C0078a f(boolean z10) {
            this.f8482o = z10;
            return this;
        }
    }

    public a(C0078a c0078a) {
        this.f8452a = c0078a.f8470b;
        this.f8453b = c0078a.f8469a;
        this.f8454c = c0078a.f8472d;
        this.f8455d = c0078a.f8473e;
        this.f8456e = c0078a.f8474f;
        this.f8457f = c0078a.f8471c;
        this.f8458g = c0078a.f8475g;
        int i10 = c0078a.f8476h;
        this.f8459h = i10;
        this.f8460i = i10;
        this.j = c0078a.f8477i;
        this.f8461k = c0078a.j;
        this.f8462l = c0078a.f8478k;
        this.f8463m = c0078a.f8479l;
        this.f8464n = c0078a.f8480m;
        this.f8465o = c0078a.f8481n;
        this.f8466p = c0078a.f8484q;
        this.f8467q = c0078a.f8482o;
        this.f8468r = c0078a.f8483p;
    }

    public static C0078a a(l lVar) {
        return new C0078a(lVar);
    }

    public String a() {
        return this.f8457f;
    }

    public void a(int i10) {
        this.f8460i = i10;
    }

    public void a(String str) {
        this.f8457f = str;
    }

    public JSONObject b() {
        return this.f8456e;
    }

    public void b(String str) {
        this.f8452a = str;
    }

    public int c() {
        return this.f8459h - this.f8460i;
    }

    public void c(String str) {
        this.f8453b = str;
    }

    public Object d() {
        return this.f8458g;
    }

    public w4.a e() {
        return this.f8466p;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        String str = this.f8452a;
        if (str == null ? aVar.f8452a != null : !str.equals(aVar.f8452a)) {
            return false;
        }
        Map map = this.f8454c;
        if (map == null ? aVar.f8454c != null : !map.equals(aVar.f8454c)) {
            return false;
        }
        Map map2 = this.f8455d;
        if (map2 == null ? aVar.f8455d != null : !map2.equals(aVar.f8455d)) {
            return false;
        }
        String str2 = this.f8457f;
        if (str2 == null ? aVar.f8457f != null : !str2.equals(aVar.f8457f)) {
            return false;
        }
        String str3 = this.f8453b;
        if (str3 == null ? aVar.f8453b != null : !str3.equals(aVar.f8453b)) {
            return false;
        }
        JSONObject jSONObject = this.f8456e;
        if (jSONObject == null ? aVar.f8456e != null : !jSONObject.equals(aVar.f8456e)) {
            return false;
        }
        Object obj2 = this.f8458g;
        if (obj2 == null ? aVar.f8458g == null : obj2.equals(aVar.f8458g)) {
            return this.f8459h == aVar.f8459h && this.f8460i == aVar.f8460i && this.j == aVar.j && this.f8461k == aVar.f8461k && this.f8462l == aVar.f8462l && this.f8463m == aVar.f8463m && this.f8464n == aVar.f8464n && this.f8465o == aVar.f8465o && this.f8466p == aVar.f8466p && this.f8467q == aVar.f8467q && this.f8468r == aVar.f8468r;
        }
        return false;
    }

    public String f() {
        return this.f8452a;
    }

    public Map g() {
        return this.f8455d;
    }

    public String h() {
        return this.f8453b;
    }

    public int hashCode() {
        int iHashCode = super.hashCode() * 31;
        String str = this.f8452a;
        int iHashCode2 = (iHashCode + (str != null ? str.hashCode() : 0)) * 31;
        String str2 = this.f8457f;
        int iHashCode3 = (iHashCode2 + (str2 != null ? str2.hashCode() : 0)) * 31;
        String str3 = this.f8453b;
        int iHashCode4 = (iHashCode3 + (str3 != null ? str3.hashCode() : 0)) * 31;
        Object obj = this.f8458g;
        int iB = ((((this.f8466p.b() + ((((((((((((((((((iHashCode4 + (obj != null ? obj.hashCode() : 0)) * 31) + this.f8459h) * 31) + this.f8460i) * 31) + this.j) * 31) + this.f8461k) * 31) + (this.f8462l ? 1 : 0)) * 31) + (this.f8463m ? 1 : 0)) * 31) + (this.f8464n ? 1 : 0)) * 31) + (this.f8465o ? 1 : 0)) * 31)) * 31) + (this.f8467q ? 1 : 0)) * 31) + (this.f8468r ? 1 : 0);
        Map map = this.f8454c;
        if (map != null) {
            iB = (iB * 31) + map.hashCode();
        }
        Map map2 = this.f8455d;
        if (map2 != null) {
            iB = (iB * 31) + map2.hashCode();
        }
        JSONObject jSONObject = this.f8456e;
        if (jSONObject == null) {
            return iB;
        }
        char[] charArray = jSONObject.toString().toCharArray();
        Arrays.sort(charArray);
        return new String(charArray).hashCode() + (iB * 31);
    }

    public Map i() {
        return this.f8454c;
    }

    public int j() {
        return this.f8460i;
    }

    public int k() {
        return this.f8461k;
    }

    public int l() {
        return this.j;
    }

    public boolean m() {
        return this.f8465o;
    }

    public boolean n() {
        return this.f8462l;
    }

    public boolean o() {
        return this.f8468r;
    }

    public boolean p() {
        return this.f8463m;
    }

    public boolean q() {
        return this.f8464n;
    }

    public boolean r() {
        return this.f8467q;
    }

    public String toString() {
        return "HttpRequest {endpoint=" + this.f8452a + ", backupEndpoint=" + this.f8457f + ", httpMethod=" + this.f8453b + ", httpHeaders=" + this.f8455d + ", body=" + this.f8456e + ", emptyResponse=" + this.f8458g + ", initialRetryAttempts=" + this.f8459h + ", retryAttemptsLeft=" + this.f8460i + ", timeoutMillis=" + this.j + ", retryDelayMillis=" + this.f8461k + ", exponentialRetries=" + this.f8462l + ", retryOnAllErrors=" + this.f8463m + ", retryOnNoConnection=" + this.f8464n + ", encodingEnabled=" + this.f8465o + ", encodingType=" + this.f8466p + ", trackConnectionSpeed=" + this.f8467q + ", gzipBodyEncoding=" + this.f8468r + '}';
    }
}
