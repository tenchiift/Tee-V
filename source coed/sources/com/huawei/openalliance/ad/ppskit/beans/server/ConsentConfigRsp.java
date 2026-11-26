package com.huawei.openalliance.ad.ppskit.beans.server;

import com.huawei.openalliance.ad.ppskit.beans.base.RspBean;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdProvider;
import com.huawei.openalliance.ad.ppskit.constant.dp;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ConsentConfigRsp extends RspBean {
    private List<AdProvider> companies;
    private int retcode = -1;
    private int isNeedConsent = dp.NEED_CONSENT.a();

    public int a() {
        return this.retcode;
    }

    public void a(int i10) {
        this.retcode = i10;
    }

    public void a(List<AdProvider> list) {
        this.companies = list;
    }

    public int b() {
        return this.isNeedConsent;
    }

    public void b(int i10) {
        this.isNeedConsent = i10;
    }

    public List<AdProvider> c() {
        return this.companies;
    }
}
