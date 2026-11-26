package com.huawei.openalliance.ad.ppskit.beans.metadata;

import com.huawei.openalliance.ad.ppskit.beans.base.RspBean;

/* JADX INFO: loaded from: classes3.dex */
public class AdEventResult extends RspBean {
    private int retcode;
    private String seq;

    public String a() {
        return this.seq;
    }

    public void a(int i10) {
        this.retcode = i10;
    }

    public void a(String str) {
        this.seq = str;
    }

    public int b() {
        return this.retcode;
    }
}
