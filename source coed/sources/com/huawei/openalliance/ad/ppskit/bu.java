package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.provider.a;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class bu extends bk {
    public bu() {
        super("checkCachedVideo");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        String strC = im.a(context, com.huawei.openalliance.ad.ppskit.constant.aw.hr).c(context, ip.b(new JSONObject(str3).optString("video_download_url")));
        String strA = com.huawei.openalliance.ad.ppskit.utils.ao.b(context, strC) ? a.b.a(context, strC) : "";
        lw.a("CmdCheckCachedVideo", "local video file path: %s, content path: %s", strC, strA);
        if (TextUtils.isEmpty(strA)) {
            bk.a(dVar, this.f14037a, -1, "");
        } else {
            bk.a(dVar, this.f14037a, 200, strA);
        }
    }
}
