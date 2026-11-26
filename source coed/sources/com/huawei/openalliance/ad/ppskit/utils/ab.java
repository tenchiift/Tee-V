package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openplatform.abl.log.HiAdLog;
import com.huawei.openplatform.abl.log.LogParams;

/* JADX INFO: loaded from: classes3.dex */
public class ab {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18138a = "CommonLibLogTool";

    public static void a(final Context context) {
        r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ab.1
            @Override // java.lang.Runnable
            public void run() {
                if (TextUtils.isEmpty(db.d(ah.f(context)))) {
                    HiAdLog.w(ab.f18138a, "enable log failed, due to root path is null");
                } else {
                    HiAdLog.init(context, new LogParams().setPriority(4).setModuleName("HiAd.RecEngine").setVersion("HiAd-3.4.66.300").setDisableFileLog(true));
                }
            }
        });
    }
}
