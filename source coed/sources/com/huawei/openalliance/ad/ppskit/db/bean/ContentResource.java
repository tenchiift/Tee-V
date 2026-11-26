package com.huawei.openalliance.ad.ppskit.db.bean;

/* JADX INFO: loaded from: classes3.dex */
public class ContentResource extends a {
    public static final String CACHE_TYPE = "cacheType";
    public static final String CONTENT_ID = "contentId";
    public static final String FILE_NAME = "fileName";
    public static final String PRIORITY = "priority";
    public static final String SLOT_ID = "slotId";
    public static final String UPDATE_TIME = "updateTime";
    private int adType;
    private String cacheType;
    private String contentId;
    private int downloadSource;
    private String fileName;
    private int isPreload;
    private int priority;
    private String resType;
    private String slotId;
    private int unzipStatus;
    private long updateTime;
    private int useCount;

    public ContentResource() {
        this.adType = -1;
        this.downloadSource = 2;
    }

    public ContentResource(ContentRecord contentRecord) {
        this.adType = -1;
        this.downloadSource = 2;
        this.contentId = contentRecord.h();
        this.slotId = contentRecord.g();
        this.adType = contentRecord.a();
    }

    public String a() {
        return this.fileName;
    }

    public void a(int i10) {
        this.adType = i10;
    }

    public void a(long j) {
        this.updateTime = j;
    }

    public void a(String str) {
        this.fileName = str;
    }

    public String b() {
        return this.slotId;
    }

    public void b(int i10) {
        this.priority = i10;
    }

    public void b(String str) {
        this.slotId = str;
    }

    public String c() {
        return this.contentId;
    }

    public void c(int i10) {
        this.isPreload = i10;
    }

    public void c(String str) {
        this.contentId = str;
    }

    public int d() {
        return this.adType;
    }

    public void d(int i10) {
        this.useCount = i10;
    }

    public void d(String str) {
        this.resType = str;
    }

    public int e() {
        return this.priority;
    }

    public void e(int i10) {
        this.unzipStatus = i10;
    }

    public void e(String str) {
        this.cacheType = str;
    }

    public long f() {
        return this.updateTime;
    }

    public void f(int i10) {
        this.downloadSource = i10;
    }

    public int g() {
        return this.isPreload;
    }

    public int h() {
        return this.useCount;
    }

    public String i() {
        return this.resType;
    }

    public int j() {
        return this.unzipStatus;
    }

    public String k() {
        return this.cacheType;
    }

    public int l() {
        return this.downloadSource;
    }
}
