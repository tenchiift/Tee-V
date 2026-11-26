package com.huawei.openalliance.ad.ppskit;

import java.io.OutputStream;

/* JADX INFO: loaded from: classes3.dex */
public class na {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private String f17041a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private OutputStream f17042b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final long f17043c;

    public na(String str, OutputStream outputStream, long j) {
        this.f17041a = str;
        this.f17042b = outputStream;
        this.f17043c = j;
    }

    public String a() {
        return this.f17041a;
    }

    public void a(OutputStream outputStream) {
        this.f17042b = outputStream;
    }

    public void a(String str) {
        this.f17041a = str;
    }

    public OutputStream b() {
        return this.f17042b;
    }

    public long c() {
        return this.f17043c;
    }
}
