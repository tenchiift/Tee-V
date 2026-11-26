package com.huawei.openalliance.ad.ppskit.beans.metadata;

import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class ContentExt implements Serializable {
    private static final long serialVersionUID = 5565833272963480072L;
    private String key;
    private String value;

    public ContentExt() {
    }

    public ContentExt(String str, String str2) {
        this.key = str;
        this.value = str2;
    }

    public String a() {
        return this.key;
    }

    public void a(String str) {
        this.key = str;
    }

    public String b() {
        return this.value;
    }

    public void b(String str) {
        this.value = str;
    }
}
