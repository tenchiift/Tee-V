package com.huawei.openalliance.ad.ppskit.beans.metadata;

/* JADX INFO: loaded from: classes3.dex */
public class SpareCheckResult {
    private String filePath;
    private String realPath;
    private boolean valid;

    public SpareCheckResult() {
    }

    public SpareCheckResult(boolean z10, String str) {
        this.valid = z10;
        this.filePath = str;
    }

    public SpareCheckResult(boolean z10, String str, String str2) {
        this.valid = z10;
        this.filePath = str;
        this.realPath = str2;
    }

    public void a(String str) {
        this.filePath = str;
    }

    public void a(boolean z10) {
        this.valid = z10;
    }

    public boolean a() {
        return this.valid;
    }

    public String b() {
        return this.filePath;
    }

    public void b(String str) {
        this.realPath = str;
    }

    public String c() {
        return this.realPath;
    }
}
