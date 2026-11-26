package com.huawei.openalliance.ad.ppskit.beans.metadata.v3;

import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class MotionData implements Serializable {
    private static final long serialVersionUID = 5993334213402798519L;
    private long dataId;
    private int duration;
    private String filePath;
    private String format;
    private int height;
    private String sha256;
    private int size;
    private String url;
    private int width;

    public long a() {
        return this.dataId;
    }

    public void a(int i10) {
        this.width = i10;
    }

    public void a(long j) {
        this.dataId = j;
    }

    public void a(String str) {
        this.format = str;
    }

    public int b() {
        return this.width;
    }

    public void b(int i10) {
        this.height = i10;
    }

    public void b(String str) {
        this.url = str;
    }

    public int c() {
        return this.height;
    }

    public void c(int i10) {
        this.size = i10;
    }

    public void c(String str) {
        this.sha256 = str;
    }

    public String d() {
        return this.format;
    }

    public void d(int i10) {
        this.duration = i10;
    }

    public void d(String str) {
        this.filePath = str;
    }

    public int e() {
        return this.size;
    }

    public int f() {
        return this.duration;
    }

    public String g() {
        return this.url;
    }

    public String h() {
        return this.sha256;
    }

    public String i() {
        return this.filePath;
    }
}
