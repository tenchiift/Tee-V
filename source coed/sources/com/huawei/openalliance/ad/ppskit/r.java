package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.TemplateData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentTemplateRecord;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class r {
    public static ContentRecord a(Context context, String str, String str2, Intent intent) {
        return a(context, str, str2, intent.getStringExtra("templateId"), intent.getStringExtra("slotid"), intent.getIntExtra("apiVer", -1));
    }

    public static ContentRecord a(Context context, String str, String str2, String str3) {
        boolean zIsEmpty = TextUtils.isEmpty(str3);
        com.huawei.openalliance.ad.ppskit.handlers.m mVarA = com.huawei.openalliance.ad.ppskit.handlers.m.a(context);
        return !zIsEmpty ? mVarA.a(str, str2, str3) : mVarA.a(str, str2);
    }

    public static ContentRecord a(Context context, String str, String str2, String str3, String str4, int i10) {
        return 3 == i10 ? com.huawei.openalliance.ad.ppskit.handlers.n.b(context).a(str, str2, str3, str4) : a(context, str, str2, str4);
    }

    public static ContentRecord a(Context context, String str, String str2, String str3, String str4, boolean z10) {
        ContentRecord contentRecordA = com.huawei.openalliance.ad.ppskit.handlers.n.b(context).a(str, str2, str3, str4);
        if (contentRecordA != null) {
            ContentTemplateRecord contentTemplateRecordA = com.huawei.openalliance.ad.ppskit.handlers.p.a(context).a(str, contentRecordA.h(), contentRecordA.aU());
            if (contentTemplateRecordA == null) {
                return null;
            }
            contentRecordA.l(contentTemplateRecordA.d());
            contentRecordA.a(new TemplateData(contentTemplateRecordA.e(), contentTemplateRecordA.f(), contentTemplateRecordA.g()));
            if (z10) {
                contentRecordA.Q(com.huawei.openalliance.ad.ppskit.handlers.ak.a(context).a(contentRecordA.g(), contentRecordA.aU()));
            }
        }
        return contentRecordA;
    }

    public static ContentRecord a(Context context, String str, String str2, JSONObject jSONObject) {
        return a(context, str, str2, jSONObject.optString("templateId"), jSONObject.optString("slotid"), jSONObject.optInt("apiVer", -1));
    }
}
