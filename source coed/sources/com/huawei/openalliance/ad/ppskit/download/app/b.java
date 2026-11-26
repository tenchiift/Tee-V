package com.huawei.openalliance.ad.ppskit.download.app;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;

/* JADX INFO: loaded from: classes3.dex */
public class b extends h {
    @Override // com.huawei.openalliance.ad.ppskit.download.app.h
    public boolean a(Context context, AppInfo appInfo, String str) {
        return com.huawei.openalliance.ad.ppskit.utils.n.b(context, str, appInfo.getIntentUri());
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.app.h
    public boolean a(Context context, String str) {
        return com.huawei.openalliance.ad.ppskit.utils.n.k(context, str);
    }
}
