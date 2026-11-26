package com.huawei.openalliance.ad.ppskit.beans.metadata;

import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class AdTypeEvent {
    private int adType;
    private List<String> eventTypeList;

    public int a() {
        return this.adType;
    }

    public void a(int i10) {
        this.adType = i10;
    }

    public void a(List<String> list) {
        this.eventTypeList = list;
    }

    public List<String> b() {
        return this.eventTypeList;
    }
}
