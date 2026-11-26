package com.huawei.openalliance.ad.ppskit.beans.metadata;

import com.huawei.openalliance.ad.ppskit.annotations.a;
import com.huawei.openalliance.ad.ppskit.beans.base.RspBean;

/* JADX INFO: loaded from: classes3.dex */
public class AdProvider extends RspBean {

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private String f14014id;
    private String name;

    @a
    private String privacyPolicyUrl = "";
    private String serviceArea = "";

    public String a() {
        return this.f14014id;
    }

    public void a(String str) {
        this.f14014id = str;
    }

    public String b() {
        return this.name;
    }

    public void b(String str) {
        this.name = str;
    }

    public String c() {
        return this.privacyPolicyUrl;
    }

    public void c(String str) {
        this.privacyPolicyUrl = str;
    }

    public String d() {
        return this.serviceArea;
    }

    public void d(String str) {
        this.serviceArea = str;
    }
}
