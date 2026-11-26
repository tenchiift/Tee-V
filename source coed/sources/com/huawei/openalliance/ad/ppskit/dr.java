package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.client.ConfirmResultReq;
import com.huawei.openalliance.ad.ppskit.beans.client.ConfirmResultRsp;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class dr extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15538b = "CmdReportConfirmResult";

    public dr() {
        super(fc.f15684e);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, final d dVar) {
        if (de.a(str3)) {
            lw.d(f15538b, "confirmResult req is empty, please check it!");
            bk.a(dVar, this.f14037a, -1, "");
            return;
        }
        ConfirmResultReq confirmResultReq = (ConfirmResultReq) bq.b(str3, ConfirmResultReq.class, new Class[0]);
        if (confirmResultReq == null || confirmResultReq.a() == null) {
            bk.a(dVar, this.f14037a, -1, "");
            return;
        }
        aw awVar = new aw(context);
        String strD = com.huawei.openalliance.ad.ppskit.utils.n.d(context, str);
        if (TextUtils.isEmpty(str) || !com.huawei.openalliance.ad.ppskit.constant.ga.a(str, strD)) {
            lw.a(f15538b, "app set app package name: %s", str);
        } else {
            if (confirmResultReq.a().get(0) != null) {
                try {
                    String strOptString = new JSONObject(confirmResultReq.a().get(0).g()).optString(com.huawei.openalliance.ad.ppskit.constant.di.al);
                    if (!TextUtils.isEmpty(strOptString)) {
                        str = strOptString;
                    }
                } catch (JSONException unused) {
                    lw.c(f15538b, "get pkgName failed, params is not valid json");
                }
            }
            lw.a(f15538b, "fast app set app package name: %s", str);
        }
        awVar.a(str, str2, confirmResultReq, new vn() { // from class: com.huawei.openalliance.ad.ppskit.dr.1
            @Override // com.huawei.openalliance.ad.ppskit.vn
            public void a() {
                ConfirmResultRsp confirmResultRsp = new ConfirmResultRsp();
                confirmResultRsp.a(200);
                bk.a(dVar, dr.this.f14037a, 200, bq.b(confirmResultRsp));
            }
        });
    }
}
