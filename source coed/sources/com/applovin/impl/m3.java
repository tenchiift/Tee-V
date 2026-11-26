package com.applovin.impl;

import android.os.Bundle;
import com.applovin.impl.sdk.utils.BundleUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.sdk.AppLovinEventParameters;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class m3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected final com.applovin.impl.sdk.l f7135a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final JSONObject f7136b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected final JSONObject f7138d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final Map f7140f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final j5 f7141g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected final j5 f7142h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f7143i;
    private String j;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Object f7137c = new Object();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected final Object f7139e = new Object();

    public m3(Map map, JSONObject jSONObject, JSONObject jSONObject2, com.applovin.impl.sdk.l lVar) {
        if (lVar == null) {
            throw new IllegalArgumentException("No sdk specified");
        }
        if (jSONObject2 == null) {
            throw new IllegalArgumentException("No full response specified");
        }
        if (jSONObject == null) {
            throw new IllegalArgumentException("No ad object specified");
        }
        this.f7135a = lVar;
        if (((Boolean) lVar.a(z4.G6)).booleanValue()) {
            this.f7141g = new j5(jSONObject2);
            this.f7142h = new j5(jSONObject);
            this.f7136b = null;
            this.f7138d = null;
        } else {
            this.f7136b = jSONObject2;
            this.f7138d = jSONObject;
            this.f7141g = null;
            this.f7142h = null;
        }
        this.f7140f = map;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Bundle a(j5 j5Var) {
        return JsonUtils.toBundle(j5Var.a("server_parameters", (JSONObject) null));
    }

    private int j() {
        return a("mute_state", b("mute_state", ((Integer) this.f7135a.a(t3.f8641m8)).intValue()));
    }

    public double a(String str, double d10) {
        double d11;
        j5 j5Var = this.f7141g;
        if (j5Var != null) {
            return j5Var.a(str, d10);
        }
        synchronized (this.f7137c) {
            d11 = JsonUtils.getDouble(this.f7136b, str, d10);
        }
        return d11;
    }

    public double a(String str, float f10) {
        double d10;
        j5 j5Var = this.f7142h;
        if (j5Var != null) {
            return j5Var.a(str, f10);
        }
        synchronized (this.f7139e) {
            d10 = JsonUtils.getDouble(this.f7138d, str, f10);
        }
        return d10;
    }

    public int a(String str, int i10) {
        int i11;
        j5 j5Var = this.f7142h;
        if (j5Var != null) {
            return j5Var.a(str, i10);
        }
        synchronized (this.f7139e) {
            i11 = JsonUtils.getInt(this.f7138d, str, i10);
        }
        return i11;
    }

    public long a(String str, long j) {
        long j10;
        j5 j5Var = this.f7142h;
        if (j5Var != null) {
            return j5Var.a(str, j);
        }
        synchronized (this.f7139e) {
            j10 = JsonUtils.getLong(this.f7138d, str, j);
        }
        return j10;
    }

    public Boolean a(String str, Boolean bool) {
        Boolean bool2;
        j5 j5Var = this.f7142h;
        if (j5Var != null) {
            return j5Var.a(str, bool);
        }
        synchronized (this.f7139e) {
            bool2 = JsonUtils.getBoolean(this.f7138d, str, bool);
        }
        return bool2;
    }

    public String a(String str) {
        String strA = a(str, "");
        return StringUtils.isValidString(strA) ? strA : b(str, "");
    }

    public String a(String str, String str2) {
        String string;
        j5 j5Var = this.f7142h;
        if (j5Var != null) {
            return j5Var.a(str, str2);
        }
        synchronized (this.f7139e) {
            string = JsonUtils.getString(this.f7138d, str, str2);
        }
        return string;
    }

    public JSONArray a(String str, JSONArray jSONArray) {
        JSONArray jSONArray2;
        j5 j5Var = this.f7142h;
        if (j5Var != null) {
            return j5Var.a(str, jSONArray);
        }
        synchronized (this.f7139e) {
            jSONArray2 = JsonUtils.getJSONArray(this.f7138d, str, jSONArray);
        }
        return jSONArray2;
    }

    public JSONObject a() {
        JSONObject jSONObject;
        j5 j5Var = this.f7142h;
        if (j5Var != null) {
            return j5Var.a();
        }
        synchronized (this.f7139e) {
            jSONObject = this.f7138d;
        }
        return jSONObject;
    }

    public JSONObject a(String str, JSONObject jSONObject) {
        JSONObject jSONObject2;
        j5 j5Var = this.f7142h;
        if (j5Var != null) {
            return j5Var.a(str, jSONObject);
        }
        synchronized (this.f7139e) {
            jSONObject2 = JsonUtils.getJSONObject(this.f7138d, str, jSONObject);
        }
        return jSONObject2;
    }

    public void a(String str, Object obj) {
        j5 j5Var = this.f7142h;
        if (j5Var != null) {
            j5Var.a(str, obj);
            return;
        }
        synchronized (this.f7139e) {
            JsonUtils.putObject(this.f7138d, str, obj);
        }
    }

    public float b(String str, float f10) {
        float f11;
        j5 j5Var = this.f7142h;
        if (j5Var != null) {
            return j5Var.a(str, f10);
        }
        synchronized (this.f7139e) {
            f11 = JsonUtils.getFloat(this.f7138d, str, f10);
        }
        return f11;
    }

    public int b(String str, int i10) {
        int i11;
        j5 j5Var = this.f7141g;
        if (j5Var != null) {
            return j5Var.a(str, i10);
        }
        synchronized (this.f7137c) {
            i11 = JsonUtils.getInt(this.f7136b, str, i10);
        }
        return i11;
    }

    public long b(String str, long j) {
        long j10;
        j5 j5Var = this.f7141g;
        if (j5Var != null) {
            return j5Var.a(str, j);
        }
        synchronized (this.f7137c) {
            j10 = JsonUtils.getLong(this.f7136b, str, j);
        }
        return j10;
    }

    public Boolean b(String str, Boolean bool) {
        Boolean bool2;
        j5 j5Var = this.f7141g;
        if (j5Var != null) {
            return j5Var.a(str, bool);
        }
        synchronized (this.f7137c) {
            bool2 = JsonUtils.getBoolean(this.f7136b, str, bool);
        }
        return bool2;
    }

    public String b() {
        return a("class", (String) null);
    }

    public String b(String str, String str2) {
        String string;
        j5 j5Var = this.f7141g;
        if (j5Var != null) {
            return j5Var.a(str, str2);
        }
        synchronized (this.f7137c) {
            string = JsonUtils.getString(this.f7136b, str, str2);
        }
        return string;
    }

    public List b(String str) {
        if (str == null) {
            throw new IllegalArgumentException("No key specified");
        }
        j5 j5Var = this.f7141g;
        List listB = j5Var != null ? j5Var.b(str, Collections.EMPTY_LIST) : JsonUtils.optList(b(str, new JSONArray()), Collections.EMPTY_LIST);
        j5 j5Var2 = this.f7142h;
        List listB2 = j5Var2 != null ? j5Var2.b(str, Collections.EMPTY_LIST) : JsonUtils.optList(a(str, new JSONArray()), Collections.EMPTY_LIST);
        ArrayList arrayList = new ArrayList(listB2.size() + listB.size());
        arrayList.addAll(listB);
        arrayList.addAll(listB2);
        return arrayList;
    }

    public JSONArray b(String str, JSONArray jSONArray) {
        JSONArray jSONArray2;
        j5 j5Var = this.f7141g;
        if (j5Var != null) {
            return j5Var.a(str, jSONArray);
        }
        synchronized (this.f7137c) {
            jSONArray2 = JsonUtils.getJSONArray(this.f7136b, str, jSONArray);
        }
        return jSONArray2;
    }

    public String c() {
        return a("name", (String) null);
    }

    public void c(String str, int i10) {
        j5 j5Var = this.f7142h;
        if (j5Var != null) {
            j5Var.b(str, i10);
            return;
        }
        synchronized (this.f7139e) {
            JsonUtils.putInt(this.f7138d, str, i10);
        }
    }

    public void c(String str, long j) {
        j5 j5Var = this.f7142h;
        if (j5Var != null) {
            j5Var.b(str, j);
            return;
        }
        synchronized (this.f7139e) {
            JsonUtils.putLong(this.f7138d, str, j);
        }
    }

    public void c(String str, String str2) {
        j5 j5Var = this.f7142h;
        if (j5Var != null) {
            j5Var.b(str, str2);
            return;
        }
        synchronized (this.f7139e) {
            JsonUtils.putString(this.f7138d, str, str2);
        }
    }

    public boolean c(String str) {
        boolean zHas;
        j5 j5Var = this.f7142h;
        if (j5Var != null) {
            return j5Var.a(str);
        }
        synchronized (this.f7139e) {
            zHas = this.f7138d.has(str);
        }
        return zHas;
    }

    public String d() {
        if (c("consent_string")) {
            return a("consent_string", (String) null);
        }
        return d("consent_string") ? b("consent_string", (String) null) : this.f7135a.t0().j();
    }

    public boolean d(String str) {
        boolean zHas;
        j5 j5Var = this.f7141g;
        if (j5Var != null) {
            return j5Var.a(str);
        }
        synchronized (this.f7137c) {
            zHas = this.f7136b.has(str);
        }
        return zHas;
    }

    public Object e(String str) {
        Object objOpt;
        j5 j5Var = this.f7142h;
        if (j5Var != null) {
            return j5Var.b(str);
        }
        synchronized (this.f7139e) {
            objOpt = this.f7138d.opt(str);
        }
        return objOpt;
    }

    public String e() {
        return this.j;
    }

    public Bundle f() {
        return BundleUtils.getBundle("custom_parameters", new Bundle(), l());
    }

    public void f(String str) {
        this.j = str;
    }

    public JSONObject g() {
        JSONObject jSONObject;
        j5 j5Var = this.f7141g;
        if (j5Var != null) {
            return j5Var.a();
        }
        synchronized (this.f7137c) {
            jSONObject = this.f7136b;
        }
        return jSONObject;
    }

    public void g(String str) {
        this.f7143i = str;
    }

    public String getAdUnitId() {
        return b("ad_unit_id", "");
    }

    public String getPlacement() {
        return this.f7143i;
    }

    public long h() {
        return a("init_completion_delay_ms", -1L);
    }

    public Map i() {
        return this.f7140f;
    }

    public String k() {
        return c().split("_")[0];
    }

    public Bundle l() {
        Bundle bundle;
        if (e("server_parameters") instanceof JSONObject) {
            j5 j5Var = this.f7142h;
            bundle = j5Var != null ? (Bundle) j5Var.a(new a0.f(2)) : JsonUtils.toBundle(a("server_parameters", (JSONObject) null));
        } else {
            bundle = new Bundle();
        }
        int iJ = j();
        if (iJ != -1) {
            if (iJ == 2) {
                bundle.putBoolean("is_muted", this.f7135a.p0().isMuted());
            } else {
                bundle.putBoolean("is_muted", iJ == 0);
            }
        }
        if (!bundle.containsKey(AppLovinEventParameters.REVENUE_AMOUNT)) {
            bundle.putLong(AppLovinEventParameters.REVENUE_AMOUNT, b(AppLovinEventParameters.REVENUE_AMOUNT, 0L));
        }
        if (!bundle.containsKey("currency")) {
            bundle.putString("currency", b("currency", ""));
        }
        return bundle;
    }

    public long m() {
        return a("adapter_timeout_ms", ((Long) this.f7135a.a(t3.I7)).longValue());
    }

    public Boolean n() {
        String str = this.f7135a.p0().getExtraParameters().get("huc");
        if (StringUtils.isValidString(str)) {
            return Boolean.valueOf(str);
        }
        return c("huc") ? a("huc", Boolean.FALSE) : b("huc", (Boolean) null);
    }

    public Boolean o() {
        String str = this.f7135a.p0().getExtraParameters().get("dns");
        if (StringUtils.isValidString(str)) {
            return Boolean.valueOf(str);
        }
        return c("dns") ? a("dns", Boolean.FALSE) : b("dns", (Boolean) null);
    }

    public boolean p() {
        return a("is_testing", Boolean.FALSE).booleanValue();
    }

    public boolean q() {
        return a("reinitialize_if_init_fails", Boolean.FALSE).booleanValue();
    }

    public boolean r() {
        return a("run_on_ui_thread", Boolean.TRUE).booleanValue();
    }

    public boolean s() {
        return a("eagerly_initialize", Boolean.TRUE).booleanValue();
    }

    public String toString() {
        return "MediationAdapterSpec{adapterClass='" + b() + "', adapterName='" + c() + "', isTesting=" + p() + '}';
    }
}
