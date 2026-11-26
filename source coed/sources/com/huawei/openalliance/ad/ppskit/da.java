package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class da extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f15239b = 1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15240c = "CmdQueryCacheSplashAd";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f15241d = 33;

    public da() {
        super(ez.j);
    }

    private ContentRecord a(Context context, String str, long j, AdSlotParam adSlotParam) {
        com.huawei.openalliance.ad.ppskit.handlers.m mVarA = com.huawei.openalliance.ad.ppskit.handlers.m.a(context);
        mVarA.c(str);
        return mVarA.a(str, adSlotParam.a().get(0), adSlotParam.b(), j, adSlotParam.n());
    }

    private ContentRecord a(Context context, String str, String str2, int i10, long j, Map<String, Integer> map) {
        lw.b(f15240c, "query CachedContentV3");
        com.huawei.openalliance.ad.ppskit.handlers.n nVarB = com.huawei.openalliance.ad.ppskit.handlers.n.b(context);
        nVarB.c(str);
        List<ContentRecord> listB = nVarB.b(str, str2, i10, j, -1);
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listB)) {
            return null;
        }
        for (ContentRecord contentRecord : listB) {
            if (contentRecord != null && !com.huawei.openalliance.ad.ppskit.handlers.ak.a(context).a(str2, contentRecord.aU(), map)) {
                lw.b(f15240c, "v3 content got");
                return contentRecord;
            }
        }
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public String a(Context context, String str, String str2, String str3) {
        lw.b(f15240c, "call from " + str);
        ho hoVar = new ho(context);
        hoVar.a(new hq(context));
        boolean z10 = com.huawei.openalliance.ad.ppskit.utils.f.k(context) == 1;
        lw.b(f15240c, "readScreenOn: %s", Boolean.valueOf(z10));
        AdContentData adContentDataA = null;
        if (!hoVar.a(str) && !z10) {
            lw.a(f15240c, "query cached content");
            AdSlotParam adSlotParam = (AdSlotParam) bq.a(str3, AdSlotParam.class, new Class[0]);
            if (adSlotParam.n() != 1 && adSlotParam.n() != 18) {
                adSlotParam.e(1);
            }
            int iC = dh.c(str2);
            if (iC == 0) {
                lw.d(f15240c, "query cached content, callerSdkVersion is wrong, please check it!");
                return null;
            }
            if (iC < 33) {
                adSlotParam.a(1);
            }
            long jV = com.huawei.openalliance.ad.ppskit.handlers.af.a(context).v(str);
            ContentRecord contentRecordA = a(context, str, adSlotParam.a().get(0), adSlotParam.b(), jV, adSlotParam.R());
            if (contentRecordA == null) {
                contentRecordA = a(context, str, jV, adSlotParam);
            }
            lw.b(f15240c, "content record " + de.c(contentRecordA));
            adContentDataA = AdContentData.a(context, contentRecordA);
        }
        return bq.a(adContentDataA);
    }
}
