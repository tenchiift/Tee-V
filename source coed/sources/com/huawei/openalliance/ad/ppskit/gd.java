package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class gd extends gb {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15726b = "CmdContinueInstall";

    public gd() {
        super(ez.C);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public String a(Context context, String str, String str2, String str3) throws JSONException {
        String string = new JSONObject(str3).getString("package_name");
        lw.a(f15726b, " CmdContinueInstall packageName=%s", string);
        new com.huawei.openalliance.ad.ppskit.download.app.e(context).i(com.huawei.openalliance.ad.ppskit.download.app.g.a(context).a(string));
        return null;
    }
}
