package com.applovin.impl;

import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.huawei.hms.ads.jsb.constant.Constant;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class p6 extends r6 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final com.applovin.impl.sdk.ad.b f7812g;

    public p6(com.applovin.impl.sdk.ad.b bVar, com.applovin.impl.sdk.l lVar) {
        super("TaskReportAppLovinReward", lVar);
        this.f7812g = bVar;
    }

    @Override // com.applovin.impl.t6
    public void a(int i10) {
        super.a(i10);
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.b(this.f7030b, "Failed to report reward for ad: " + this.f7812g + " - error code: " + i10);
        }
        this.f7029a.g().a(f2.I, this.f7812g, CollectionUtils.map(Constant.CALLBACK_KEY_CODE, String.valueOf(i10)));
    }

    @Override // com.applovin.impl.t6
    public void a(JSONObject jSONObject) {
        JsonUtils.putString(jSONObject, "zone_id", this.f7812g.getAdZone().e());
        JsonUtils.putInt(jSONObject, "fire_percent", this.f7812g.R());
        String clCode = this.f7812g.getClCode();
        if (!StringUtils.isValidString(clCode)) {
            clCode = "NO_CLCODE";
        }
        JsonUtils.putString(jSONObject, "clcode", clCode);
    }

    @Override // com.applovin.impl.r6
    public void b(JSONObject jSONObject) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Reported reward successfully for ad: " + this.f7812g);
        }
    }

    @Override // com.applovin.impl.t6
    public String f() {
        return "2.0/cr";
    }

    @Override // com.applovin.impl.r6
    public q4 h() {
        return this.f7812g.j();
    }

    @Override // com.applovin.impl.r6
    public void i() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.b(this.f7030b, "No reward result was found for ad: " + this.f7812g);
        }
    }
}
