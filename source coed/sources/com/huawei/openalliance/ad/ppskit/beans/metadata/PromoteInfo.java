package com.huawei.openalliance.ad.ppskit.beans.metadata;

import com.huawei.openalliance.ad.ppskit.utils.de;

/* JADX INFO: loaded from: classes3.dex */
public class PromoteInfo {
    private String name;
    private int type;

    public int a() {
        return this.type;
    }

    public void a(int i10) {
        this.type = i10;
    }

    public void a(String str) {
        this.name = str;
    }

    public String b() {
        return de.e(this.name);
    }
}
