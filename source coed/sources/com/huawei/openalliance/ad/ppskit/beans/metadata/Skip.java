package com.huawei.openalliance.ad.ppskit.beans.metadata;

/* JADX INFO: loaded from: classes3.dex */
public class Skip {
    private int height;
    private String textPos;
    private int textSize;

    public String a() {
        return this.textPos;
    }

    public void a(int i10) {
        this.height = i10;
    }

    public void a(String str) {
        this.textPos = str;
    }

    public int b() {
        return this.height;
    }

    public void b(int i10) {
        this.textSize = i10;
    }

    public int c() {
        return this.textSize;
    }
}
