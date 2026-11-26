package com.huawei.openalliance.ad.ppskit.beans.metadata;

import com.huawei.openalliance.ad.ppskit.annotations.a;
import com.huawei.openalliance.ad.ppskit.annotations.h;
import com.huawei.openalliance.ad.ppskit.constant.NetworkTypeForControl;
import com.huawei.openalliance.ad.ppskit.constant.ShowFlag;
import com.huawei.openalliance.ad.ppskit.constant.VideoPlayFlag;
import com.huawei.openalliance.ad.ppskit.constant.VideoShowMode;
import com.huawei.openalliance.ad.ppskit.constant.VideoSoundFlag;

/* JADX INFO: loaded from: classes3.dex */
public class VideoInfo {

    @h(e = {1, 100}, f = 100)
    private Integer autoPlayAreaRatio;

    @h(e = {0, 99}, f = 90)
    private Integer autoStopPlayAreaRatio;
    private int checkSha256Flag;

    @a
    private String originalDownloadUrl;
    private String sha256;
    private float splashSwitchTime;

    @a
    private String videoDownloadUrl;
    private int videoDuration;
    private int videoFileSize;
    private Float videoRatio;

    @h(b = VideoPlayFlag.class, d = "y")
    private String videoAutoPlayOnWifi = "y";

    @h(b = VideoSoundFlag.class, d = "n")
    private String videoAutoPlayWithSound = "n";
    private int timeBeforeVideoAutoPlay = 200;

    @h(b = VideoShowMode.class, c = 1)
    private int videoPlayMode = 1;

    @h(b = NetworkTypeForControl.class, c = 0)
    private int downloadNetwork = 0;

    @h(b = ShowFlag.class, d = "y")
    private String showSoundIcon = "y";

    public String a() {
        return this.videoDownloadUrl;
    }

    public void a(float f10) {
        this.splashSwitchTime = f10;
    }

    public void a(int i10) {
        this.videoDuration = i10;
    }

    public void a(Float f10) {
        this.videoRatio = f10;
    }

    public void a(Integer num) {
        this.autoPlayAreaRatio = num;
    }

    public void a(String str) {
        this.videoDownloadUrl = str;
    }

    public String b() {
        return this.originalDownloadUrl;
    }

    public void b(int i10) {
        this.videoFileSize = i10;
    }

    public void b(Integer num) {
        this.autoStopPlayAreaRatio = num;
    }

    public void b(String str) {
        this.originalDownloadUrl = str;
    }

    public int c() {
        return this.videoDuration;
    }

    public void c(int i10) {
        this.timeBeforeVideoAutoPlay = i10;
    }

    public void c(String str) {
        this.videoAutoPlayOnWifi = str;
    }

    public int d() {
        return this.videoFileSize;
    }

    public void d(int i10) {
        this.videoPlayMode = i10;
    }

    public void d(String str) {
        this.videoAutoPlayWithSound = str;
    }

    public String e() {
        return this.videoAutoPlayOnWifi;
    }

    public void e(int i10) {
        this.checkSha256Flag = i10;
    }

    public void e(String str) {
        this.sha256 = str;
    }

    public String f() {
        return this.videoAutoPlayWithSound;
    }

    public void f(int i10) {
        this.downloadNetwork = i10;
    }

    public void f(String str) {
        this.showSoundIcon = str;
    }

    public int g() {
        return this.timeBeforeVideoAutoPlay;
    }

    public String h() {
        return this.sha256;
    }

    public int i() {
        return this.videoPlayMode;
    }

    public int j() {
        return this.checkSha256Flag;
    }

    public Integer k() {
        return this.autoPlayAreaRatio;
    }

    public Integer l() {
        return this.autoStopPlayAreaRatio;
    }

    public int m() {
        return this.downloadNetwork;
    }

    public Float n() {
        return this.videoRatio;
    }

    public String o() {
        return this.showSoundIcon;
    }

    public float p() {
        return this.splashSwitchTime;
    }
}
