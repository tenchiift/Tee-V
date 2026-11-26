package com.huawei.openalliance.ad.ppskit.beans.server;

import com.huawei.openalliance.ad.ppskit.beans.base.ReqBean;
import com.huawei.openalliance.ad.ppskit.constant.aq;

/* JADX INFO: loaded from: classes3.dex */
public class AdPreReq extends ReqBean {
    private String sdkversion = aq.f14160a;

    public void a(String str) {
        this.sdkversion = str;
    }

    public String d() {
        return this.sdkversion;
    }
}
