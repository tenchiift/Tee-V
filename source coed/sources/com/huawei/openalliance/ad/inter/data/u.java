package com.huawei.openalliance.ad.inter.data;

import android.text.TextUtils;
import com.huawei.openalliance.ad.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.constant.bx;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class u implements Serializable {
    private static final long Code = 30414300;
    private String B;
    private int C;
    private String D;
    private int F;
    private int I;
    private int L;
    private String S;
    private String V;
    private int Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private String f13465a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f13466b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f13467c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f13468d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f13469e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f13470f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Float f13471g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f13472h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f13473i;
    private float j;

    @com.huawei.openalliance.ad.annotations.b
    public u() {
        this.B = "y";
        this.S = "n";
        this.F = 200;
        this.L = 0;
        this.f13465a = "n";
        this.f13466b = 1;
        this.f13468d = 100;
        this.f13469e = 90;
        this.f13470f = 0;
        this.f13472h = true;
        this.f13473i = false;
    }

    public u(VideoInfo videoInfo) {
        this.B = "y";
        this.S = "n";
        this.F = 200;
        this.L = 0;
        this.f13465a = "n";
        this.f13466b = 1;
        this.f13468d = 100;
        this.f13469e = 90;
        this.f13470f = 0;
        this.f13472h = true;
        this.f13473i = false;
        if (videoInfo != null) {
            this.V = videoInfo.Code();
            this.I = videoInfo.I();
            this.Z = videoInfo.Z();
            if (TextUtils.equals(videoInfo.B(), "y") || TextUtils.equals(videoInfo.B(), "a")) {
                this.B = "y";
            } else {
                this.B = "n";
            }
            this.S = videoInfo.C();
            this.F = videoInfo.S();
            this.D = videoInfo.F();
            this.f13466b = videoInfo.D();
            this.f13465a = this.S;
            this.f13467c = videoInfo.L() == 0;
            if (videoInfo.a() != null) {
                this.f13468d = videoInfo.a().intValue();
            }
            if (videoInfo.b() != null) {
                this.f13469e = videoInfo.b().intValue();
            }
            I(videoInfo.c());
            if (TextUtils.equals(videoInfo.B(), "a")) {
                this.C = 1;
            } else {
                this.C = 0;
            }
            this.f13472h = "y".equalsIgnoreCase(videoInfo.e());
            Code(videoInfo.d());
            Code(videoInfo.f());
        }
    }

    private void Code(Float f10) {
        Float fValueOf;
        if (f10 == null) {
            fValueOf = null;
        } else {
            if (f10.floatValue() > 0.0f) {
                this.f13471g = f10;
                return;
            }
            fValueOf = Float.valueOf(1.7777778f);
        }
        this.f13471g = fValueOf;
    }

    private void I(int i10) {
        if (i10 == 1) {
            this.f13470f = 1;
        } else {
            this.f13470f = 0;
        }
    }

    @com.huawei.openalliance.ad.annotations.b
    public String B() {
        return this.B;
    }

    @com.huawei.openalliance.ad.annotations.b
    public String C() {
        return this.S;
    }

    public void Code(float f10) {
        if (f10 <= 0.0f) {
            this.j = 3.5f;
        } else {
            this.j = f10;
        }
    }

    public void Code(int i10) {
        this.L = i10;
    }

    public void Code(String str) {
        this.f13465a = str;
    }

    public void Code(boolean z10) {
        this.f13473i = z10;
    }

    public boolean Code() {
        if (2 == this.f13466b || this.f13473i) {
            return true;
        }
        String str = this.V;
        return str != null && str.startsWith(bx.CONTENT.toString());
    }

    @com.huawei.openalliance.ad.annotations.b
    public int D() {
        return this.f13466b;
    }

    @com.huawei.openalliance.ad.annotations.b
    public String F() {
        return this.D;
    }

    @com.huawei.openalliance.ad.annotations.b
    public int I() {
        return this.I;
    }

    public int L() {
        return this.L;
    }

    @com.huawei.openalliance.ad.annotations.b
    public int S() {
        return this.F;
    }

    @com.huawei.openalliance.ad.annotations.b
    public String V() {
        return this.V;
    }

    public void V(int i10) {
        this.I = i10;
    }

    public void V(String str) {
        this.V = str;
    }

    @com.huawei.openalliance.ad.annotations.b
    public int Z() {
        return this.Z;
    }

    @com.huawei.openalliance.ad.annotations.b
    public String a() {
        return this.f13465a;
    }

    @com.huawei.openalliance.ad.annotations.b
    public boolean b() {
        return this.f13467c;
    }

    public int c() {
        return this.f13468d;
    }

    @com.huawei.openalliance.ad.annotations.b
    public int d() {
        return this.f13469e;
    }

    @com.huawei.openalliance.ad.annotations.b
    public int e() {
        return this.f13470f;
    }

    @com.huawei.openalliance.ad.annotations.b
    public int f() {
        return this.C;
    }

    @com.huawei.openalliance.ad.annotations.b
    public Float g() {
        return this.f13471g;
    }

    public boolean h() {
        return this.f13473i;
    }

    public boolean i() {
        return this.f13472h;
    }

    public float j() {
        return this.j;
    }
}
