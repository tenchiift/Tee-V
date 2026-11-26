package com.applovin.impl;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final int f6785a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final int f6786b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int f6787c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final int f6788d;

    public h(int i10, int i11, int i12, int i13) {
        this.f6785a = i10;
        this.f6786b = i11;
        this.f6787c = i12;
        this.f6788d = i13;
    }

    public int a() {
        return this.f6788d;
    }

    public boolean a(Object obj) {
        return obj instanceof h;
    }

    public int b() {
        return this.f6787c;
    }

    public int c() {
        return this.f6786b;
    }

    public int d() {
        return this.f6785a;
    }

    public Map e() {
        HashMap map = new HashMap(4);
        map.put("asr_num", Integer.valueOf(this.f6785a));
        map.put("air_num", Integer.valueOf(this.f6786b));
        map.put("fsr_num", Integer.valueOf(this.f6787c));
        map.put("fir_num", Integer.valueOf(this.f6788d));
        return map;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof h)) {
            return false;
        }
        h hVar = (h) obj;
        return hVar.a(this) && d() == hVar.d() && c() == hVar.c() && b() == hVar.b() && a() == hVar.a();
    }

    public int hashCode() {
        return a() + ((b() + ((c() + ((d() + 59) * 59)) * 59)) * 59);
    }

    public String toString() {
        return "AdRequestNumberInfo(adUnitSessionAdRequestNumber=" + d() + ", adUnitInstallAdRequestNumber=" + c() + ", adFormatSessionAdRequestNumber=" + b() + ", adFormatInstallAdRequestNumber=" + a() + ")";
    }
}
