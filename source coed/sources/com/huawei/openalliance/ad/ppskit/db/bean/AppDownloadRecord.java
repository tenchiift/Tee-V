package com.huawei.openalliance.ad.ppskit.db.bean;

/* JADX INFO: loaded from: classes3.dex */
public class AppDownloadRecord extends a {
    public static final int DELETED = 1;
    public static final String DELETE_ATTR = "deleted";
    public static final String PACKAGE_NAME = "packageName";
    private int agdDownloadSource;
    private String contentId;
    private String data1;
    private String data2;
    private int deleted;
    private int downloadSource;
    private String packageName;
    private String showId;
    private int status;
    private String venusExt;

    public String a() {
        return this.packageName;
    }

    public void a(int i10) {
        this.downloadSource = i10;
    }

    public void a(String str) {
        this.packageName = str;
    }

    public String b() {
        return this.contentId;
    }

    public void b(int i10) {
        this.status = i10;
    }

    public void b(String str) {
        this.contentId = str;
    }

    public int c() {
        return this.downloadSource;
    }

    public void c(int i10) {
        this.deleted = i10;
    }

    public void c(String str) {
        this.showId = str;
    }

    public int d() {
        return this.status;
    }

    public void d(int i10) {
        this.agdDownloadSource = i10;
    }

    public void d(String str) {
        this.data1 = str;
    }

    public int e() {
        return this.deleted;
    }

    public void e(String str) {
        this.data2 = str;
    }

    public String f() {
        return this.showId;
    }

    public void f(String str) {
        this.venusExt = str;
    }

    public String g() {
        return this.data1;
    }

    public String h() {
        return this.data2;
    }

    public int i() {
        return this.agdDownloadSource;
    }

    public String j() {
        return this.venusExt;
    }
}
