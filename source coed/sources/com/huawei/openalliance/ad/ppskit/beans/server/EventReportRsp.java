package com.huawei.openalliance.ad.ppskit.beans.server;

import com.huawei.openalliance.ad.ppskit.beans.base.RspBean;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdEventResult;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdEventResultV2;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class EventReportRsp extends RspBean {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private List<AdEventResultV2> f14022e;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private Integer f14023r;
    private List<AdEventResult> result;

    public List<AdEventResult> a() {
        return this.result;
    }

    public void a(Integer num) {
        this.f14023r = num;
    }

    public void a(List<AdEventResult> list) {
        this.result = list;
    }

    public Integer b() {
        return this.f14023r;
    }

    public void b(List<AdEventResultV2> list) {
        this.f14022e = list;
    }

    public List<AdEventResultV2> c() {
        return this.f14022e;
    }
}
