package com.huawei.openalliance.ad.ppskit.db.bean;

import com.huawei.openalliance.ad.ppskit.annotations.e;

/* JADX INFO: loaded from: classes3.dex */
public class EventMonitorRecord extends a {
    public static final String ADD_TIME = "addTime";
    public static final String AD_TYPE = "adType";
    public static final String EVENT_ID = "eventId";

    @e
    private String _id;
    private int adType = -1;
    private long addTime;
    private String eventId;

    public String a() {
        return this._id;
    }

    public void a(int i10) {
        this.adType = i10;
    }

    public void a(long j) {
        this.addTime = j;
    }

    public void a(String str) {
        this._id = str;
    }

    public int b() {
        return this.adType;
    }

    public void b(String str) {
        this.eventId = str;
    }

    public long c() {
        return this.addTime;
    }

    public String d() {
        return this.eventId;
    }
}
