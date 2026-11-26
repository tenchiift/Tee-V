package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class gg extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15732b = "CmdReportInstallPermission";

    public gg() {
        super(ez.aP);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        boolean z10 = Boolean.parseBoolean(new JSONObject(str3).getString("has_install_permission"));
        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
        lw.b(f15732b, " CmdReportInstallPermission hasPermission:%s", Boolean.valueOf(z10));
        klVarA.f(str, z10);
        bk.a(dVar, this.f14037a, 200, "");
    }
}
