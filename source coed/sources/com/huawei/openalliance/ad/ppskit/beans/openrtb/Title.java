package com.huawei.openalliance.ad.ppskit.beans.openrtb;

import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class Title implements Serializable {
    private static final long serialVersionUID = -6451040467314102476L;
    private int len;
    private String text;

    public String a() {
        return this.text;
    }

    public void a(int i10) {
        this.len = i10;
    }

    public void a(String str) {
        this.text = str;
    }

    public int b() {
        return this.len;
    }
}
