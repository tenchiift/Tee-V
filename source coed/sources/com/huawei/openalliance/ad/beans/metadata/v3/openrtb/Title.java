package com.huawei.openalliance.ad.beans.metadata.v3.openrtb;

import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class Title implements Serializable {
    private static final long serialVersionUID = 3724114949683086810L;
    private int len;
    private String text;

    public String Code() {
        return this.text;
    }

    public void Code(int i10) {
        this.len = i10;
    }

    public void Code(String str) {
        this.text = str;
    }

    public int V() {
        return this.len;
    }
}
