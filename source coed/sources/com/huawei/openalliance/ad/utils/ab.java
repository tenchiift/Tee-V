package com.huawei.openalliance.ad.utils;

import android.content.Context;
import com.huawei.hms.ads.ex;

/* JADX INFO: loaded from: classes3.dex */
public class ab {
    private static final String Code = "KitDataUtil";

    public static void Code(final Context context) {
        g.I(new Runnable() { // from class: com.huawei.openalliance.ad.utils.ab.1
            @Override // java.lang.Runnable
            public void run() {
                if (d.S(context, 1)) {
                    ex.Code(ab.Code, "prepare cached contentId");
                    com.huawei.openalliance.ad.ipc.g.V(context).Code("triggerQueryCachedContent", null, null, null);
                    ac.Code(context);
                }
            }
        });
    }
}
