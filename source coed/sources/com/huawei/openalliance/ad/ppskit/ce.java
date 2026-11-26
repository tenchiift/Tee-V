package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;

/* JADX INFO: loaded from: classes3.dex */
public class ce extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f14071b = "CmdGetNormalSplashAd";

    public ce() {
        super(ez.aA);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        int iIntValue = de.f(str3).intValue();
        ContentRecord contentRecordA = ic.a(str);
        String str4 = "";
        String strB = contentRecordA != null ? bq.b(AdContentData.a(context, contentRecordA)) : "";
        hq hqVar = new hq(context);
        if ((2 == iIntValue || 3 == iIntValue) && hqVar.a(str)) {
            lw.c(f14071b, "getSpare isTriggerDisturb, ignore");
        } else {
            str4 = strB;
        }
        bk.a(dVar, this.f14037a, 200, str4);
        ic.a(str, null);
    }
}
