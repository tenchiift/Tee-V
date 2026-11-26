package com.applovin.impl;

import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.sdk.AppLovinAdRewardListener;
import com.applovin.sdk.AppLovinErrorCodes;
import java.util.Collections;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class w6 extends y6 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final com.applovin.impl.sdk.ad.b f8826g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final AppLovinAdRewardListener f8827h;

    public w6(com.applovin.impl.sdk.ad.b bVar, AppLovinAdRewardListener appLovinAdRewardListener, com.applovin.impl.sdk.l lVar) {
        super("TaskValidateAppLovinReward", lVar);
        this.f8826g = bVar;
        this.f8827h = appLovinAdRewardListener;
    }

    @Override // com.applovin.impl.t6
    public void a(int i10) {
        String str;
        super.a(i10);
        if (i10 < 400 || i10 >= 500) {
            this.f8827h.validationRequestFailed(this.f8826g, i10);
            str = "network_timeout";
        } else {
            this.f8827h.userRewardRejected(this.f8826g, Collections.EMPTY_MAP);
            str = "rejected";
        }
        this.f8826g.a(q4.a(str));
    }

    @Override // com.applovin.impl.y6
    public void a(q4 q4Var) {
        this.f8826g.a(q4Var);
        String strB = q4Var.b();
        Map<String, String> mapA = q4Var.a();
        if (strB.equals("accepted")) {
            this.f8827h.userRewardVerified(this.f8826g, mapA);
            return;
        }
        if (strB.equals("quota_exceeded")) {
            this.f8827h.userOverQuota(this.f8826g, mapA);
        } else if (strB.equals("rejected")) {
            this.f8827h.userRewardRejected(this.f8826g, mapA);
        } else {
            this.f8827h.validationRequestFailed(this.f8826g, AppLovinErrorCodes.INCENTIVIZED_UNKNOWN_SERVER_ERROR);
        }
    }

    @Override // com.applovin.impl.t6
    public void a(JSONObject jSONObject) {
        JsonUtils.putString(jSONObject, "zone_id", this.f8826g.getAdZone().e());
        String clCode = this.f8826g.getClCode();
        if (!StringUtils.isValidString(clCode)) {
            clCode = "NO_CLCODE";
        }
        JsonUtils.putString(jSONObject, "clcode", clCode);
    }

    @Override // com.applovin.impl.t6
    public String f() {
        return "2.0/vr";
    }

    @Override // com.applovin.impl.y6
    public boolean h() {
        return this.f8826g.K0();
    }
}
