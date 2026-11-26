package com.huawei.openalliance.ad.ppskit.beans.metadata;

import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class FeedbackInfo implements Serializable {
    private static final long serialVersionUID = 30456300;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private long f14015id;
    private String label;
    private int type;

    public String a() {
        return this.label;
    }

    public void a(int i10) {
        this.type = i10;
    }

    public void a(long j) {
        this.f14015id = j;
    }

    public void a(String str) {
        this.label = str;
    }

    public int b() {
        return this.type;
    }

    public long c() {
        return this.f14015id;
    }
}
