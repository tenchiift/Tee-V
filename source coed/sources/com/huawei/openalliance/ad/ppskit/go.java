package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class go extends gb {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15741b = "SettingAutoOpenCmd";

    public go() {
        super(ez.S);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public String a(Context context, String str, String str2, String str3) throws JSONException {
        com.huawei.openalliance.ad.ppskit.download.app.g.a(context).a(new JSONObject(str3).getBoolean(com.huawei.openalliance.ad.ppskit.constant.di.aR));
        return null;
    }
}
