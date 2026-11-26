package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.content.Intent;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.activity.InnerPPSArActivity;

/* JADX INFO: loaded from: classes3.dex */
public class cp extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15232b = "CmdOpenArDetailPageNew";

    public cp() {
        super(ez.ap);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        lw.b(f15232b, "CmdOpenArDetailPage call from " + str);
        try {
            lw.b(f15232b, "content: %s", com.huawei.openalliance.ad.ppskit.utils.dp.a(str3));
            Intent intent = new Intent(context, (Class<?>) InnerPPSArActivity.class);
            intent.putExtra("caller_package_name", str);
            intent.putExtra("add_flag_activity_new_task", true);
            if (com.huawei.openalliance.ad.ppskit.utils.ay.b(context)) {
                intent.addFlags(268468224);
            } else {
                intent.addFlags(268435456);
            }
            intent.putExtra("contentRecord", str3);
            intent.setClipData(com.huawei.openalliance.ad.ppskit.constant.aw.ko);
            context.startActivity(intent);
        } catch (Throwable th2) {
            lw.b(f15232b, "CmdOpenArDetailPage occurs: ".concat(th2.getClass().getSimpleName()));
        }
    }
}
