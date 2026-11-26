package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class gf extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15731b = "CmdReportFullScreenNotify";

    public gf() {
        super(ez.aI);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) throws JSONException {
        JSONObject jSONObject = new JSONObject(str3);
        String string = jSONObject.getString("full_screen_notify");
        int iOptInt = jSONObject.optInt("activate_style", 0);
        boolean z10 = Boolean.parseBoolean(string);
        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
        String strOptString = jSONObject.optString("param_key", "full_screen_notify");
        lw.b(f15731b, " CmdReportFullScreenNotify showFlag:%s, showStlye: %s, paramKey: %s", string, Integer.valueOf(iOptInt), strOptString);
        if (strOptString.equalsIgnoreCase("full_screen_notify")) {
            klVarA.e(str, z10);
        } else if (strOptString.equalsIgnoreCase("activate_style")) {
            klVarA.k(str, iOptInt);
        }
        bk.a(dVar, this.f14037a, 200, "");
    }
}
