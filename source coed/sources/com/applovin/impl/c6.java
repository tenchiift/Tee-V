package com.applovin.impl;

import com.applovin.sdk.AppLovinAdLoadListener;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class c6 extends a6 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final k f6367k;

    public c6(k kVar, long j, AppLovinAdLoadListener appLovinAdLoadListener, com.applovin.impl.sdk.l lVar) {
        super(u.a("adtoken_zone"), j, appLovinAdLoadListener, "TaskFetchTokenAd", lVar);
        this.f6367k = kVar;
    }

    @Override // com.applovin.impl.t5
    public Map h() {
        HashMap map = new HashMap(2);
        map.put("adtoken", this.f6367k.b());
        map.put("adtoken_prefix", this.f6367k.d());
        return map;
    }
}
