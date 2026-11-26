package com.applovin.impl;

import com.applovin.impl.sdk.AppLovinError;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.sdk.AppLovinAd;
import com.applovin.sdk.AppLovinAdLoadListener;
import com.applovin.sdk.AppLovinErrorCodes;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class g6 extends k5 implements o2 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final JSONObject f6756g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final u f6757h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final long f6758i;
    private final AppLovinAdLoadListener j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final boolean f6759k;

    public g6(JSONObject jSONObject, u uVar, long j, AppLovinAdLoadListener appLovinAdLoadListener, com.applovin.impl.sdk.l lVar) {
        this(jSONObject, uVar, j, false, appLovinAdLoadListener, lVar);
    }

    public g6(JSONObject jSONObject, u uVar, long j, boolean z10, AppLovinAdLoadListener appLovinAdLoadListener, com.applovin.impl.sdk.l lVar) {
        super("TaskProcessAdResponse", lVar);
        if (jSONObject == null) {
            throw new IllegalArgumentException("No response specified");
        }
        if (uVar == null) {
            throw new IllegalArgumentException("No zone specified");
        }
        this.f6756g = jSONObject;
        this.f6757h = uVar;
        this.f6758i = j;
        this.j = appLovinAdLoadListener;
        this.f6759k = z10;
    }

    private void a(JSONObject jSONObject) {
        String string = JsonUtils.getString(jSONObject, "type", "undefined");
        if ("applovin".equalsIgnoreCase(string)) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Starting task for AppLovin ad...");
            }
            this.f7029a.s0().a(new m6(jSONObject, this.f6756g, this.f6758i, this, this.f7029a));
            return;
        }
        if ("vast".equalsIgnoreCase(string)) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Starting task for VAST ad...");
            }
            this.f7029a.s0().a(k6.a(jSONObject, this.f6756g, this, this.f7029a));
            return;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.b(this.f7030b, "Unable to process ad of unknown type: " + string);
        }
        failedToReceiveAdV2(new AppLovinError(AppLovinErrorCodes.INVALID_RESPONSE, androidx.appcompat.widget.y.e("Unknown ad type: ", string)));
    }

    @Override // com.applovin.sdk.AppLovinAdLoadListener
    public void adReceived(AppLovinAd appLovinAd) {
        AppLovinAdLoadListener appLovinAdLoadListener = this.j;
        if (appLovinAdLoadListener != null) {
            appLovinAdLoadListener.adReceived(appLovinAd);
        }
        if (this.f6759k || !(appLovinAd instanceof com.applovin.impl.sdk.ad.b)) {
            return;
        }
        this.f7029a.g().a(f2.B, (com.applovin.impl.sdk.ad.b) appLovinAd);
    }

    @Override // com.applovin.sdk.AppLovinAdLoadListener
    public void failedToReceiveAd(int i10) {
        failedToReceiveAdV2(new AppLovinError(i10, ""));
    }

    @Override // com.applovin.impl.o2
    public void failedToReceiveAdV2(AppLovinError appLovinError) {
        AppLovinAdLoadListener appLovinAdLoadListener = this.j;
        if (appLovinAdLoadListener == null) {
            return;
        }
        if (appLovinAdLoadListener instanceof o2) {
            ((o2) appLovinAdLoadListener).failedToReceiveAdV2(appLovinError);
        } else {
            appLovinAdLoadListener.failedToReceiveAd(appLovinError.getCode());
        }
        if (this.f6759k) {
            return;
        }
        this.f7029a.g().a(f2.C, this.f6757h, appLovinError);
    }

    @Override // java.lang.Runnable
    public void run() {
        JSONArray jSONArrayG = androidx.appcompat.widget.y.g(this.f6756g, "ads");
        if (jSONArrayG.length() > 0) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Processing ad...");
            }
            a(JsonUtils.getJSONObject(jSONArrayG, 0, new JSONObject()));
        } else {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.k(this.f7030b, "No ads were returned from the server");
            }
            q7.a(this.f6757h.e(), this.f6757h.d(), this.f6756g, this.f7029a);
            failedToReceiveAdV2(AppLovinError.NO_FILL);
        }
    }
}
