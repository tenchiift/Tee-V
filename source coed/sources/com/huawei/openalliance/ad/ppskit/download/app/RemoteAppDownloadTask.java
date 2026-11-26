package com.huawei.openalliance.ad.ppskit.download.app;

/* JADX INFO: loaded from: classes3.dex */
public class RemoteAppDownloadTask {
    private int apiVer;
    private String contentId;
    private long downloadedSize;
    private long fileTotalSize;
    private int pauseReason;
    private int progress;
    private String sha256;
    private String slotId;
    private int status;
    private String templateId;
    private String url;

    public String a() {
        return this.slotId;
    }

    public void a(int i10) {
        this.status = i10;
    }

    public void a(long j) {
        this.fileTotalSize = j;
    }

    public void a(String str) {
        this.slotId = str;
    }

    public String b() {
        return this.contentId;
    }

    public void b(int i10) {
        this.progress = i10;
    }

    public void b(long j) {
        this.downloadedSize = j;
    }

    public void b(String str) {
        this.contentId = str;
    }

    public int c() {
        return this.status;
    }

    public void c(int i10) {
        this.pauseReason = i10;
    }

    public void c(String str) {
        this.sha256 = str;
    }

    public int d() {
        return this.progress;
    }

    public void d(int i10) {
        this.apiVer = i10;
    }

    public void d(String str) {
        this.url = str;
    }

    public long e() {
        return this.fileTotalSize;
    }

    public void e(String str) {
        this.templateId = str;
    }

    public String f() {
        return this.sha256;
    }

    public String g() {
        return this.url;
    }

    public long h() {
        return this.downloadedSize;
    }

    public int i() {
        return this.pauseReason;
    }

    public String j() {
        return this.templateId;
    }

    public int k() {
        return this.apiVer;
    }
}
