package com.huawei.openalliance.ad.ppskit.inter.data;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.annotations.OuterVisible;
import com.huawei.openalliance.ad.ppskit.utils.dr;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class VideoInfo implements Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final long f16183a = 30414300;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f16184b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f16185c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f16186d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f16187e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f16188f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f16189g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private String f16190h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f16191i;
    private String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private int f16192k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private String f16193l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f16194m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private boolean f16195n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f16196o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private boolean f16197p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private int f16198q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private int f16199r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private int f16200s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private Float f16201t;
    private boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private boolean f16202v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private float f16203w;

    @OuterVisible
    public VideoInfo() {
        this.f16188f = "y";
        this.f16190h = "n";
        this.f16191i = 200;
        this.f16192k = 0;
        this.f16193l = "n";
        this.f16194m = 1;
        this.f16196o = true;
        this.f16197p = false;
        this.f16198q = 100;
        this.f16199r = 90;
        this.f16200s = 0;
        this.u = true;
        this.f16202v = false;
    }

    public VideoInfo(com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo videoInfo) {
        this.f16188f = "y";
        this.f16190h = "n";
        this.f16191i = 200;
        this.f16192k = 0;
        this.f16193l = "n";
        this.f16194m = 1;
        this.f16196o = true;
        this.f16197p = false;
        this.f16198q = 100;
        this.f16199r = 90;
        this.f16200s = 0;
        this.u = true;
        this.f16202v = false;
        if (videoInfo != null) {
            this.f16184b = videoInfo.a();
            this.f16185c = videoInfo.a();
            this.f16186d = videoInfo.c();
            this.f16187e = videoInfo.d();
            if (TextUtils.equals(videoInfo.e(), "y") || TextUtils.equals(videoInfo.e(), "a")) {
                this.f16188f = "y";
            } else {
                this.f16188f = "n";
            }
            this.f16190h = videoInfo.f();
            this.f16191i = videoInfo.g();
            this.j = videoInfo.h();
            this.f16194m = videoInfo.i();
            this.f16193l = this.f16190h;
            this.f16195n = videoInfo.j() == 0;
            if (videoInfo.k() != null) {
                this.f16198q = videoInfo.k().intValue();
            }
            if (videoInfo.l() != null) {
                this.f16199r = videoInfo.l().intValue();
            }
            h(videoInfo.m());
            if (TextUtils.equals(videoInfo.e(), "a")) {
                this.f16189g = 1;
            } else {
                this.f16189g = 0;
            }
            a(videoInfo.n());
            this.u = "y".equalsIgnoreCase(videoInfo.o());
            a(videoInfo.p());
        }
    }

    public int a() {
        return 209715200;
    }

    public void a(float f10) {
        this.f16203w = f10;
    }

    public void a(int i10) {
        this.f16186d = i10;
    }

    public void a(Float f10) {
        Float fValueOf;
        if (f10 == null) {
            fValueOf = null;
        } else {
            if (f10.floatValue() > 0.0f) {
                this.f16201t = f10;
                return;
            }
            fValueOf = Float.valueOf(1.7777778f);
        }
        this.f16201t = fValueOf;
    }

    public void a(String str) {
        this.f16184b = str;
    }

    public void a(boolean z10) {
        this.f16195n = z10;
    }

    public boolean a(Context context) {
        int i10 = this.f16194m;
        if (2 == i10 || this.f16202v) {
            return true;
        }
        return 1 == i10 && dr.a(context, this.f16184b, (long) a());
    }

    public int b() {
        return this.f16192k;
    }

    public void b(int i10) {
        this.f16187e = i10;
    }

    public void b(String str) {
        this.f16188f = str;
    }

    public void b(boolean z10) {
        this.f16196o = z10;
    }

    public boolean b(Context context) {
        int i10 = this.f16194m;
        if (2 == i10 || this.f16202v) {
            return true;
        }
        if (1 == i10 && dr.a(context, this.f16184b, a())) {
            return !this.f16195n || dr.a(context, this.f16184b, this.j);
        }
        return false;
    }

    public void c(int i10) {
        this.f16191i = i10;
    }

    public void c(String str) {
        this.f16190h = str;
    }

    public void c(boolean z10) {
        this.f16197p = z10;
    }

    public boolean c() {
        return this.f16196o;
    }

    public void d(int i10) {
        this.f16194m = i10;
    }

    public void d(String str) {
        this.j = str;
    }

    public void d(boolean z10) {
        this.u = z10;
    }

    public boolean d() {
        return this.u;
    }

    public void e(int i10) {
        this.f16192k = i10;
    }

    public void e(String str) {
        this.f16193l = str;
    }

    public void e(boolean z10) {
        this.f16202v = z10;
    }

    public boolean e() {
        return this.f16202v;
    }

    public float f() {
        return this.f16203w;
    }

    public void f(int i10) {
        this.f16198q = i10;
    }

    public String g() {
        return this.f16185c;
    }

    public void g(int i10) {
        this.f16199r = i10;
    }

    @OuterVisible
    public int getAutoPlayAreaRatio() {
        return this.f16198q;
    }

    @OuterVisible
    public int getAutoPlayNetwork() {
        return this.f16189g;
    }

    @OuterVisible
    public int getAutoStopPlayAreaRatio() {
        return this.f16199r;
    }

    @OuterVisible
    public int getDownloadNetwork() {
        return this.f16200s;
    }

    @OuterVisible
    public String getSha256() {
        return this.j;
    }

    @OuterVisible
    public String getSoundSwitch() {
        return this.f16193l;
    }

    @OuterVisible
    public int getTimeBeforeVideoAutoPlay() {
        return this.f16191i;
    }

    @OuterVisible
    public String getVideoAutoPlay() {
        return this.f16188f;
    }

    @OuterVisible
    public String getVideoAutoPlayWithSound() {
        return this.f16190h;
    }

    @OuterVisible
    public String getVideoDownloadUrl() {
        return this.f16184b;
    }

    @OuterVisible
    public int getVideoDuration() {
        return this.f16186d;
    }

    @OuterVisible
    public int getVideoFileSize() {
        return this.f16187e;
    }

    @OuterVisible
    public int getVideoPlayMode() {
        return this.f16194m;
    }

    @OuterVisible
    public Float getVideoRatio() {
        return this.f16201t;
    }

    public void h(int i10) {
        if (i10 == 1) {
            this.f16200s = 1;
        } else {
            this.f16200s = 0;
        }
    }

    public void i(int i10) {
        this.f16189g = i10;
    }

    @OuterVisible
    public boolean isBackFromFullScreen() {
        return this.f16197p;
    }

    @OuterVisible
    public boolean isCheckSha256() {
        return this.f16195n;
    }
}
