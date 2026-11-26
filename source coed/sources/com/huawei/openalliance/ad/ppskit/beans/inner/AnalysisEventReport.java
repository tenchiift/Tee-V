package com.huawei.openalliance.ad.ppskit.beans.inner;

/* JADX INFO: loaded from: classes3.dex */
public class AnalysisEventReport {
    private AdContentData adData;
    private String analysisType;
    private int apiVer;
    private String appPkgName;
    private String appSdkVersion;
    private String contentId;
    private long duration;
    private int errorCode;
    private long expireTime;
    private int extra;
    private String extraStr1;
    private String extraStr2;
    private String extraStr3;
    private long extraTime1;
    private String slotId;
    private String templateId;
    private String url;

    public String a() {
        return this.url;
    }

    public void a(int i10) {
        this.errorCode = i10;
    }

    public void a(long j) {
        this.expireTime = j;
    }

    public void a(AdContentData adContentData) {
        this.adData = adContentData;
    }

    public void a(String str) {
        this.url = str;
    }

    public int b() {
        return this.errorCode;
    }

    public void b(int i10) {
        this.extra = i10;
    }

    public void b(long j) {
        this.duration = j;
    }

    public void b(String str) {
        this.analysisType = str;
    }

    public int c() {
        return this.extra;
    }

    public void c(int i10) {
        this.apiVer = i10;
    }

    public void c(long j) {
        this.extraTime1 = j;
    }

    public void c(String str) {
        this.extraStr1 = str;
    }

    public AdContentData d() {
        return this.adData;
    }

    public void d(String str) {
        this.extraStr2 = str;
    }

    public String e() {
        return this.analysisType;
    }

    public void e(String str) {
        this.extraStr3 = str;
    }

    public long f() {
        return this.expireTime;
    }

    public void f(String str) {
        this.contentId = str;
    }

    public String g() {
        return this.extraStr1;
    }

    public void g(String str) {
        this.appPkgName = str;
    }

    public String h() {
        return this.extraStr2;
    }

    public void h(String str) {
        this.appSdkVersion = str;
    }

    public String i() {
        return this.extraStr3;
    }

    public void i(String str) {
        this.templateId = str;
    }

    public long j() {
        return this.duration;
    }

    public void j(String str) {
        this.slotId = str;
    }

    public long k() {
        return this.extraTime1;
    }

    public String l() {
        return this.contentId;
    }

    public String m() {
        return this.appPkgName;
    }

    public String n() {
        return this.appSdkVersion;
    }

    public String o() {
        return this.templateId;
    }

    public String p() {
        return this.slotId;
    }

    public int q() {
        return this.apiVer;
    }
}
