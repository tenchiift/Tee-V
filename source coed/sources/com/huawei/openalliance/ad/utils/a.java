package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hmf.tasks.Task;
import com.huawei.hms.analytics.HiAnalytics;

/* JADX INFO: loaded from: classes3.dex */
public class a {
    private static final String Code = "AaidUtil";

    public static String Code(final Context context) {
        if (!Code()) {
            return "";
        }
        final ap apVarCode = ap.Code(context);
        String strD = apVarCode.D();
        if (TextUtils.isEmpty(strD)) {
            g.I(new Runnable() { // from class: com.huawei.openalliance.ad.utils.a.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        Task aaid = HiAnalytics.getInstance(context).getAAID();
                        if (aaid != null) {
                            apVarCode.I((String) aaid.b());
                        }
                    } catch (Throwable th2) {
                        androidx.appcompat.widget.x.g("error getAgcAaid: ", a.Code, th2);
                    }
                }
            });
        }
        return strD;
    }

    public static boolean Code() {
        return aq.I(com.huawei.openalliance.ad.constant.w.bO);
    }
}
