package com.huawei.openalliance.ad.ppskit.beans.metadata;

import com.huawei.openalliance.ad.ppskit.annotations.a;
import java.io.Serializable;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class Monitor implements Serializable {
    private static final long serialVersionUID = -478373722166817617L;
    private String eventType;
    private int retryFlag = 1;

    @a
    private List<String> url;

    public String a() {
        return this.eventType;
    }

    public void a(int i10) {
        this.retryFlag = i10;
    }

    public void a(String str) {
        this.eventType = str;
    }

    public void a(List<String> list) {
        this.url = list;
    }

    public List<String> b() {
        return this.url;
    }

    public int c() {
        return this.retryFlag;
    }
}
