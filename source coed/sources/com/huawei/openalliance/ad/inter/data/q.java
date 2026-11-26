package com.huawei.openalliance.ad.inter.data;

import com.huawei.openalliance.ad.beans.metadata.MediaFile;
import com.huawei.openalliance.ad.constant.bx;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class q implements Serializable {
    private int B;
    private int C;
    private int D;
    private String F;
    private String I;
    private int L;
    private String S;
    private String V;
    private long Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private int f13458a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private long f13459b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f13460c;

    public q() {
        this.B = 0;
        this.C = 0;
        this.F = "y";
        this.L = 0;
    }

    public q(MediaFile mediaFile, long j) {
        this.B = 0;
        this.C = 0;
        this.F = "y";
        this.L = 0;
        this.V = mediaFile.Code();
        this.I = mediaFile.B();
        this.Z = mediaFile.Z();
        this.D = mediaFile.S();
        this.L = mediaFile.F();
        this.B = mediaFile.V();
        this.C = mediaFile.I();
        this.S = mediaFile.C();
        this.f13458a = mediaFile.D();
        this.f13459b = j;
    }

    public String C() {
        return this.S;
    }

    public void Code(String str) {
        this.F = str;
    }

    public boolean I() {
        String str = this.I;
        if (str != null && str.startsWith(bx.CONTENT.toString())) {
            return true;
        }
        String str2 = this.f13460c;
        return str2 != null && str2.startsWith(bx.CONTENT.toString());
    }

    public int L() {
        return this.D;
    }

    public String S() {
        return this.F;
    }

    public void V(String str) {
        this.f13460c = str;
    }

    public boolean V() {
        return "video/mp4".equals(this.V);
    }

    public String Z() {
        return this.I;
    }

    public String b() {
        return this.V;
    }

    public int c() {
        return this.f13458a;
    }

    public long d() {
        return this.f13459b;
    }

    public String e() {
        String str = this.I;
        return (str == null || !str.startsWith(bx.CONTENT.toString())) ? this.f13460c : this.I;
    }

    public Float f() {
        int i10;
        int i11 = this.B;
        if (i11 <= 0 || (i10 = this.C) <= 0) {
            return null;
        }
        return Float.valueOf(i11 / i10);
    }
}
