package com.huawei.openalliance.ad.ppskit.beans.metadata;

import com.huawei.openalliance.ad.ppskit.annotations.a;
import com.huawei.openalliance.ad.ppskit.annotations.d;
import com.huawei.openalliance.ad.ppskit.annotations.f;
import com.huawei.openalliance.ad.ppskit.beans.inner.LocationSwitches;
import com.huawei.openalliance.ad.ppskit.utils.bw;

/* JADX INFO: loaded from: classes3.dex */
public class Location {
    private int clctSource;
    private Long clctTime;
    private Integer lastfix;

    @d(a = "lat")
    @a
    private Double latitude;

    @f
    private LocationSwitches locationSwitches;

    @d(a = "lon")
    @a
    private Double longitude;

    public Location() {
    }

    public Location(Double d10, Double d11) {
        a(d10);
        b(d11);
    }

    public Location a() {
        Location location = new Location();
        location.longitude = this.longitude;
        location.latitude = this.latitude;
        location.lastfix = this.lastfix;
        location.clctTime = this.clctTime;
        location.clctSource = this.clctSource;
        return location;
    }

    public void a(int i10) {
        this.clctSource = i10;
    }

    public void a(long j) {
        Long l10 = this.clctTime;
        if (l10 == null || l10.longValue() >= j) {
            return;
        }
        this.lastfix = Integer.valueOf(Math.round((j - this.clctTime.longValue()) / 1000.0f));
    }

    public void a(LocationSwitches locationSwitches) {
        this.locationSwitches = locationSwitches;
    }

    public void a(Double d10) {
        this.longitude = bw.a(d10, 4, 4);
    }

    public void a(Integer num) {
        this.lastfix = num;
    }

    public void a(Long l10) {
        this.clctTime = l10;
    }

    public Double b() {
        return this.longitude;
    }

    public void b(Double d10) {
        this.latitude = bw.a(d10, 4, 4);
    }

    public Double c() {
        return this.latitude;
    }

    public Long d() {
        return this.clctTime;
    }

    public int e() {
        return this.clctSource;
    }

    public Integer f() {
        return this.lastfix;
    }

    public LocationSwitches g() {
        return this.locationSwitches;
    }

    public boolean h() {
        return (this.longitude == null || this.latitude == null) ? false : true;
    }
}
