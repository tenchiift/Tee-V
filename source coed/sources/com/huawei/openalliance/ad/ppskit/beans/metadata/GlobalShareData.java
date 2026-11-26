package com.huawei.openalliance.ad.ppskit.beans.metadata;

/* JADX INFO: loaded from: classes3.dex */
public class GlobalShareData {
    private boolean autoDownload;
    private String callPkgName;
    private String contentId;
    private String sdkVersion;

    public GlobalShareData() {
    }

    public GlobalShareData(String str, String str2, String str3) {
        this.contentId = str;
        this.sdkVersion = str2;
        this.callPkgName = str3;
    }

    public GlobalShareData(String str, String str2, String str3, boolean z10) {
        this.contentId = str;
        this.sdkVersion = str2;
        this.callPkgName = str3;
        this.autoDownload = z10;
    }

    public String a() {
        return this.contentId;
    }

    public void a(String str) {
        this.contentId = str;
    }

    public void a(boolean z10) {
        this.autoDownload = z10;
    }

    public String b() {
        return this.sdkVersion;
    }

    public void b(String str) {
        this.sdkVersion = str;
    }

    public String c() {
        return this.callPkgName;
    }

    public void c(String str) {
        this.callPkgName = str;
    }

    public boolean d() {
        return this.autoDownload;
    }
}
