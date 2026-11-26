package com.huawei.openalliance.ad.beans.metadata;

import com.huawei.openalliance.ad.utils.ax;

/* JADX INFO: loaded from: classes3.dex */
public class PromoteInfo {
    private String name;
    private int type;

    public int Code() {
        return this.type;
    }

    public void Code(int i10) {
        this.type = i10;
    }

    public void Code(String str) {
        this.name = str;
    }

    public String V() {
        return ax.V(this.name);
    }
}
