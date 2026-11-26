package com.huawei.openalliance.ad.beans.inner;

/* JADX INFO: loaded from: classes3.dex */
public class PlacementAdReqParam extends BaseAdReqParam {
    private boolean autoCache;
    private String extraInfo;

    public void Code(String str) {
        this.extraInfo = str;
    }

    public void Code(boolean z10) {
        this.autoCache = z10;
    }
}
