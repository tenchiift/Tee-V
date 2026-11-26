package com.huawei.openalliance.ad.ppskit.beans.metadata;

import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class NegativeFb implements Serializable {
    private static final long serialVersionUID = 30456300;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private long f14016id;
    private String label;
    private int type;

    public long a() {
        return this.f14016id;
    }

    public void a(int i10) {
        this.type = i10;
    }

    public void a(long j) {
        this.f14016id = j;
    }

    public void a(String str) {
        this.label = str;
    }

    public String b() {
        return this.label;
    }

    public int c() {
        return this.type;
    }
}
