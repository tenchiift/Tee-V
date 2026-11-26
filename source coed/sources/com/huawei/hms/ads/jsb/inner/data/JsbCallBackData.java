package com.huawei.hms.ads.jsb.inner.data;

/* JADX INFO: loaded from: classes3.dex */
public class JsbCallBackData<T> {
    private String callBackName;
    private boolean complete;
    private T data;

    public JsbCallBackData(T t10, boolean z10, String str) {
        this.complete = z10;
        this.data = t10;
        this.callBackName = str;
    }

    public boolean Code() {
        return this.complete;
    }

    public String I() {
        return this.callBackName;
    }

    public T V() {
        return this.data;
    }
}
