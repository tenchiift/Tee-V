package com.huawei.hms.ads;

import com.huawei.hms.ads.nativead.DislikeAdReason;

/* JADX INFO: loaded from: classes3.dex */
public class bu implements DislikeAdReason {
    private String Code;

    public bu(String str) {
        this.Code = str;
    }

    @Override // com.huawei.hms.ads.nativead.DislikeAdReason
    public String getDescription() {
        return this.Code;
    }
}
