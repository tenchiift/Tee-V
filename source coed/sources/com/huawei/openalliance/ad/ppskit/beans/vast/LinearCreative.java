package com.huawei.openalliance.ad.ppskit.beans.vast;

import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class LinearCreative {
    private int duration;
    private List<VastIcon> icons;
    private List<VastMediaFile> mediaFiles;
    private Map<String, List<Tracking>> trackingEvents;
    private VideoClicks videoClicks;

    public int a() {
        return this.duration;
    }

    public void a(int i10) {
        this.duration = i10;
    }

    public void a(VideoClicks videoClicks) {
        this.videoClicks = videoClicks;
    }

    public void a(List<VastMediaFile> list) {
        this.mediaFiles = list;
    }

    public void a(Map<String, List<Tracking>> map) {
        this.trackingEvents = map;
    }

    public List<VastMediaFile> b() {
        return this.mediaFiles;
    }

    public void b(List<VastIcon> list) {
        this.icons = list;
    }

    public Map<String, List<Tracking>> c() {
        return this.trackingEvents;
    }

    public List<VastIcon> d() {
        return this.icons;
    }

    public VideoClicks e() {
        return this.videoClicks;
    }
}
