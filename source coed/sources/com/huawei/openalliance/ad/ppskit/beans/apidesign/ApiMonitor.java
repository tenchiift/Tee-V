package com.huawei.openalliance.ad.ppskit.beans.apidesign;

import com.huawei.openalliance.ad.ppskit.annotations.a;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ApiMonitor {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f14005f;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private String f14006t;

    @a
    private List<String> u;

    public String a() {
        return this.f14006t;
    }

    public void a(int i10) {
        this.f14005f = i10;
    }

    public void a(String str) {
        this.f14006t = str;
    }

    public void a(List<String> list) {
        this.u = list;
    }

    public List<String> b() {
        return this.u;
    }

    public int c() {
        return this.f14005f;
    }
}
