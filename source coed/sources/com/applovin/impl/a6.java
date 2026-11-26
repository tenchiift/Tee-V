package com.applovin.impl;

import com.applovin.impl.sdk.AppLovinError;
import com.applovin.sdk.AppLovinAdLoadListener;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class a6 extends t5 {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final long f6093i;
    private final AppLovinAdLoadListener j;

    public a6(u uVar, long j, AppLovinAdLoadListener appLovinAdLoadListener, com.applovin.impl.sdk.l lVar) {
        this(uVar, j, appLovinAdLoadListener, "TaskFetchNextAd", lVar);
    }

    public a6(u uVar, long j, AppLovinAdLoadListener appLovinAdLoadListener, String str, com.applovin.impl.sdk.l lVar) {
        super(uVar, str, lVar);
        this.f6093i = j;
        this.j = appLovinAdLoadListener;
    }

    @Override // com.applovin.impl.t5
    public k5 a(JSONObject jSONObject) {
        return new g6(jSONObject, this.f8659g, this.f6093i, this.j, this.f7029a);
    }

    @Override // com.applovin.impl.t5
    public void a(int i10, String str) {
        super.a(i10, str);
        AppLovinAdLoadListener appLovinAdLoadListener = this.j;
        if (!(appLovinAdLoadListener instanceof o2)) {
            appLovinAdLoadListener.failedToReceiveAd(i10);
        } else {
            ((o2) this.j).failedToReceiveAdV2(new AppLovinError(i10, str));
        }
    }

    @Override // com.applovin.impl.t5
    public String e() {
        return s0.a(this.f7029a);
    }

    @Override // com.applovin.impl.t5
    public String f() {
        return s0.b(this.f7029a);
    }
}
