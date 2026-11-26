package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.app.AppDownloadTask;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class gq extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15745b = "SyncAgProtocolStatusCmd";

    public gq() {
        super(ez.R);
    }

    private void a(final Context context, final AppDownloadTask appDownloadTask, final String str, final String str2, final int i10, final String str3, final String str4) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.gq.1
            @Override // java.lang.Runnable
            public void run() {
                ContentRecord contentRecord;
                String strAn;
                String strT;
                String strV = str;
                String strO = str3;
                AppDownloadTask appDownloadTask2 = appDownloadTask;
                if (appDownloadTask2 != null) {
                    ve veVarR = appDownloadTask2.R();
                    ContentRecord contentRecordA = veVarR != null ? veVarR.a() : null;
                    strV = appDownloadTask.v();
                    strO = appDownloadTask.o();
                    strAn = appDownloadTask.an();
                    contentRecord = contentRecordA;
                    strT = appDownloadTask.T();
                } else {
                    contentRecord = null;
                    strAn = null;
                    strT = null;
                }
                String str5 = strV;
                String str6 = strO;
                ao aoVar = new ao(context);
                aoVar.b(str2);
                aoVar.a(str5, str6, contentRecord, str4, i10, com.huawei.openalliance.ad.ppskit.constant.i.f15139a, strAn, strT);
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public String a(Context context, String str, String str2, String str3) throws JSONException {
        JSONObject jSONObject = new JSONObject(str3);
        int i10 = jSONObject.getInt("ag_protocol_status");
        String strOptString = jSONObject.optString("download_app_package");
        String strOptString2 = jSONObject.optString("ag_action_name");
        lw.b(f15745b, "SyncAgProtocolStatusCmd protocolStatus: %s", Integer.valueOf(i10));
        a(context, com.huawei.openalliance.ad.ppskit.download.app.g.a(context).a(strOptString), str, str2, i10, strOptString, strOptString2);
        com.huawei.openalliance.ad.ppskit.download.app.g.a(context).a(strOptString2, i10, strOptString);
        return null;
    }
}
