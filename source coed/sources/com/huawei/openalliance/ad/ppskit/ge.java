package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.provider.InnerApiProvider;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.sourcefetch.b;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ge extends bk {
    public ge() {
        super("downSourceFetcher");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(final Context context, String str, String str2, String str3, final d dVar) {
        ContentRecord contentRecordA;
        JSONObject jSONObject = new JSONObject(str3);
        String strOptString = jSONObject.optString("content_id");
        String strOptString2 = jSONObject.optString("content");
        String strOptString3 = jSONObject.optString("slotid");
        SourceParam sourceParam = (SourceParam) bq.a(strOptString2, SourceParam.class, new Class[0]);
        if (!TextUtils.isEmpty(strOptString) && (contentRecordA = r.a(context, str, strOptString, strOptString3)) != null) {
            sourceParam.a(contentRecordA);
        }
        sourceParam.a(Long.valueOf(System.currentTimeMillis()));
        if (sourceParam.e() != null) {
            b bVar = new b(context, sourceParam);
            final String strN = TextUtils.isEmpty(sourceParam.n()) ? com.huawei.openalliance.ad.ppskit.constant.aw.hr : sourceParam.n();
            b.a(sourceParam.e(), new b.InterfaceC0162b() { // from class: com.huawei.openalliance.ad.ppskit.ge.1
                @Override // com.huawei.openalliance.ad.ppskit.sourcefetch.b.InterfaceC0162b
                public void a() {
                    bk.a(dVar, ge.this.f14037a, -1, "");
                }

                @Override // com.huawei.openalliance.ad.ppskit.sourcefetch.b.InterfaceC0162b
                public void a(String str4) {
                    bk.a(dVar, ge.this.f14037a, 200, InnerApiProvider.a(context, str4, strN));
                }
            });
            bVar.a();
        }
    }
}
