package com.applovin.impl;

import com.applovin.impl.sdk.AppLovinError;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.mediation.adapter.MaxAdapterError;
import com.applovin.sdk.AppLovinWebViewActivity;
import com.huawei.hms.ads.jsb.constant.Constant;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public abstract class t5 extends k5 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected final u f8659g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final String f8660h;

    public class a extends o6 {
        public a(com.applovin.impl.sdk.network.a aVar, com.applovin.impl.sdk.l lVar) {
            super(aVar, lVar);
        }

        @Override // com.applovin.impl.o6, com.applovin.impl.r0.e
        public void a(String str, int i10, String str2, JSONObject jSONObject) {
            t5.this.a(i10, str2);
            this.f7029a.E().a("fetchAd", str, i10, str2);
        }

        @Override // com.applovin.impl.o6, com.applovin.impl.r0.e
        public void a(String str, JSONObject jSONObject, int i10) {
            if (i10 != 200) {
                t5.this.a(i10, MaxAdapterError.NO_FILL.getErrorMessage());
                return;
            }
            JsonUtils.putLong(jSONObject, "ad_fetch_latency_millis", this.f7738m.a());
            JsonUtils.putLong(jSONObject, "ad_fetch_response_size", this.f7738m.b());
            HashMap map = new HashMap(5);
            CollectionUtils.putStringIfValid("url", StringUtils.getHost(str), map);
            CollectionUtils.putStringIfValid(Constant.CALLBACK_KEY_CODE, String.valueOf(i10), map);
            CollectionUtils.putStringIfValid("ad_zone_id", t5.this.f8659g.e(), map);
            CollectionUtils.putStringIfValid("latency_ms", String.valueOf(this.f7738m.a()), map);
            CollectionUtils.putStringIfValid("response_size", String.valueOf(this.f7738m.b()), map);
            this.f7029a.g().d(f2.f6623z, map);
            t5.this.b(jSONObject);
        }
    }

    public t5(u uVar, String str, com.applovin.impl.sdk.l lVar) {
        super(str, lVar);
        this.f8659g = uVar;
        this.f8660h = lVar.b();
    }

    private Map g() {
        HashMap map = new HashMap(3);
        map.put("AppLovin-Zone-Id", this.f8659g.e());
        if (this.f8659g.f() != null) {
            map.put("AppLovin-Ad-Size", this.f8659g.f().getLabel());
        }
        if (this.f8659g.g() != null) {
            map.put("AppLovin-Ad-Type", this.f8659g.g().getLabel());
        }
        return map;
    }

    public abstract k5 a(JSONObject jSONObject);

    public void a(int i10, String str) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.b(this.f7030b, "Unable to fetch " + this.f8659g + " ad: server returned " + i10);
        }
        this.f7029a.g().a(f2.A, this.f8659g, new AppLovinError(i10, str));
    }

    public void b(JSONObject jSONObject) {
        s0.c(jSONObject, this.f7029a);
        s0.b(jSONObject, this.f7029a);
        s0.a(jSONObject, this.f7029a);
        u.a(jSONObject);
        this.f7029a.s0().a(a(jSONObject));
    }

    public abstract String e();

    public abstract String f();

    public Map h() {
        HashMap map = new HashMap(4);
        map.put("zone_id", this.f8659g.e());
        if (this.f8659g.f() != null) {
            map.put("size", this.f8659g.f().getLabel());
        }
        if (this.f8659g.g() != null) {
            map.put("require", this.f8659g.g().getLabel());
        }
        return map;
    }

    @Override // java.lang.Runnable
    public void run() {
        w4.a aVarA;
        Map map;
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Fetching next ad of zone: " + this.f8659g);
        }
        if (((Boolean) this.f7029a.a(z4.Z3)).booleanValue() && q7.k() && com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "User is connected to a VPN");
        }
        q7.a(this.f7029a, this.f7030b);
        this.f7029a.g().a(f2.f6621y, this.f8659g, (AppLovinError) null);
        try {
            JSONObject andResetCustomPostBody = this.f7029a.l().getAndResetCustomPostBody();
            String str = "POST";
            if (((Boolean) this.f7029a.a(z4.f9095m3)).booleanValue()) {
                aVarA = w4.a.a(((Integer) this.f7029a.a(z4.f9191x5)).intValue());
                JSONObject jSONObject = new JSONObject(this.f7029a.B().a(h(), false, true));
                HashMap map2 = new HashMap();
                if (!((Boolean) this.f7029a.a(z4.I5)).booleanValue() && !((Boolean) this.f7029a.a(z4.E5)).booleanValue()) {
                    map2.put("rid", UUID.randomUUID().toString());
                }
                if (!((Boolean) this.f7029a.a(z4.f9123p5)).booleanValue()) {
                    map2.put(AppLovinWebViewActivity.INTENT_EXTRA_KEY_SDK_KEY, this.f7029a.k0());
                }
                JsonUtils.putAll(jSONObject, andResetCustomPostBody);
                andResetCustomPostBody = jSONObject;
                map = map2;
            } else {
                w4.a aVarA2 = w4.a.a(((Integer) this.f7029a.a(z4.f9199y5)).intValue());
                Map mapA = q7.a(this.f7029a.B().a(h(), false, false));
                if (!((Boolean) this.f7029a.a(z4.Q6)).booleanValue()) {
                    mapA.remove("video_decoders");
                }
                if (andResetCustomPostBody == null) {
                    str = "GET";
                    andResetCustomPostBody = null;
                }
                aVarA = aVarA2;
                map = mapA;
            }
            if (q7.h(a()) || q7.j(a())) {
                map.putAll(this.f7029a.l().getAndResetCustomQueryParams());
            }
            if (StringUtils.isValidString(this.f8660h)) {
                map.put("sts", this.f8660h);
            }
            com.applovin.impl.sdk.network.a.C0078a c0078aF = com.applovin.impl.sdk.network.a.a(this.f7029a).b(f()).a(e()).b(map).c(str).a(g()).a((Object) new JSONObject()).a(((Integer) this.f7029a.a(z4.f8997b3)).intValue()).c(((Boolean) this.f7029a.a(z4.f9006c3)).booleanValue()).d(((Boolean) this.f7029a.a(z4.f9015d3)).booleanValue()).c(((Integer) this.f7029a.a(z4.f8989a3)).intValue()).a(aVarA).f(true);
            if (andResetCustomPostBody != null) {
                c0078aF.a(andResetCustomPostBody);
                c0078aF.b(((Boolean) this.f7029a.a(z4.T5)).booleanValue());
            }
            a aVar = new a(c0078aF.a(), this.f7029a);
            aVar.c(z4.f9083l0);
            aVar.b(z4.f9092m0);
            this.f7029a.s0().a(aVar);
        } catch (Throwable th2) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Unable to fetch ad for zone id: " + this.f8659g, th2);
            }
            a(0, th2.getMessage());
        }
    }
}
