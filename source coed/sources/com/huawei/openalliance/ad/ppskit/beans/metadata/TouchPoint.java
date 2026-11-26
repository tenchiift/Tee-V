package com.huawei.openalliance.ad.ppskit.beans.metadata;

/* JADX INFO: loaded from: classes3.dex */
public class TouchPoint {
    private int rawX;
    private int rawY;
    private String taskId;

    public TouchPoint() {
    }

    public TouchPoint(int i10, int i11, String str) {
        this.rawX = i10;
        this.rawY = i11;
        this.taskId = str;
    }

    public int a() {
        return this.rawX;
    }

    public void a(int i10) {
        this.rawX = i10;
    }

    public void a(String str) {
        this.taskId = str;
    }

    public int b() {
        return this.rawY;
    }

    public void b(int i10) {
        this.rawY = i10;
    }

    public String c() {
        return this.taskId;
    }
}
