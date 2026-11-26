package com.applovin.impl;

import com.applovin.impl.sdk.AppLovinError;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAdLoadListener;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.mediation.MaxAdFormat;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class j6 extends k5 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final JSONObject f6948g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final AppLovinNativeAdLoadListener f6949h;

    public j6(JSONObject jSONObject, AppLovinNativeAdLoadListener appLovinNativeAdLoadListener, com.applovin.impl.sdk.l lVar) {
        super("TaskProcessNativeAdResponse", lVar);
        this.f6948g = jSONObject;
        this.f6949h = appLovinNativeAdLoadListener;
    }

    @Override // java.lang.Runnable
    public void run() {
        JSONArray jSONArrayG = androidx.appcompat.widget.y.g(this.f6948g, "ads");
        if (jSONArrayG.length() > 0) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Processing ad...");
            }
            this.f7029a.s0().a(new com.applovin.impl.sdk.nativeAd.b(JsonUtils.getJSONObject(jSONArrayG, 0, new JSONObject()), this.f6948g, this.f6949h, this.f7029a));
            return;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.k(this.f7030b, "No ads were returned from the server");
        }
        q7.a("native_native", MaxAdFormat.NATIVE, this.f6948g, this.f7029a);
        this.f6949h.onNativeAdLoadFailed(AppLovinError.NO_FILL);
    }
}
