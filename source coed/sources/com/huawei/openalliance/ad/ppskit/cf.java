package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.provider.InnerApiProvider;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes3.dex */
public class cf extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f14072b = "CmdGetSpareSplashAd";

    public cf() {
        super(ez.ax);
    }

    private void a(final AdContentData adContentData, final Context context, final String str) {
        ContentRecord contentRecord;
        if (!de.i(adContentData.u()) || (contentRecord = (ContentRecord) com.huawei.openalliance.ad.ppskit.utils.dg.b(new Callable<ContentRecord>() { // from class: com.huawei.openalliance.ad.ppskit.cf.1
            @Override // java.util.concurrent.Callable
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public ContentRecord call() {
                return com.huawei.openalliance.ad.ppskit.handlers.m.a(context).a(str, adContentData.i(), adContentData.h());
            }
        })) == null) {
            return;
        }
        adContentData.j(InnerApiProvider.a(context, contentRecord.v()));
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        String strB;
        int iIntValue = de.f(str3).intValue();
        lw.b(f14072b, ez.ax);
        ContentRecord contentRecordB = ic.b(str);
        String str4 = "";
        if (contentRecordB != null) {
            AdContentData adContentDataA = AdContentData.a(context, contentRecordB);
            if (adContentDataA != null) {
                a(adContentDataA, context, str);
            }
            strB = bq.b(adContentDataA);
        } else {
            strB = "";
        }
        hq hqVar = new hq(context);
        if ((2 == iIntValue || 3 == iIntValue) && hqVar.a(str)) {
            lw.c(f14072b, "getSpare isTriggerDisturb, ignore");
        } else {
            str4 = strB;
        }
        bk.a(dVar, this.f14037a, 200, str4);
    }
}
