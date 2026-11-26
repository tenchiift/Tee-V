package com.huawei.openalliance.ad.ppskit.beans.openrtb;

import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class ImageExt implements Serializable {
    private static final long serialVersionUID = 687537555709319441L;
    private int checkSHA256Flag;
    private String format;
    private String sha256;
    private long size;

    public long a() {
        return this.size;
    }

    public void a(int i10) {
        this.checkSHA256Flag = i10;
    }

    public void a(long j) {
        this.size = j;
    }

    public void a(String str) {
        this.sha256 = str;
    }

    public String b() {
        return this.sha256;
    }

    public void b(String str) {
        this.format = str;
    }

    public String c() {
        return this.format;
    }

    public int d() {
        return this.checkSHA256Flag;
    }
}
