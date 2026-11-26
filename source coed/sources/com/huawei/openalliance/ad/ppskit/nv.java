package com.huawei.openalliance.ad.ppskit;

/* JADX INFO: loaded from: classes3.dex */
public class nv {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17175a = "VideoMonitor";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private boolean f17176b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f17177c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private long f17178d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private long f17179e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f17180f;

    public nv(String str) {
        this.f17180f = androidx.appcompat.widget.y.e("VideoMonitor_", str);
    }

    public void a() {
        if (lw.a()) {
            lw.a(this.f17180f, "onPlayStart");
        }
        if (this.f17177c) {
            return;
        }
        this.f17177c = true;
        this.f17179e = System.currentTimeMillis();
    }

    public void b() {
        if (lw.a()) {
            lw.a(this.f17180f, "onBufferStart");
        }
        if (this.f17176b) {
            return;
        }
        this.f17176b = true;
        this.f17178d = System.currentTimeMillis();
    }

    public void c() {
        if (lw.a()) {
            lw.a(this.f17180f, "onVideoEnd");
        }
        this.f17177c = false;
        this.f17176b = false;
        this.f17178d = 0L;
        this.f17179e = 0L;
    }

    public long d() {
        return this.f17178d;
    }

    public long e() {
        return this.f17179e;
    }
}
