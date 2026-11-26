package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.server.PermissionRsp;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class ea extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15555b = "CmdReqAppPermissions";

    public ea() {
        super("queryAppPermissions");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        lw.a(f15555b, f15555b);
        AppInfo appInfo = (AppInfo) bq.b(str3, AppInfo.class, new Class[0]);
        if (appInfo == null || TextUtils.isEmpty(appInfo.getPackageName())) {
            lw.c(f15555b, "empty request parameters");
        }
        String packageName = appInfo.getPackageName();
        String strX = appInfo.x();
        String strY = appInfo.y();
        PermissionRsp permissionRspA = com.huawei.openalliance.ad.ppskit.handlers.z.a(context).a(appInfo.v(), appInfo.w(), packageName, strX, strY, appInfo.D(), com.huawei.openalliance.ad.ppskit.utils.ah.A(context));
        if (permissionRspA == null || 200 != permissionRspA.a()) {
            bk.a(dVar, this.f14037a, -1, "");
        } else {
            bk.a(dVar, this.f14037a, 200, bq.a(permissionRspA.b()));
        }
    }
}
