package com.huawei.openalliance.ad.ppskit.beans.vast;

import com.huawei.openalliance.ad.ppskit.annotations.a;

/* JADX INFO: loaded from: classes3.dex */
public class VastIcon {
    private int height;

    @a
    private String htmlResource;

    @a
    private String iconIframRes;
    private String program;
    private StaticResource staticResource;
    private int width;
    private String xPos;
    private String yPos;

    public String a() {
        return this.program;
    }

    public void a(int i10) {
        this.height = i10;
    }

    public void a(StaticResource staticResource) {
        this.staticResource = staticResource;
    }

    public void a(String str) {
        this.program = str;
    }

    public int b() {
        return this.height;
    }

    public void b(int i10) {
        this.width = i10;
    }

    public void b(String str) {
        this.xPos = str;
    }

    public int c() {
        return this.width;
    }

    public void c(String str) {
        this.yPos = str;
    }

    public String d() {
        return this.xPos;
    }

    public void d(String str) {
        this.iconIframRes = str;
    }

    public String e() {
        return this.yPos;
    }

    public void e(String str) {
        this.htmlResource = str;
    }

    public StaticResource f() {
        return this.staticResource;
    }

    public String g() {
        return this.iconIframRes;
    }

    public String h() {
        return this.htmlResource;
    }
}
