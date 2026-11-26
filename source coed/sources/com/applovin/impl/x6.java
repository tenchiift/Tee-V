package com.applovin.impl;

import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.huawei.hms.ads.jsb.constant.Constant;
import java.util.HashMap;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class x6 extends y6 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final e3 f8878g;

    public x6(e3 e3Var, com.applovin.impl.sdk.l lVar) {
        super("TaskValidateMaxReward", lVar);
        this.f8878g = e3Var;
    }

    @Override // com.applovin.impl.t6
    public void a(int i10) {
        super.a(i10);
        String str = (i10 < 400 || i10 >= 500) ? "network_timeout" : "rejected";
        this.f8878g.a(q4.a(str));
        HashMap<String, String> mapHashMap = CollectionUtils.hashMap("error_message", str);
        mapHashMap.put(Constant.CALLBACK_KEY_CODE, String.valueOf(i10));
        this.f7029a.R().a(f2.f6618w0, this.f8878g, mapHashMap);
    }

    @Override // com.applovin.impl.y6
    public void a(q4 q4Var) {
        this.f8878g.a(q4Var);
    }

    @Override // com.applovin.impl.t6
    public void a(JSONObject jSONObject) {
        JsonUtils.putString(jSONObject, "ad_unit_id", this.f8878g.getAdUnitId());
        JsonUtils.putString(jSONObject, "placement", this.f8878g.getPlacement());
        JsonUtils.putString(jSONObject, "custom_data", this.f8878g.e());
        JsonUtils.putString(jSONObject, "ad_format", this.f8878g.getFormat().getLabel());
        String strV0 = this.f8878g.v0();
        if (!StringUtils.isValidString(strV0)) {
            strV0 = "NO_MCODE";
        }
        JsonUtils.putString(jSONObject, "mcode", strV0);
        String strC = this.f8878g.C();
        if (!StringUtils.isValidString(strC)) {
            strC = "NO_BCODE";
        }
        JsonUtils.putString(jSONObject, "bcode", strC);
    }

    @Override // com.applovin.impl.t6
    public String f() {
        return "2.0/mvr";
    }

    @Override // com.applovin.impl.y6
    public boolean h() {
        return this.f8878g.A0();
    }
}
