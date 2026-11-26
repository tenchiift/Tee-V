package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class cn extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f14083b = "CmdQueryActivity";

    public cn() {
        super(ez.au);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public String a(Context context, String str, String str2, String str3) {
        try {
            JSONObject jSONObject = new JSONObject(str3);
            ContentRecord contentRecordA = r.a(context, str, jSONObject.getString("content_id"), jSONObject);
            if (contentRecordA != null) {
                AppInfo appInfoP = contentRecordA.P();
                return String.valueOf(com.huawei.openalliance.ad.ppskit.utils.n.k(context, appInfoP == null ? null : appInfoP.getPackageName()));
            }
            if (lw.a()) {
                lw.a(f14083b, "content record is empty");
            }
            return String.valueOf(false);
        } catch (Throwable th2) {
            lw.c(f14083b, "openApp err, ".concat(th2.getClass().getSimpleName()));
            return String.valueOf(false);
        }
    }
}
