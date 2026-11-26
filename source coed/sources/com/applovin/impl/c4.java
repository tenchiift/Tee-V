package com.applovin.impl;

import com.applovin.impl.sdk.utils.JsonUtils;
import com.unity3d.ads.metadata.InAppPurchaseMetaData;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class c4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f6362a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f6363b;

    public c4(JSONObject jSONObject, com.applovin.impl.sdk.l lVar) {
        this.f6362a = JsonUtils.getString(jSONObject, "id", "");
        this.f6363b = JsonUtils.getString(jSONObject, InAppPurchaseMetaData.KEY_PRICE, null);
    }

    public String a() {
        return this.f6362a;
    }

    public String b() {
        return this.f6363b;
    }
}
