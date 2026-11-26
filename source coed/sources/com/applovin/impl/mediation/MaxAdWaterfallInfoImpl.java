package com.applovin.impl.mediation;

import com.applovin.impl.a3;
import com.applovin.impl.c3;
import com.applovin.mediation.MaxAd;
import com.applovin.mediation.MaxAdWaterfallInfo;
import com.applovin.mediation.MaxNetworkResponseInfo;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class MaxAdWaterfallInfoImpl implements MaxAdWaterfallInfo {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final a3 f7167a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f7168b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f7169c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final List f7170d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final long f7171e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final c3 f7172f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final List f7173g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final String f7174h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final String f7175i;

    public MaxAdWaterfallInfoImpl(a3 a3Var, long j, List<MaxNetworkResponseInfo> list, String str) {
        this(a3Var, a3Var.X(), a3Var.Y(), j, list, a3Var.Q(), a3Var.W(), str, a3Var.T());
    }

    public MaxAdWaterfallInfoImpl(a3 a3Var, String str, String str2, long j, List<MaxNetworkResponseInfo> list, c3 c3Var, List<String> list2, String str3, String str4) {
        this.f7167a = a3Var;
        this.f7168b = str;
        this.f7169c = str2;
        this.f7171e = j;
        this.f7170d = list;
        this.f7172f = c3Var;
        this.f7173g = list2;
        this.f7174h = str3;
        this.f7175i = str4;
    }

    public String getEventId() {
        return this.f7175i;
    }

    @Override // com.applovin.mediation.MaxAdWaterfallInfo
    public long getLatencyMillis() {
        return this.f7171e;
    }

    @Override // com.applovin.mediation.MaxAdWaterfallInfo
    public MaxAd getLoadedAd() {
        return this.f7167a;
    }

    public String getMCode() {
        return this.f7174h;
    }

    @Override // com.applovin.mediation.MaxAdWaterfallInfo
    public String getName() {
        return this.f7168b;
    }

    @Override // com.applovin.mediation.MaxAdWaterfallInfo
    public List<MaxNetworkResponseInfo> getNetworkResponses() {
        return this.f7170d;
    }

    public List<String> getPostbackUrls() {
        return this.f7173g;
    }

    public c3 getRequestParameters() {
        return this.f7172f;
    }

    @Override // com.applovin.mediation.MaxAdWaterfallInfo
    public String getTestName() {
        return this.f7169c;
    }

    public String toString() {
        return "MaxAdWaterfallInfo{name=" + this.f7168b + ", testName=" + this.f7169c + ", networkResponses=" + this.f7170d + ", latencyMillis=" + this.f7171e + '}';
    }
}
