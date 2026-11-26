package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.de;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class by extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f14069b = "CmdDelContentById";

    public by() {
        super("delContentById");
    }

    private void a(Context context, String str, String str2, String str3, String str4) {
        com.huawei.openalliance.ad.ppskit.handlers.n.b(context).a(str, str2, str3, str4, "delete content from sdk");
    }

    private void b(Context context, String str, String str2, String str3) {
        ContentRecord contentRecordA = r.a(context, str, str2, str3);
        if (contentRecordA == null) {
            lw.d(f14069b, "fail to delete content, content is null");
            return;
        }
        String strV = contentRecordA.v();
        if (!de.a(strV)) {
            com.huawei.openalliance.ad.ppskit.utils.ao.a(context, strV);
        }
        com.huawei.openalliance.ad.ppskit.handlers.m.a(context).b(contentRecordA.ac(), contentRecordA.h(), contentRecordA.g(), "delete content from sdk");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        String str4;
        String str5;
        String str6;
        String str7;
        int iOptInt;
        lw.b(f14069b, "CmdDelContentById, callerPkgName: %s, contentId: %s", str, str3);
        if (de.a(str3)) {
            return;
        }
        String strOptString = null;
        try {
            JSONObject jSONObject = new JSONObject(str3);
            String strOptString2 = jSONObject.optString("content_id");
            String strOptString3 = jSONObject.optString("templateId");
            try {
                strOptString = jSONObject.optString("slotid");
                iOptInt = jSONObject.optInt("apiVer");
                str7 = strOptString;
                str6 = strOptString2;
                str5 = strOptString3;
            } catch (Throwable unused) {
                str4 = strOptString;
                strOptString = strOptString3;
                lw.b(f14069b, "not json");
                str5 = strOptString;
                str6 = str3;
                str7 = str4;
                iOptInt = -1;
            }
        } catch (Throwable unused2) {
            str4 = null;
        }
        if (3 == iOptInt) {
            a(context, str, str6, str5, str7);
        } else {
            b(context, str, str6, str7);
        }
    }
}
