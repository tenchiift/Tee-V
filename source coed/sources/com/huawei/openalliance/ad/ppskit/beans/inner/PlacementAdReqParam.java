package com.huawei.openalliance.ad.ppskit.beans.inner;

/* JADX INFO: loaded from: classes3.dex */
public class PlacementAdReqParam extends BaseAdReqParam {
    private boolean autoCache;
    private String extraInfo;

    public void a(String str) {
        this.extraInfo = str;
    }

    public void a(boolean z10) {
        this.autoCache = z10;
    }

    public String b() {
        return this.extraInfo;
    }

    public boolean c() {
        return this.autoCache;
    }
}
