package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.EncryptionField;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class cx extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15238b = "CmdQueryAdContentData";

    public cx() {
        super("queryAdContentData");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        JSONObject jSONObject = new JSONObject(str3);
        String strOptString = jSONObject.optString("content_id");
        String strOptString2 = jSONObject.optString("unique_id");
        boolean zOptBoolean = jSONObject.optBoolean("is_verify_url");
        String strOptString3 = jSONObject.optString("h5_url");
        lw.a(f15238b, "query %s ad content data, contentId: %s, uniqueId: %s", str, strOptString, strOptString2);
        if (TextUtils.isEmpty(strOptString)) {
            lw.c(f15238b, "empty request parameters");
            bk.a(dVar, this.f14037a, -1, "");
            return;
        }
        ContentRecord contentRecordA = r.a(context, str, strOptString, jSONObject);
        if (contentRecordA == null) {
            lw.a(f15238b, "contentRecord is null");
            bk.a(dVar, this.f14037a, -1, "");
            return;
        }
        AdContentData adContentDataA = AdContentData.a(context, contentRecordA);
        if (zOptBoolean) {
            EncryptionField<String> encryptionFieldAJ = contentRecordA.aJ();
            adContentDataA.f(de.c(strOptString3, encryptionFieldAJ != null ? encryptionFieldAJ.a(context) : null));
        }
        bk.a(dVar, this.f14037a, 200, bq.a(adContentDataA));
    }
}
