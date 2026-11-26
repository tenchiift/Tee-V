package com.huawei.openalliance.ad.ppskit.beans.openrtb;

import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class Data implements Serializable {
    private static final long serialVersionUID = 98359189956699056L;
    private int len;
    private int type;
    private String value;

    public int a() {
        return this.type;
    }

    public void a(int i10) {
        this.type = i10;
    }

    public void a(String str) {
        this.value = str;
    }

    public String b() {
        return this.value;
    }

    public void b(int i10) {
        this.len = i10;
    }

    public int c() {
        return this.len;
    }
}
