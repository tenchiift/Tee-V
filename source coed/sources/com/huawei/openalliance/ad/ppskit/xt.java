package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;

/* JADX INFO: loaded from: classes3.dex */
public class xt {
    public static Pair<String, Boolean> a(Context context, String str) {
        com.huawei.openalliance.ad.ppskit.utils.be beVarA = xs.a();
        int i10 = ha.q.f23912a;
        if (ConfigSpHandler.a(context).aY()) {
            str = context.getPackageName();
        }
        return beVarA.a(context, str);
    }
}
