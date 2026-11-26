package com.applovin.impl;

import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f6490a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f6491b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Map f6492c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final boolean f6493d;

    public e(String str, String str2) {
        this(str, str2, null, false);
    }

    public e(String str, String str2, Map map, boolean z10) {
        this.f6490a = str;
        this.f6491b = str2;
        this.f6492c = map;
        this.f6493d = z10;
    }

    public String a() {
        return this.f6491b;
    }

    public Map b() {
        return this.f6492c;
    }

    public String c() {
        return this.f6490a;
    }

    public boolean d() {
        return this.f6493d;
    }

    public String toString() {
        return "AdEventPostback{url='" + this.f6490a + "', backupUrl='" + this.f6491b + "', headers='" + this.f6492c + "', shouldFireInWebView='" + this.f6493d + "'}";
    }
}
