package com.huawei.openalliance.ad.ppskit.beans.vast;

import com.huawei.openalliance.ad.ppskit.annotations.a;

/* JADX INFO: loaded from: classes3.dex */
public class VastMediaFile {
    private String delivery;
    private int height;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private String f14028id;
    private String type;

    @a
    private String url;
    private int width;

    public String a() {
        return this.f14028id;
    }

    public void a(int i10) {
        this.width = i10;
    }

    public void a(String str) {
        this.f14028id = str;
    }

    public String b() {
        return this.delivery;
    }

    public void b(int i10) {
        this.height = i10;
    }

    public void b(String str) {
        this.delivery = str;
    }

    public String c() {
        return this.type;
    }

    public void c(String str) {
        this.type = str;
    }

    public int d() {
        return this.width;
    }

    public void d(String str) {
        this.url = str;
    }

    public int e() {
        return this.height;
    }

    public String f() {
        return this.url;
    }
}
