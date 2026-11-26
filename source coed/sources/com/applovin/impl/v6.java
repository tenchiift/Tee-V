package com.applovin.impl;

import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.huawei.hms.ads.jsb.constant.Constant;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class v6 extends k5 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final r2 f8768g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Exception f8769h;

    public class a extends o6 {
        public a(com.applovin.impl.sdk.network.a aVar, com.applovin.impl.sdk.l lVar) {
            super(aVar, lVar);
        }

        @Override // com.applovin.impl.o6, com.applovin.impl.r0.e
        public void a(String str, int i10, String str2, JSONObject jSONObject) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.b(this.f7030b, "Failed to validate license: ");
            }
            if (!this.f7029a.c(z4.A).contains(String.valueOf(i10))) {
                c5.b(b5.f6255i, Boolean.FALSE, com.applovin.impl.sdk.l.p());
            }
            Map map = CollectionUtils.map("error_code", String.valueOf(i10));
            CollectionUtils.putStringIfValid("error_message", str2, map);
            CollectionUtils.putStringIfValid("url", str, map);
            this.f7029a.x0().d(f2.f6597m, map);
        }

        @Override // com.applovin.impl.o6, com.applovin.impl.r0.e
        public void a(String str, JSONObject jSONObject, int i10) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "License Validation successful");
            }
            c5.b(b5.f6255i, Boolean.FALSE, com.applovin.impl.sdk.l.p());
            Map map = CollectionUtils.map(Constant.CALLBACK_KEY_CODE, String.valueOf(i10));
            CollectionUtils.putStringIfValid("url", str, map);
            this.f7029a.x0().d(f2.f6594l, map);
        }
    }

    public v6(com.applovin.impl.sdk.l lVar, r2 r2Var, Exception exc) {
        super("TaskValidateLicense", lVar);
        this.f8768g = r2Var;
        this.f8769h = exc;
    }

    private String e() {
        return s0.a((String) this.f7029a.a(z4.f9170v0), (String) this.f7029a.a(z4.f9178w0), this.f7029a);
    }

    private JSONObject f() {
        JSONObject jSONObject = new JSONObject();
        v.a aVarF = this.f7029a.B().f();
        JsonUtils.putBoolean(jSONObject, "dnt", aVarF.c());
        JsonUtils.putString(jSONObject, "dnt_code", aVarF.b().b());
        if (((Boolean) this.f7029a.a(z4.E3)).booleanValue() && StringUtils.isValidString(aVarF.a())) {
            JsonUtils.putString(jSONObject, "idfa", aVarF.a());
        }
        com.applovin.impl.sdk.m.b bVarH = this.f7029a.B().H();
        if (((Boolean) this.f7029a.a(z4.F3)).booleanValue() && bVarH != null) {
            JsonUtils.putString(jSONObject, "idfv", bVarH.f8405a);
            JsonUtils.putInt(jSONObject, "idfv_scope", bVarH.f8406b);
        }
        String strE = this.f7029a.y0().e();
        if (((Boolean) this.f7029a.a(z4.G3)).booleanValue() && StringUtils.isValidString(strE)) {
            JsonUtils.putString(jSONObject, "cuid", strE);
        }
        if (((Boolean) this.f7029a.a(z4.J3)).booleanValue()) {
            JsonUtils.putString(jSONObject, "compass_random_token", this.f7029a.v());
        }
        if (((Boolean) this.f7029a.a(z4.L3)).booleanValue()) {
            JsonUtils.putString(jSONObject, "applovin_random_token", this.f7029a.j0());
        }
        JsonUtils.putAll(jSONObject, (Map<String, ?>) this.f7029a.B().e());
        JSONObject jSONObject2 = new JSONObject();
        r2 r2Var = this.f8768g;
        if (r2Var != null) {
            JsonUtils.putString(jSONObject2, "lsig", r2Var.d());
            JsonUtils.putString(jSONObject2, "lsigd", this.f8768g.e());
            JsonUtils.putInt(jSONObject2, "r_code", this.f8768g.c());
            JsonUtils.putInt(jSONObject2, "n", this.f8768g.b());
        }
        Exception exc = this.f8769h;
        if (exc != null) {
            JsonUtils.putStringIfValid(jSONObject2, "lvfr", exc.toString());
        }
        JsonUtils.putObject(jSONObject, "lvd", jSONObject2);
        return jSONObject;
    }

    private String g() {
        return s0.a((String) this.f7029a.a(z4.f9161u0), (String) this.f7029a.a(z4.f9178w0), this.f7029a);
    }

    @Override // java.lang.Runnable
    public void run() {
        a aVar = new a(com.applovin.impl.sdk.network.a.a(this.f7029a).b(g()).a(e()).a(f()).c("POST").b(((Boolean) this.f7029a.a(z4.W5)).booleanValue()).a((Object) new JSONObject()).a(((Integer) this.f7029a.a(z4.f9197y3)).intValue()).a(w4.a.a(((Integer) this.f7029a.a(z4.D5)).intValue())).a(), this.f7029a);
        aVar.c(z4.f9161u0);
        aVar.b(z4.f9170v0);
        this.f7029a.s0().a(aVar);
    }
}
