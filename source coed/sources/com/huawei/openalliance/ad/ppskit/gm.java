package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.download.app.AppDownloadTask;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class gm extends gb {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15739b = "QueryDownloadTaskCmd";

    public gm() {
        super(ez.B);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public String a(Context context, String str, String str2, String str3) throws JSONException {
        String string = new JSONObject(str3).getString("content");
        AppInfo appInfo = (AppInfo) bq.a(string, AppInfo.class, new Class[0]);
        lw.a(f15739b, " QueryDownloadTaskCmd content=%s", string);
        AppDownloadTask appDownloadTaskC = com.huawei.openalliance.ad.ppskit.download.app.g.a(context).c(appInfo);
        if (appDownloadTaskC == null || appDownloadTaskC.r()) {
            return null;
        }
        if ((!appDownloadTaskC.af() || appDownloadTaskC.C()) && appDownloadTaskC.m() >= 0) {
            return bq.b(appDownloadTaskC.ao());
        }
        return null;
    }
}
