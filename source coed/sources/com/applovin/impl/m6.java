package com.applovin.impl;

import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.sdk.AppLovinAdLoadListener;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class m6 extends k5 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final JSONObject f7147g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final JSONObject f7148h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final long f7149i;
    private final AppLovinAdLoadListener j;

    public m6(JSONObject jSONObject, JSONObject jSONObject2, long j, AppLovinAdLoadListener appLovinAdLoadListener, com.applovin.impl.sdk.l lVar) {
        super("TaskRenderAppLovinAd", lVar);
        this.f7147g = jSONObject;
        this.f7148h = jSONObject2;
        this.f7149i = j;
        this.j = appLovinAdLoadListener;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Rendering ad...");
        }
        com.applovin.impl.sdk.ad.a aVar = new com.applovin.impl.sdk.ad.a(this.f7147g, this.f7148h, this.f7029a);
        Boolean bool = JsonUtils.getBoolean(this.f7147g, "gs_load_immediately", Boolean.FALSE);
        Boolean bool2 = JsonUtils.getBoolean(this.f7147g, "vs_load_immediately", Boolean.TRUE);
        o5 o5Var = new o5(aVar, this.f7149i, this.f7029a, this.j);
        o5Var.c(bool2.booleanValue());
        o5Var.b(bool.booleanValue());
        this.f7029a.s0().a((k5) o5Var, f6.b.CACHING);
    }
}
