package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
public class ex extends bk {
    public ex() {
        super(ez.f15657k);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        jx jxVarA;
        ContentRecord contentRecordA;
        AdContentData adContentData = (AdContentData) bq.a(str3, AdContentData.class, new Class[0]);
        ArrayList arrayList = new ArrayList();
        arrayList.add("priority");
        arrayList.add(ContentRecord.LAST_SHOW_TIME);
        arrayList.add(ContentRecord.DISPLAY_COUNT);
        if (adContentData.av() == 3) {
            jxVarA = com.huawei.openalliance.ad.ppskit.handlers.n.b(context);
            contentRecordA = jxVarA.a(str, adContentData.i(), adContentData.aw(), adContentData.h());
        } else {
            jxVarA = com.huawei.openalliance.ad.ppskit.handlers.m.a(context);
            contentRecordA = jxVarA.a(str, adContentData.i(), adContentData.h());
        }
        contentRecordA.i(adContentData.x());
        contentRecordA.a(adContentData.l());
        contentRecordA.g(adContentData.s());
        jxVarA.a(contentRecordA, arrayList);
        jxVarA.a(str, contentRecordA.i(), contentRecordA.k());
        b(dVar);
    }
}
