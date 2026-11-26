package com.huawei.openalliance.ad.ppskit.beans.server;

import com.huawei.openalliance.ad.ppskit.annotations.a;
import com.huawei.openalliance.ad.ppskit.beans.base.RspBean;

/* JADX INFO: loaded from: classes3.dex */
public class OaidPortraitRsp extends RspBean {
    private String errorMessage;

    @a
    private String portraitInfos;
    private Integer retcode;

    public Integer a() {
        return this.retcode;
    }

    public void a(Integer num) {
        this.retcode = num;
    }

    public void a(String str) {
        this.portraitInfos = str;
    }

    public String b() {
        return this.portraitInfos;
    }

    public void b(String str) {
        this.errorMessage = str;
    }

    public String c() {
        return this.errorMessage;
    }
}
