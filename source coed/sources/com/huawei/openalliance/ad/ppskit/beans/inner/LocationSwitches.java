package com.huawei.openalliance.ad.ppskit.beans.inner;

/* JADX INFO: loaded from: classes3.dex */
public class LocationSwitches {
    public static final int SWITCH_OFF = 0;
    public static final int SWITCH_ON = 1;
    private int adsLoc;
    private int gpsOn;
    private boolean locationAvailable;

    public int a() {
        return this.adsLoc;
    }

    public void a(int i10) {
        this.adsLoc = i10;
    }

    public void a(boolean z10) {
        this.locationAvailable = z10;
    }

    public int b() {
        return this.gpsOn;
    }

    public void b(int i10) {
        this.gpsOn = i10;
    }

    public boolean c() {
        return this.locationAvailable;
    }
}
