package com.applovin.impl;

import android.app.ActivityManager;
import android.net.Uri;
import android.os.SystemClock;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.sdk.AppLovinSdk;
import com.applovin.sdk.AppLovinWebViewActivity;
import com.huawei.hms.ads.jsb.constant.Constant;
import com.huawei.openalliance.ad.constant.av;
import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class v5 extends k5 {
    private static final AtomicBoolean j = new AtomicBoolean();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final int f8762g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Object f8763h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private b f8764i;

    public class a extends o6 {

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        final /* synthetic */ long f8765n;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(com.applovin.impl.sdk.network.a aVar, com.applovin.impl.sdk.l lVar, boolean z10, long j) {
            super(aVar, lVar, z10);
            this.f8765n = j;
        }

        @Override // com.applovin.impl.o6, com.applovin.impl.r0.e
        public void a(String str, int i10, String str2, JSONObject jSONObject) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.b(this.f7030b, "Unable to fetch basic SDK settings: server returned " + i10);
            }
            long jElapsedRealtime = SystemClock.elapsedRealtime() - this.f8765n;
            v5.this.a(jSONObject != null ? jSONObject : new JSONObject());
            this.f7029a.x0().d(f2.f6586i, v5.this.a(str, jElapsedRealtime, i10, jSONObject, str2));
        }

        @Override // com.applovin.impl.o6, com.applovin.impl.r0.e
        public void a(String str, JSONObject jSONObject, int i10) {
            long jElapsedRealtime = SystemClock.elapsedRealtime() - this.f8765n;
            v5.this.a(jSONObject);
            this.f7029a.x0().d(f2.f6583h, v5.this.a(str, jElapsedRealtime, i10, jSONObject, null));
        }
    }

    public interface b {
        void a(JSONObject jSONObject);
    }

    public class c extends k5 {
        public c(com.applovin.impl.sdk.l lVar) {
            super("TaskTimeoutFetchBasicSettings", lVar, true);
        }

        @Override // java.lang.Runnable
        public void run() {
            if (v5.this.f8764i != null) {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7031c.b(this.f7030b, "Timing out fetch basic settings...");
                }
                v5.this.a(new JSONObject());
            }
        }
    }

    public v5(int i10, com.applovin.impl.sdk.l lVar, b bVar) {
        super("TaskFetchBasicSettings", lVar, true);
        this.f8763h = new Object();
        this.f8762g = i10;
        this.f8764i = bVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public HashMap a(String str, long j10, int i10, JSONObject jSONObject, String str2) {
        Uri uriBuild = Uri.parse(str).buildUpon().clearQuery().build();
        JSONObject jSONObject2 = new JSONObject();
        JsonUtils.putString(jSONObject2, "domain", uriBuild.getHost());
        if (jSONObject != null) {
            JSONArray jSONArray = JsonUtils.getJSONArray(jSONObject, "signal_providers", null);
            JSONArray jSONArray2 = JsonUtils.getJSONArray(jSONObject, "auto_init_adapters", null);
            if (jSONArray != null) {
                JsonUtils.putInt(jSONObject2, "signal_provider_count", jSONArray.length());
            }
            if (jSONArray2 != null) {
                JsonUtils.putInt(jSONObject2, "auto_init_adapter_count", jSONArray2.length());
            }
        }
        HashMap map = new HashMap();
        map.put("attempt_number", Integer.toString(this.f8762g));
        map.put("error_message", str2);
        map.put("url", uriBuild.toString());
        map.put("details", jSONObject2.toString());
        map.put("duration_ms", Long.toString(j10));
        map.put(Constant.CALLBACK_KEY_CODE, Integer.toString(i10));
        return map;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(JSONObject jSONObject) {
        b bVar;
        synchronized (this.f8763h) {
            bVar = this.f8764i;
            this.f8764i = null;
        }
        if (bVar != null) {
            bVar.a(jSONObject);
        }
    }

    private HashMap b(String str) {
        return a(str, 0L, 0, null, null);
    }

    private String f() {
        return s0.a((String) this.f7029a.a(z4.f9074k0), "5.0/i", b());
    }

    private String g() {
        return s0.a((String) this.f7029a.a(z4.f9065j0), "5.0/i", b());
    }

    public JSONObject e() {
        JSONObject jSONObject = new JSONObject();
        try {
            com.applovin.impl.sdk.l lVar = this.f7029a;
            z4 z4Var = z4.E5;
            if (((Boolean) lVar.a(z4Var)).booleanValue() || ((Boolean) this.f7029a.a(z4Var)).booleanValue()) {
                jSONObject.put("rid", UUID.randomUUID().toString());
            }
            jSONObject.put("sdk_version", AppLovinSdk.VERSION);
            JsonUtils.putStringIfValid(jSONObject, "ad_review_sdk_version", j.b());
            jSONObject.put("init_count", this.f8762g);
            jSONObject.put("server_installed_at", this.f7029a.a(z4.f9109o));
            if (this.f7029a.E0()) {
                jSONObject.put("first_install", true);
            }
            if (!this.f7029a.B0()) {
                jSONObject.put("first_install_v2", true);
            }
            JsonUtils.putStringIfValid(jSONObject, "process_name", q7.c(a()));
            JsonUtils.putBooleanIfValid(jSONObject, "is_main_process", q7.i(a()));
            JsonUtils.putStringIfValid(jSONObject, "plugin_version", (String) this.f7029a.a(z4.R3));
            JsonUtils.putStringIfValid(jSONObject, "mediation_provider", this.f7029a.X());
            JsonUtils.putStringIfValid(jSONObject, "mediation_provider_v2", this.f7029a.D());
            jSONObject.put("installed_mediation_adapters", y3.b(this.f7029a));
            Map mapG = this.f7029a.B().G();
            jSONObject.put("package_name", mapG.get("package_name"));
            jSONObject.put("app_version", mapG.get("app_version"));
            jSONObject.put("debug", mapG.get("debug"));
            jSONObject.put("tg", mapG.get("tg"));
            jSONObject.put("target_sdk", mapG.get("target_sdk"));
            jSONObject.put("session_id", mapG.get("session_id"));
            List list = (List) mapG.get("application_start_info");
            if (!CollectionUtils.isEmpty(list)) {
                JsonUtils.putJsonArray(jSONObject, "application_start_info", new JSONArray((Collection) list));
            }
            List list2 = (List) mapG.get("application_exit_info");
            if (!CollectionUtils.isEmpty(list2)) {
                JsonUtils.putJsonArray(jSONObject, "application_exit_info", new JSONArray((Collection) list2));
            }
            List<String> adUnitIds = this.f7029a.L() != null ? this.f7029a.L().getAdUnitIds() : null;
            if (adUnitIds != null && adUnitIds.size() > 0) {
                List<String> listRemoveTrimmedEmptyStrings = CollectionUtils.removeTrimmedEmptyStrings(adUnitIds);
                jSONObject.put("ad_unit_ids", CollectionUtils.implode(listRemoveTrimmedEmptyStrings, listRemoveTrimmedEmptyStrings.size()));
            }
            jSONObject.put("IABTCF_TCString", mapG.get("IABTCF_TCString"));
            jSONObject.put("IABTCF_gdprApplies", mapG.get("IABTCF_gdprApplies"));
            Object obj = mapG.get(com.huawei.openalliance.ad.constant.w.f13341ce);
            if (obj instanceof String) {
                JsonUtils.putStringIfValid(jSONObject, com.huawei.openalliance.ad.constant.w.f13341ce, (String) obj);
            }
            jSONObject.put("consent_flow_info", this.f7029a.y().b());
            Map mapN = this.f7029a.B().N();
            jSONObject.put("platform", mapN.get("platform"));
            jSONObject.put("os", mapN.get("os"));
            jSONObject.put("locale", mapN.get("locale"));
            jSONObject.put(av.f13214r, mapN.get(av.f13214r));
            jSONObject.put("brand_name", mapN.get("brand_name"));
            jSONObject.put("hardware", mapN.get("hardware"));
            jSONObject.put("model", mapN.get("model"));
            jSONObject.put("revision", mapN.get("revision"));
            jSONObject.put("is_tablet", mapN.get("is_tablet"));
            jSONObject.put("screen_size_in", mapN.get("screen_size_in"));
            jSONObject.put("supported_abis", mapN.get("supported_abis"));
            if (((Boolean) this.f7029a.a(z4.f9007c4)).booleanValue()) {
                jSONObject.put("mtl", this.f7029a.o0().getLastTrimMemoryLevel());
            }
            try {
                ActivityManager activityManager = (ActivityManager) com.applovin.impl.sdk.l.p().getSystemService("activity");
                ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
                if (activityManager != null) {
                    activityManager.getMemoryInfo(memoryInfo);
                    jSONObject.put("fm", memoryInfo.availMem);
                    jSONObject.put("tm", memoryInfo.totalMem);
                    jSONObject.put("lmt", memoryInfo.threshold);
                    jSONObject.put("lm", memoryInfo.lowMemory);
                }
            } catch (Throwable unused) {
            }
            v.a aVarF = this.f7029a.B().f();
            jSONObject.put("dnt", aVarF.c());
            jSONObject.put("dnt_code", aVarF.b().b());
            Boolean boolB = q0.c().b(a());
            if (((Boolean) this.f7029a.a(z4.M3)).booleanValue() && StringUtils.isValidString(aVarF.a()) && !Boolean.TRUE.equals(boolB)) {
                jSONObject.put("idfa", aVarF.a());
            }
            com.applovin.impl.sdk.m.b bVarH = this.f7029a.B().H();
            if (((Boolean) this.f7029a.a(z4.F3)).booleanValue() && bVarH != null && !Boolean.TRUE.equals(boolB)) {
                jSONObject.put("idfv", bVarH.f8405a);
                jSONObject.put("idfv_scope", bVarH.f8406b);
            }
            if (((Boolean) this.f7029a.a(z4.I3)).booleanValue()) {
                jSONObject.put("compass_random_token", this.f7029a.v());
            }
            if (((Boolean) this.f7029a.a(z4.K3)).booleanValue()) {
                jSONObject.put("applovin_random_token", this.f7029a.j0());
            }
            if (((Boolean) this.f7029a.a(z4.O3)).booleanValue()) {
                JsonUtils.putStringIfValid(jSONObject, "art", this.f7029a.s());
            }
            JsonUtils.putStringIfValid(jSONObject, "eventid", this.f7029a.F());
            if (this.f7029a.u0().c()) {
                jSONObject.put("test_mode", true);
            }
            List listB = this.f7029a.u0().b();
            if (listB != null && !listB.isEmpty()) {
                jSONObject.put("test_mode_networks", listB);
            }
            jSONObject.put("sdk_extra_parameters", new JSONObject(this.f7029a.p0().getExtraParameters()));
            Map mapM0 = this.f7029a.m0();
            if (!CollectionUtils.isEmpty(mapM0)) {
                jSONObject.put("segments", new JSONObject(mapM0));
            }
        } catch (JSONException e10) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Failed to create JSON body", e10);
            }
            this.f7029a.E().a(this.f7030b, "createJSONBody", e10);
        }
        return jSONObject;
    }

    public Map h() {
        HashMap map = new HashMap();
        if (!((Boolean) this.f7029a.a(z4.F5)).booleanValue() && !((Boolean) this.f7029a.a(z4.E5)).booleanValue()) {
            map.put("rid", UUID.randomUUID().toString());
        }
        if (!((Boolean) this.f7029a.a(z4.f9123p5)).booleanValue()) {
            map.put(AppLovinWebViewActivity.INTENT_EXTRA_KEY_SDK_KEY, this.f7029a.k0());
        }
        CollectionUtils.putStringIfValid("connectEventKey", this.f7029a.r(), map);
        Boolean boolB = q0.b().b(a());
        if (boolB != null) {
            map.put("huc", boolB.toString());
        }
        Boolean boolB2 = q0.c().b(a());
        if (boolB2 != null) {
            map.put("aru", boolB2.toString());
        }
        Boolean boolB3 = q0.a().b(a());
        if (boolB3 != null) {
            map.put("dns", boolB3.toString());
        }
        return map;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (!p0.g() && j.compareAndSet(false, true)) {
            try {
                k8.a.a(com.applovin.impl.sdk.l.p());
            } catch (Throwable th2) {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7031c.a(this.f7030b, "Cannot update security provider", th2);
                }
            }
        }
        this.f7029a.x0().d(f2.f6580g, b(g()));
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        Map mapH = h();
        com.applovin.impl.sdk.network.a.C0078a c0078aB = com.applovin.impl.sdk.network.a.a(this.f7029a).b(g()).a(f()).b(mapH).a(e()).b(((Boolean) this.f7029a.a(z4.R5)).booleanValue()).c("POST").a((Object) new JSONObject()).a(((Integer) this.f7029a.a(z4.f9051h3)).intValue()).b(((Integer) this.f7029a.a(z4.f9077k3)).intValue());
        com.applovin.impl.sdk.l lVar = this.f7029a;
        z4 z4Var = z4.f9042g3;
        com.applovin.impl.sdk.network.a aVarA = c0078aB.c(((Integer) lVar.a(z4Var)).intValue()).e(((Boolean) this.f7029a.a(z4.f9156t3)).booleanValue()).a(w4.a.a(((Integer) this.f7029a.a(z4.f9166u5)).intValue())).f(true).a();
        this.f7029a.s0().a(new c(this.f7029a), f6.b.TIMEOUT, ((long) ((Integer) this.f7029a.a(z4Var)).intValue()) + 250);
        a aVar = new a(aVarA, this.f7029a, d(), jElapsedRealtime);
        aVar.c(z4.f9065j0);
        aVar.b(z4.f9074k0);
        this.f7029a.s0().a(aVar);
    }
}
