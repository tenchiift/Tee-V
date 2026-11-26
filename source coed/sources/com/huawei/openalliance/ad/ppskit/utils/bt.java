package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.lx;

/* JADX INFO: loaded from: classes3.dex */
public abstract class bt {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18477a = "LogTool";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18478b = "HiAd";

    public static void a(Context context) {
        a(context, 4);
    }

    public static void a(final Context context, final int i10) {
        if (i10 < 4) {
            i10 = 4;
        }
        r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.bt.1
            @Override // java.lang.Runnable
            public void run() {
                String strD = db.d(ah.f(context));
                if (TextUtils.isEmpty(strD)) {
                    lw.c(bt.f18477a, "enable log failed, due to root path is null");
                    return;
                }
                if (cs.b("com.huawei.hms.support.log.KitLog")) {
                    lx.a().a(context, i10, bt.f18478b);
                }
                lw.a(i10, strD, bt.f18478b);
            }
        });
    }
}
