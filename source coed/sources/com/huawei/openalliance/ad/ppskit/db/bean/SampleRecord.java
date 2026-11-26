package com.huawei.openalliance.ad.ppskit.db.bean;

import com.huawei.openalliance.ad.ppskit.annotations.b;
import com.huawei.openalliance.ad.ppskit.constant.cv;

/* JADX INFO: loaded from: classes3.dex */
public class SampleRecord extends a {
    public static final String TIME = "time";
    public static final String TYPE = "type";

    @b(a = "metaData")
    private String metaDataJsonStr;
    private String type;
    private long time = System.currentTimeMillis();

    @b(a = cv.f14635p)
    private int encrypted = 1;

    public void a(int i10) {
        this.encrypted = i10;
    }

    public void a(long j) {
        this.time = j;
    }

    public void a(String str) {
        this.type = str;
    }

    public long b() {
        return this.time;
    }

    public void b(String str) {
        this.metaDataJsonStr = str;
    }

    public String c() {
        return this.type;
    }

    public boolean d() {
        return this.encrypted == 1;
    }

    public int e() {
        return this.encrypted;
    }

    public String f() {
        return this.metaDataJsonStr;
    }
}
