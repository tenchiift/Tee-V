package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class ht {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16094a = "AppTrackWhitePkgListChecker";

    private boolean b(Context context, String str) {
        if (TextUtils.equals(str, context.getPackageName())) {
            return true;
        }
        return com.huawei.openalliance.ad.ppskit.constant.aw.gw.equals(str);
    }

    private boolean c(Context context, String str) {
        String str2;
        String strAU = ConfigSpHandler.a(context).aU();
        if (TextUtils.isEmpty(strAU)) {
            str2 = "server white list is null";
        } else {
            Map map = (Map) bq.b(strAU, Map.class, List.class);
            if (bv.a(map)) {
                str2 = "server white list toObjectException";
            } else {
                List list = (List) map.get(str);
                if (!com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
                    return com.huawei.openalliance.ad.ppskit.constant.ga.a(str, com.huawei.openalliance.ad.ppskit.utils.n.d(context, str), (List<String>) list);
                }
                str2 = "server white list is empty";
            }
        }
        lw.a(f16094a, str2);
        return false;
    }

    public boolean a(Context context, String str) {
        if (b(context, str)) {
            return true;
        }
        boolean zC = c(context, str);
        lw.a(f16094a, "check %s, result:%s", str, Boolean.valueOf(zC));
        return zC;
    }
}
