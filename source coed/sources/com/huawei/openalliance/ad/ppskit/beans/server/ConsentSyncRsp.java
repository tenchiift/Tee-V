package com.huawei.openalliance.ad.ppskit.beans.server;

import com.huawei.openalliance.ad.ppskit.beans.base.RspBean;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ConsentSyncRsp extends RspBean {
    private List<String> adProviderIds;
    private int consentStatus;
    private int retcode;
    private Long timestamp;

    public int a() {
        return this.retcode;
    }

    public void a(int i10) {
        this.retcode = i10;
    }

    public void a(Long l10) {
        this.timestamp = l10;
    }

    public void a(List<String> list) {
        this.adProviderIds = list;
    }

    public Long b() {
        return this.timestamp;
    }

    public void b(int i10) {
        this.consentStatus = i10;
    }

    public List<String> c() {
        return this.adProviderIds;
    }

    public int d() {
        return this.consentStatus;
    }
}
