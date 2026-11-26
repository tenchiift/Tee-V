package com.huawei.openalliance.ad.ppskit.beans.metadata;

import com.huawei.openalliance.ad.ppskit.annotations.a;
import com.huawei.openalliance.ad.ppskit.beans.base.RspBean;

/* JADX INFO: loaded from: classes3.dex */
public class ParamFromServer extends RspBean {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @a
    private String f14017a;

    @a
    private String sig;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    @a
    private String f14018t;

    public String a() {
        return this.f14018t;
    }

    public void a(String str) {
        this.f14018t = str;
    }

    public String b() {
        return this.f14017a;
    }

    public void b(String str) {
        this.f14017a = str;
    }

    public String c() {
        return this.sig;
    }

    public void c(String str) {
        this.sig = str;
    }
}
