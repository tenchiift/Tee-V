package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.activity.SafeIntent;
import com.huawei.openalliance.ad.ppskit.activity.TransparencyStatementActivity;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class ct extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15235b = "CmdOpenTransparencyPage";

    public ct() {
        super("openTransparencyPage");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        String str4;
        lw.b(f15235b, "call from: %s ", str);
        if (TextUtils.isEmpty(str)) {
            str4 = "unknown caller pkg";
        } else {
            Map<String, String> mapA = bq.a(str3);
            if (!bv.a(mapA)) {
                SafeIntent safeIntent = new SafeIntent(new Intent(context, (Class<?>) TransparencyStatementActivity.class));
                safeIntent.addFlags(268435456);
                safeIntent.putExtra("caller_package_name", str);
                for (Map.Entry<String, String> entry : mapA.entrySet()) {
                    safeIntent.putExtra(entry.getKey(), entry.getValue());
                }
                context.startActivity(safeIntent);
                return;
            }
            str4 = "parse param error";
        }
        lw.c(f15235b, str4);
    }
}
