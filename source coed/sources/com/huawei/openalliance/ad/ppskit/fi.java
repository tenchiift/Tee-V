package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.client.ApiStatisticsReq;
import com.huawei.openalliance.ad.ppskit.beans.client.ApiStatisticsRsp;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class fi extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15710b = "CmdReportApiStatistics";

    public fi() {
        super("apistatistics");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        if (de.a(str3)) {
            lw.d(f15710b, "apiStatistics req is empty, please check it!");
            bk.a(dVar, this.f14037a, -1, "");
            return;
        }
        ApiStatisticsReq apiStatisticsReq = (ApiStatisticsReq) bq.b(str3, ApiStatisticsReq.class, new Class[0]);
        if (apiStatisticsReq == null) {
            bk.a(dVar, this.f14037a, -1, "");
            return;
        }
        String strD = com.huawei.openalliance.ad.ppskit.utils.n.d(context, str);
        String strG = apiStatisticsReq.g();
        if (TextUtils.isEmpty(str) || !com.huawei.openalliance.ad.ppskit.constant.ga.a(str, strD) || TextUtils.isEmpty(strG)) {
            lw.a(f15710b, "app set app package name: %s", str);
        } else {
            try {
                String strOptString = new JSONObject(strG).optString(com.huawei.openalliance.ad.ppskit.constant.di.al);
                if (!TextUtils.isEmpty(strOptString)) {
                    str = strOptString;
                }
            } catch (Throwable unused) {
                lw.c(f15710b, "get pkgName failed, params is not valid json");
            }
            lw.a(f15710b, "fast app set app package name: %s", str);
        }
        new ao(context).a(str, str2, apiStatisticsReq);
        ApiStatisticsRsp apiStatisticsRsp = new ApiStatisticsRsp();
        apiStatisticsRsp.a(200);
        bk.a(dVar, this.f14037a, 200, bq.b(apiStatisticsRsp));
    }
}
