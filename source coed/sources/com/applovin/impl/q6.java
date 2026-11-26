package com.applovin.impl;

import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.huawei.hms.ads.jsb.constant.Constant;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class q6 extends r6 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final e3 f7940g;

    public q6(e3 e3Var, com.applovin.impl.sdk.l lVar) {
        super("TaskReportMaxReward", lVar);
        this.f7940g = e3Var;
    }

    @Override // com.applovin.impl.t6
    public void a(int i10) {
        super.a(i10);
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Failed to report reward for mediated ad: " + this.f7940g + " - error code: " + i10);
        }
        this.f7029a.R().a(f2.f6616v0, this.f7940g, CollectionUtils.map(Constant.CALLBACK_KEY_CODE, String.valueOf(i10)));
    }

    @Override // com.applovin.impl.t6
    public void a(JSONObject jSONObject) {
        JsonUtils.putString(jSONObject, "ad_unit_id", this.f7940g.getAdUnitId());
        JsonUtils.putString(jSONObject, "placement", this.f7940g.getPlacement());
        JsonUtils.putString(jSONObject, "custom_data", this.f7940g.e());
        String strV0 = this.f7940g.v0();
        if (!StringUtils.isValidString(strV0)) {
            strV0 = "NO_MCODE";
        }
        JsonUtils.putString(jSONObject, "mcode", strV0);
        String strC = this.f7940g.C();
        if (!StringUtils.isValidString(strC)) {
            strC = "NO_BCODE";
        }
        JsonUtils.putString(jSONObject, "bcode", strC);
    }

    @Override // com.applovin.impl.r6
    public void b(JSONObject jSONObject) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Reported reward successfully for mediated ad: " + this.f7940g);
        }
    }

    @Override // com.applovin.impl.t6
    public String f() {
        return "2.0/mcr";
    }

    @Override // com.applovin.impl.r6
    public q4 h() {
        return this.f7940g.r0();
    }

    @Override // com.applovin.impl.r6
    public void i() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.b(this.f7030b, "No reward result was found for mediated ad: " + this.f7940g);
        }
    }
}
