package com.huawei.hms.ads;

import android.content.Context;

/* JADX INFO: loaded from: classes3.dex */
public class dd extends dc {
    private ec Code;

    public dd(Context context) {
        this.Code = ec.Code(context);
    }

    @Override // com.huawei.hms.ads.dc
    public boolean Code() {
        if (this.Code.h() >= com.huawei.openalliance.ad.utils.w.Code()) {
            return true;
        }
        return V();
    }
}
