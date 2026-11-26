package com.applovin.impl;

import android.content.Context;
import com.applovin.impl.mediation.MaxErrorImpl;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.mediation.MaxAdFormat;
import com.applovin.mediation.MaxError;
import com.applovin.mediation.adapter.MaxAdapterError;
import com.applovin.sdk.AppLovinWebViewActivity;
import com.huawei.hms.ads.jsb.constant.Constant;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Queue;
import java.util.UUID;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class x5 extends k5 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final c3 f8872g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final JSONArray f8873h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final Context f8874i;
    private final com.applovin.impl.mediation.ads.a.InterfaceC0070a j;

    public class a extends o6 {

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        final /* synthetic */ String f8875n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        final /* synthetic */ MaxAdFormat f8876o;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(com.applovin.impl.sdk.network.a aVar, com.applovin.impl.sdk.l lVar, String str, MaxAdFormat maxAdFormat) {
            super(aVar, lVar);
            this.f8875n = str;
            this.f8876o = maxAdFormat;
        }

        @Override // com.applovin.impl.o6, com.applovin.impl.r0.e
        public void a(String str, int i10, String str2, JSONObject jSONObject) {
            x5.this.a(str, i10, str2);
            this.f7029a.E().a("fetchMediatedAd", str, i10, str2);
        }

        @Override // com.applovin.impl.o6, com.applovin.impl.r0.e
        public void a(String str, JSONObject jSONObject, int i10) {
            if (i10 != 200) {
                x5.this.a(str, i10, (String) null);
                return;
            }
            JsonUtils.putLong(jSONObject, "ad_fetch_latency_millis", this.f7738m.a());
            JsonUtils.putLong(jSONObject, "ad_fetch_response_size", this.f7738m.b());
            HashMap map = new HashMap(6);
            CollectionUtils.putStringIfValid("url", StringUtils.getHost(str), map);
            CollectionUtils.putStringIfValid(Constant.CALLBACK_KEY_CODE, String.valueOf(i10), map);
            CollectionUtils.putStringIfValid("ad_unit_id", this.f8875n, map);
            CollectionUtils.putStringIfValid("ad_format", this.f8876o.getLabel(), map);
            CollectionUtils.putStringIfValid("latency_ms", String.valueOf(this.f7738m.a()), map);
            CollectionUtils.putStringIfValid("response_size", String.valueOf(this.f7738m.b()), map);
            this.f7029a.R().d(f2.f6589j0, map);
            x5.this.b(jSONObject);
        }
    }

    public x5(c3 c3Var, JSONArray jSONArray, Context context, com.applovin.impl.sdk.l lVar, com.applovin.impl.mediation.ads.a.InterfaceC0070a interfaceC0070a) {
        super("TaskFetchMediatedAd", lVar, c3Var.b());
        this.f8872g = c3Var;
        this.f8873h = jSONArray;
        this.f8874i = context;
        this.j = interfaceC0070a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, int i10, String str2) {
        MaxErrorImpl maxErrorImpl;
        String strB = this.f8872g.b();
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.b(this.f7030b, "Unable to fetch ad for ad unit " + strB + ": server returned " + i10);
        }
        if (i10 == -1009) {
            maxErrorImpl = new MaxErrorImpl(-1009, str2);
        } else if (i10 == -1001) {
            maxErrorImpl = new MaxErrorImpl(-1001, str2);
        } else {
            maxErrorImpl = StringUtils.isValidString(str2) ? new MaxErrorImpl(-1000, str2) : new MaxErrorImpl(-1);
        }
        HashMap map = new HashMap(5);
        CollectionUtils.putStringIfValid("url", StringUtils.getHost(str), map);
        CollectionUtils.putStringIfValid(Constant.CALLBACK_KEY_CODE, String.valueOf(i10), map);
        CollectionUtils.putStringIfValid("error_message", str2, map);
        CollectionUtils.putStringIfValid("ad_unit_id", strB, map);
        CollectionUtils.putStringIfValid("ad_format", this.f8872g.a().getLabel(), map);
        this.f7029a.R().d(f2.f6592k0, map);
        v2.a(this.j, strB, maxErrorImpl);
    }

    private void a(JSONObject jSONObject) {
        JSONObject jSONObject2;
        k5 h6Var;
        if (((Boolean) this.f7029a.a(t3.Q8)).booleanValue()) {
            jSONObject2 = jSONObject;
            h6Var = new i6(this.f8872g, jSONObject2, this.f8874i, this.f7029a, this.j);
        } else {
            jSONObject2 = jSONObject;
            h6Var = new h6(this.f8872g, jSONObject, this.f8874i, this.f7029a, this.j);
        }
        long j = JsonUtils.getLong(jSONObject2, "process_waterfall_delay_ms", -1L);
        if (j > 0) {
            this.f7029a.s0().a(h6Var, f6.b.MEDIATION, j, true);
        } else {
            this.f7029a.s0().a(h6Var);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(JSONObject jSONObject) {
        try {
            s0.c(jSONObject, this.f7029a);
            s0.b(jSONObject, this.f7029a);
            s0.a(jSONObject, this.f7029a);
            n3.f(jSONObject, this.f7029a);
            n3.d(jSONObject, this.f7029a);
            n3.e(jSONObject, this.f7029a);
            n3.g(jSONObject, this.f7029a);
            this.f7029a.n().a();
            MaxAdFormat maxAdFormatA = this.f8872g.a();
            MaxAdFormat fromString = MaxAdFormat.formatFromString(JsonUtils.getString(jSONObject, "ad_format", null));
            if (maxAdFormatA == fromString) {
                a(jSONObject);
                return;
            }
            String strB = this.f8872g.b();
            if (fromString == null) {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7031c.b(this.f7030b, "Mediated ad response is missing the ad format field for ad unit " + strB);
                }
                if (jSONObject.has("ads")) {
                    HashMap map = new HashMap(3);
                    CollectionUtils.putStringIfValid("details", "Missing ad format field", map);
                    CollectionUtils.putStringIfValid("ad_unit_id", strB, map);
                    CollectionUtils.putStringIfValid("mcode", JsonUtils.getString(jSONObject, "mcode", ""), map);
                    this.f7029a.E().a(f2.f6590j1, this.f7030b, map);
                }
                this.j.onAdLoadFailed(strB, MaxAdapterError.NO_FILL);
                return;
            }
            String label = fromString.getLabel();
            String label2 = maxAdFormatA.getLabel();
            String str = "Incorrect format (" + label + ") loaded for (" + label2 + ") ad. Please verify if the ad unit ID (" + strB + ") is assigned to the correct ad format.";
            if (q7.a(maxAdFormatA, fromString)) {
                com.applovin.impl.sdk.p.j(this.f7030b, str);
                a(jSONObject);
                return;
            }
            m1.a(str, new Object[0]);
            com.applovin.impl.sdk.p.h(this.f7030b, str);
            this.j.onAdLoadFailed(strB, new MaxAdapterError(MaxAdapterError.INVALID_CONFIGURATION, 0, str));
            HashMap<String, String> mapHashMap = CollectionUtils.hashMap("ad_unit_id", strB);
            CollectionUtils.putStringIfValid("name", label2, mapHashMap);
            CollectionUtils.putStringIfValid("details", label, mapHashMap);
            this.f7029a.E().a(f2.f6567b1, "incompatible_ad_format", mapHashMap);
        } catch (Throwable th2) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Unable to process mediated ad response for ad unit " + this.f8872g.b(), th2);
            }
            throw new RuntimeException("Unable to process ad: " + th2);
        }
    }

    private void c(JSONObject jSONObject) {
        JSONObject andResetCustomPostBodyData = this.f7029a.Z().getAndResetCustomPostBodyData();
        if (andResetCustomPostBodyData == null || !q7.h(com.applovin.impl.sdk.l.p())) {
            return;
        }
        JsonUtils.putAll(jSONObject, andResetCustomPostBodyData);
    }

    private void d(JSONObject jSONObject) {
        if (((Boolean) this.f7029a.a(z4.R4)).booleanValue()) {
            w3 w3VarA0 = this.f7029a.a0();
            JSONObject jSONObject2 = new JSONObject();
            JSONObject jSONObject3 = new JSONObject();
            u3 u3Var = u3.f8692f;
            JsonUtils.putAll(jSONObject3, (Map<String, ?>) w3VarA0.a(u3Var, v3.a.AD_UNIT_ID));
            JsonUtils.putJSONObject(jSONObject2, "arpau", jSONObject3);
            JSONObject jSONObject4 = new JSONObject();
            JsonUtils.putAll(jSONObject4, (Map<String, ?>) w3VarA0.a(u3Var, v3.a.AD_FORMAT));
            JsonUtils.putJSONObject(jSONObject2, "arpaf", jSONObject4);
            JSONObject jSONObject5 = new JSONObject();
            JsonUtils.putAll(jSONObject5, (Map<String, ?>) w3VarA0.a(u3.f8693g, v3.a.AD));
            JsonUtils.putJSONObject(jSONObject2, "ttdasipa_ms", jSONObject5);
            JsonUtils.putJSONObject(jSONObject, "mediation_stats", jSONObject2);
        }
    }

    private String e() {
        return n3.a(this.f7029a);
    }

    private void e(JSONObject jSONObject) throws JSONException {
        String strB = this.f8872g.b();
        JSONObject jSONObject2 = new JSONObject();
        jSONObject2.put("ad_unit_id", strB);
        jSONObject2.put("ad_format", this.f8872g.a().getLabel());
        Map map = CollectionUtils.map(this.f8872g.d());
        com.applovin.impl.sdk.q qVarC0 = this.f7029a.c0();
        CollectionUtils.putStringIfValid("previous_request_id", qVarC0.b(strB), map);
        CollectionUtils.putStringIfValid("previous_loaded_request_id", qVarC0.a(strB), map);
        com.applovin.impl.sdk.q.a aVarC = qVarC0.c(strB);
        if (aVarC != null) {
            if (Boolean.parseBoolean(this.f7029a.p0().getExtraParameters().get("esc"))) {
                map.put("previous_winning_network", "APPLOVIN_NETWORK");
                map.put("previous_winning_network_name", "AppLovin");
            } else {
                map.put("previous_winning_network", aVarC.a());
                map.put("previous_winning_network_name", aVarC.c());
            }
            if (this.f7029a.T() != null) {
                Queue<a3> queueC = this.f7029a.T().c(strB);
                ArrayList arrayList = new ArrayList();
                ArrayList arrayList2 = new ArrayList();
                for (a3 a3Var : queueC) {
                    arrayList.add(a3Var.c());
                    arrayList2.add(a3Var.getNetworkName());
                }
                StringBuilder sb2 = new StringBuilder();
                Iterator it = arrayList.iterator();
                if (it.hasNext()) {
                    while (true) {
                        sb2.append((CharSequence) it.next());
                        if (!it.hasNext()) {
                            break;
                        } else {
                            sb2.append((CharSequence) ",");
                        }
                    }
                }
                CollectionUtils.putStringIfValid("queued_ad_networks", sb2.toString(), map);
                StringBuilder sb3 = new StringBuilder();
                Iterator it2 = arrayList2.iterator();
                if (it2.hasNext()) {
                    while (true) {
                        sb3.append((CharSequence) it2.next());
                        if (!it2.hasNext()) {
                            break;
                        } else {
                            sb3.append((CharSequence) ",");
                        }
                    }
                }
                CollectionUtils.putStringIfValid("queued_ad_network_names", sb3.toString(), map);
            }
        }
        jSONObject2.put("extra_parameters", CollectionUtils.toJson(map));
        jSONObject.put("ad_info", jSONObject2);
    }

    private String f() {
        return n3.b(this.f7029a);
    }

    private void f(JSONObject jSONObject) {
        try {
            JSONObject jSONObject2 = new JSONObject();
            jSONObject2.put("disabled", new JSONArray(this.f7029a.V().a()));
            jSONObject2.put("installed", y3.b(this.f7029a));
            jSONObject2.put("initialized", this.f7029a.U().b());
            jSONObject2.put("initialized_classnames", new JSONArray((Collection) this.f7029a.U().a()));
            jSONObject2.put("loaded_classnames", new JSONArray(this.f7029a.V().c()));
            jSONObject2.put("failed_classnames", new JSONArray(this.f7029a.V().b()));
            jSONObject.put("adapters_info", jSONObject2);
        } catch (Exception e10) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Failed to populate adapter classNames", e10);
            }
            throw new RuntimeException("Failed to populate classNames: " + e10);
        }
    }

    private JSONObject g() throws JSONException {
        Map mapA = this.f7029a.B().a((Map) null, false, true);
        mapA.putAll(this.f8872g.c());
        JSONObject jSONObject = new JSONObject(mapA);
        e(jSONObject);
        h(jSONObject);
        f(jSONObject);
        c(jSONObject);
        g(jSONObject);
        d(jSONObject);
        return jSONObject;
    }

    private void g(JSONObject jSONObject) {
        JsonUtils.putObject(jSONObject, "sdk_extra_parameters", new JSONObject(this.f7029a.p0().getExtraParameters()));
    }

    private Map h() {
        HashMap map = new HashMap(4);
        map.put("AppLovin-Ad-Unit-Id", this.f8872g.b());
        map.put("AppLovin-Ad-Format", this.f8872g.a().getLabel());
        Map mapD = this.f8872g.d();
        CollectionUtils.putObjectToStringIfValid("AppLovin-Retry-Attempt", mapD.get("retry_attempt"), map);
        CollectionUtils.putObjectToStringIfValid("AppLovin-Retry-Delay-Sec", mapD.get("retry_delay_sec"), map);
        return map;
    }

    private void h(JSONObject jSONObject) throws JSONException {
        JSONArray jSONArray = this.f8873h;
        if (jSONArray != null) {
            jSONObject.put("signal_data", jSONArray);
        }
    }

    @Override // java.lang.Runnable
    public void run() {
        x5 x5Var;
        MaxAdFormat maxAdFormatA = this.f8872g.a();
        String strB = this.f8872g.b();
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Fetching next ad for " + maxAdFormatA.getLabel() + " ad unit " + strB);
        }
        m2.a();
        if (((Boolean) this.f7029a.a(z4.Z3)).booleanValue() && q7.k() && com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "User is connected to a VPN");
        }
        this.f7029a.R().a(f2.f6587i0, maxAdFormatA, strB, (MaxError) null);
        if (((Boolean) this.f7029a.a(z4.R4)).booleanValue()) {
            w3 w3VarA0 = this.f7029a.a0();
            u3 u3Var = u3.f8692f;
            w3VarA0.a(u3Var, v3.a(strB));
            w3VarA0.a(u3Var, v3.a(maxAdFormatA));
        }
        q7.a(this.f7029a, this.f7030b);
        try {
            JSONObject jSONObjectG = g();
            HashMap map = new HashMap();
            if (!((Boolean) this.f7029a.a(z4.G5)).booleanValue() && !((Boolean) this.f7029a.a(z4.E5)).booleanValue()) {
                map.put("rid", UUID.randomUUID().toString());
            }
            if (!((Boolean) this.f7029a.a(z4.f9123p5)).booleanValue()) {
                map.put(AppLovinWebViewActivity.INTENT_EXTRA_KEY_SDK_KEY, this.f7029a.k0());
            }
            if (this.f7029a.u0().c()) {
                map.put("test_mode", "1");
            }
            List listB = this.f7029a.u0().b();
            String str = this.f7029a.p0().getExtraParameters().get("fan");
            if (listB != null && !listB.isEmpty()) {
                StringBuilder sb2 = new StringBuilder();
                Iterator it = listB.iterator();
                if (it.hasNext()) {
                    Object next = it.next();
                    while (true) {
                        sb2.append((CharSequence) next);
                        if (!it.hasNext()) {
                            break;
                        }
                        sb2.append((CharSequence) ",");
                        next = it.next();
                    }
                }
                String string = sb2.toString();
                map.put("filter_ad_network", string);
                if (!this.f7029a.u0().c()) {
                    map.put("fhkZsVqYC7", "1");
                }
                if (this.f7029a.u0().d()) {
                    map.put("force_ad_network", string);
                }
            } else if (StringUtils.isValidString(str)) {
                map.put("filter_ad_network", str);
            }
            x5Var = this;
            try {
                a aVar = x5Var.new a(com.applovin.impl.sdk.network.a.a(this.f7029a).c("POST").a(h()).b(f()).a(e()).b(map).a(jSONObjectG).b(((Boolean) this.f7029a.a(t3.L8)).booleanValue()).a((Object) new JSONObject()).c(((Long) this.f7029a.a(t3.D7)).intValue()).a(((Integer) this.f7029a.a(z4.f8997b3)).intValue()).b(((Long) this.f7029a.a(t3.C7)).intValue()).a(w4.a.a(((Integer) this.f7029a.a(z4.f9174v5)).intValue())).f(true).a(), this.f7029a, strB, maxAdFormatA);
                aVar.c(t3.A7);
                aVar.b(t3.B7);
                x5Var.f7029a.s0().a(aVar);
            } catch (Throwable th2) {
                th = th2;
                if (com.applovin.impl.sdk.p.a()) {
                    x5Var.f7031c.a(x5Var.f7030b, "Unable to fetch ad for Ad Unit ID: " + strB, th);
                }
                a("", 0, th.getMessage());
            }
        } catch (Throwable th3) {
            th = th3;
            x5Var = this;
        }
    }
}
