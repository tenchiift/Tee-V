package com.huawei.openalliance.ad.ppskit;

import java.io.InputStream;

/* JADX INFO: loaded from: classes3.dex */
public class nb {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f17044a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final InputStream f17045b;

    public nb(InputStream inputStream) {
        this.f17045b = inputStream;
        this.f17044a = null;
    }

    public nb(String str) {
        this.f17044a = str;
        this.f17045b = null;
    }

    public InputStream a() {
        return this.f17045b;
    }

    public String toString() {
        return this.f17044a;
    }
}
