package com.huawei.openalliance.ad.ppskit.beans.server;

import com.huawei.openalliance.ad.ppskit.beans.base.RspBean;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Permission;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class PermissionRsp extends RspBean {
    private List<Permission> permissions;
    private int retcode = -1;

    public int a() {
        return this.retcode;
    }

    public void a(int i10) {
        this.retcode = i10;
    }

    public void a(List<Permission> list) {
        this.permissions = list;
    }

    public List<Permission> b() {
        return this.permissions;
    }
}
