package com.huawei.openalliance.ad.ppskit.beans.server;

import com.huawei.openalliance.ad.ppskit.beans.base.RspBean;

/* JADX INFO: loaded from: classes3.dex */
public class InstallAuthRsp extends RspBean {
    private int channelInfoSaveLimit;
    private int popupBeforeInstall = 0;
    private String reason;
    private int retcode;

    public int a() {
        return this.retcode;
    }

    public void a(int i10) {
        this.retcode = i10;
    }

    public void a(String str) {
        this.reason = str;
    }

    public String b() {
        return this.reason;
    }

    public void b(int i10) {
        this.popupBeforeInstall = i10;
    }

    public int c() {
        return this.popupBeforeInstall;
    }

    public void c(int i10) {
        this.channelInfoSaveLimit = i10;
    }

    public int d() {
        return this.channelInfoSaveLimit;
    }
}
