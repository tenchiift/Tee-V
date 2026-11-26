package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.provider.InnerApiProvider;
import com.huawei.openalliance.ad.ppskit.utils.de;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class dg extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15251b = "CmdQueryContentPath";

    public dg() {
        super("queryContentPath");
    }

    private String a(Context context, String str) {
        lw.b(f15251b, "paramContent %s", de.b(str));
        String str2 = com.huawei.openalliance.ad.ppskit.constant.aw.ht;
        try {
            JSONObject jSONObject = new JSONObject(str);
            String strOptString = jSONObject.optString("url");
            if (jSONObject.optInt("apiVer", 3) != 3) {
                str2 = com.huawei.openalliance.ad.ppskit.constant.aw.hr;
            }
            str = strOptString;
        } catch (Throwable unused) {
        }
        if (!de.a(str)) {
            ip ipVarA = im.a(context, str2);
            String strC = ipVarA.c(context, ipVarA.d(context, str));
            if (com.huawei.openalliance.ad.ppskit.utils.ao.c(strC)) {
                lw.b(f15251b, "change path to content");
                return InnerApiProvider.a(context, strC, str2);
            }
        }
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public String a(Context context, String str, String str2, String str3) {
        return a(context, str3);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        bk.a(dVar, this.f14037a, 200, a(context, str3));
    }
}
