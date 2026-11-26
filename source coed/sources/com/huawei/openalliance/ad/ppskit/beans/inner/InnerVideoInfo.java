package com.huawei.openalliance.ad.ppskit.beans.inner;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class InnerVideoInfo implements Serializable {
    private static final long serialVersionUID = 30414300;
    private int autoPlayAreaRatio;
    private int autoPlayNetwork;
    private int autoStopPlayAreaRatio;
    private boolean backFromFullScreen;
    private boolean checkSha256;
    private boolean directReturnVideoAd;
    private int downloadNetwork;
    private boolean needContinueAutoPlay;
    private int playProgress;
    private String sha256;
    private boolean showSoundIcon;
    private String soundSwitch;
    private int timeBeforeVideoAutoPlay;
    private String videoAutoPlay;
    private String videoAutoPlayWithSound;
    private String videoDownloadUrl;
    private int videoDuration;
    private int videoFileSize;
    private int videoPlayMode;
    private Float videoRatio;

    public InnerVideoInfo() {
        this.videoAutoPlay = "y";
        this.videoAutoPlayWithSound = "n";
        this.timeBeforeVideoAutoPlay = 200;
        this.playProgress = 0;
        this.soundSwitch = "n";
        this.videoPlayMode = 1;
        this.needContinueAutoPlay = true;
        this.backFromFullScreen = false;
        this.autoPlayAreaRatio = 100;
        this.autoStopPlayAreaRatio = 90;
        this.downloadNetwork = 0;
        this.showSoundIcon = true;
        this.directReturnVideoAd = false;
    }

    public InnerVideoInfo(VideoInfo videoInfo) {
        this.videoAutoPlay = "y";
        this.videoAutoPlayWithSound = "n";
        this.timeBeforeVideoAutoPlay = 200;
        this.playProgress = 0;
        this.soundSwitch = "n";
        this.videoPlayMode = 1;
        this.needContinueAutoPlay = true;
        this.backFromFullScreen = false;
        this.autoPlayAreaRatio = 100;
        this.autoStopPlayAreaRatio = 90;
        this.downloadNetwork = 0;
        this.showSoundIcon = true;
        this.directReturnVideoAd = false;
        if (videoInfo != null) {
            this.videoDownloadUrl = videoInfo.a();
            this.videoDuration = videoInfo.c();
            this.videoFileSize = videoInfo.d();
            if (TextUtils.equals(videoInfo.e(), "y") || TextUtils.equals(videoInfo.e(), "a")) {
                this.videoAutoPlay = "y";
            } else {
                this.videoAutoPlay = "n";
            }
            this.videoAutoPlayWithSound = videoInfo.f();
            this.timeBeforeVideoAutoPlay = videoInfo.g();
            this.sha256 = videoInfo.h();
            this.videoPlayMode = videoInfo.i();
            this.soundSwitch = this.videoAutoPlayWithSound;
            this.checkSha256 = videoInfo.j() == 0;
            if (videoInfo.k() != null) {
                this.autoPlayAreaRatio = videoInfo.k().intValue();
            }
            if (videoInfo.l() != null) {
                this.autoStopPlayAreaRatio = videoInfo.l().intValue();
            }
            h(videoInfo.m());
            if (TextUtils.equals(videoInfo.e(), "a")) {
                this.autoPlayNetwork = 1;
            } else {
                this.autoPlayNetwork = 0;
            }
            a(videoInfo.n());
            this.showSoundIcon = "y".equalsIgnoreCase(videoInfo.o());
        }
    }

    public int a() {
        return 209715200;
    }

    public void a(int i10) {
        this.videoDuration = i10;
    }

    public void a(Float f10) {
        Float fValueOf;
        if (f10 == null) {
            fValueOf = null;
        } else {
            if (f10.floatValue() > 0.0f) {
                this.videoRatio = f10;
                return;
            }
            fValueOf = Float.valueOf(1.7777778f);
        }
        this.videoRatio = fValueOf;
    }

    public void a(String str) {
        this.videoDownloadUrl = str;
    }

    public void a(boolean z10) {
        this.checkSha256 = z10;
    }

    public String b() {
        return this.videoDownloadUrl;
    }

    public void b(int i10) {
        this.videoFileSize = i10;
    }

    public void b(String str) {
        this.videoAutoPlay = str;
    }

    public void b(boolean z10) {
        this.needContinueAutoPlay = z10;
    }

    public int c() {
        return this.videoDuration;
    }

    public void c(int i10) {
        this.timeBeforeVideoAutoPlay = i10;
    }

    public void c(String str) {
        this.videoAutoPlayWithSound = str;
    }

    public void c(boolean z10) {
        this.backFromFullScreen = z10;
    }

    public int d() {
        return this.videoFileSize;
    }

    public void d(int i10) {
        this.videoPlayMode = i10;
    }

    public void d(String str) {
        this.sha256 = str;
    }

    public void d(boolean z10) {
        this.showSoundIcon = z10;
    }

    public String e() {
        return this.videoAutoPlay;
    }

    public void e(int i10) {
        this.playProgress = i10;
    }

    public void e(String str) {
        this.soundSwitch = str;
    }

    public void e(boolean z10) {
        this.directReturnVideoAd = z10;
    }

    public String f() {
        return this.videoAutoPlayWithSound;
    }

    public void f(int i10) {
        this.autoPlayAreaRatio = i10;
    }

    public int g() {
        return this.timeBeforeVideoAutoPlay;
    }

    public void g(int i10) {
        this.autoStopPlayAreaRatio = i10;
    }

    public String h() {
        return this.sha256;
    }

    public void h(int i10) {
        if (i10 == 1) {
            this.downloadNetwork = 1;
        } else {
            this.downloadNetwork = 0;
        }
    }

    public int i() {
        return this.videoPlayMode;
    }

    public void i(int i10) {
        this.autoPlayNetwork = i10;
    }

    public int j() {
        return this.playProgress;
    }

    public String k() {
        return this.soundSwitch;
    }

    public boolean l() {
        return this.checkSha256;
    }

    public boolean m() {
        return this.needContinueAutoPlay;
    }

    public boolean n() {
        return this.backFromFullScreen;
    }

    public int o() {
        return this.autoPlayAreaRatio;
    }

    public int p() {
        return this.autoStopPlayAreaRatio;
    }

    public int q() {
        return this.downloadNetwork;
    }

    public int r() {
        return this.autoPlayNetwork;
    }

    public Float s() {
        return this.videoRatio;
    }

    public boolean t() {
        return this.showSoundIcon;
    }
}
