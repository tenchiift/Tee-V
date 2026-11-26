package com.huawei.openalliance.ad.ppskit.beans.vast;

import com.huawei.openalliance.ad.ppskit.annotations.a;
import com.huawei.openalliance.ad.ppskit.utils.de;

/* JADX INFO: loaded from: classes3.dex */
public class Impression {

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private String f14026id;

    @a
    private String url;

    public Impression(String str, String str2) {
        this.f14026id = str;
        this.url = str2;
    }

    public String a() {
        return this.f14026id;
    }

    public void a(String str) {
        this.f14026id = str;
    }

    public String b() {
        return this.url;
    }

    public void b(String str) {
        this.url = str;
    }

    public String toString() {
        return "Impression{id='" + this.f14026id + "', url='" + de.b(this.url) + "'}";
    }
}
