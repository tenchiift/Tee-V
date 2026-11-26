package com.huawei.openalliance.ad.ppskit.beans.vast;

import com.huawei.openalliance.ad.ppskit.annotations.a;

/* JADX INFO: loaded from: classes3.dex */
public class StaticResource {
    private String creativeType;

    @a
    private String url;

    public String a() {
        return this.creativeType;
    }

    public void a(String str) {
        this.creativeType = str;
    }

    public String b() {
        return this.url;
    }

    public void b(String str) {
        this.url = str;
    }
}
