package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.HashMap;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class oa {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final Map<String, Integer> f17197a;

    static {
        HashMap map = new HashMap();
        f17197a = map;
        map.put("installAuthServer", Integer.valueOf(R.string.hiad_installAuthServer));
        map.put("analyticsServer", Integer.valueOf(R.string.hiad_analyticsServer));
        map.put("kitConfigServer", Integer.valueOf(R.string.hiad_kitConfigServer));
        map.put("consentConfigServer", Integer.valueOf(R.string.hiad_consentConfigServer));
        map.put("consentSync", Integer.valueOf(R.string.hiad_consentSyncServer));
        map.put("appDataServer", Integer.valueOf(R.string.hiad_appDataServer));
        map.put("adxServer", Integer.valueOf(R.string.hiad_adxServer));
        map.put("eventServer", Integer.valueOf(R.string.hiad_eventServer));
        map.put("configServer", Integer.valueOf(R.string.hiad_configServer));
        map.put("exSplashConfig", Integer.valueOf(R.string.hiad_exSplashConfig));
        map.put("appInsListConfigServer", Integer.valueOf(R.string.hiad_appInsListConfigServer));
        map.put("permissionServer", Integer.valueOf(R.string.hiad_permissionServer));
        map.put(com.huawei.openalliance.ad.ppskit.constant.ft.f15028x, Integer.valueOf(R.string.haid_complain_h5_server));
        map.put("analyticsServerTv", Integer.valueOf(R.string.hiad_analyticsServerTv));
        map.put("kitConfigServerTv", Integer.valueOf(R.string.hiad_kitConfigServerTv));
        map.put("adxServerTv", Integer.valueOf(R.string.hiad_adxServerTv));
        map.put("eventServerTv", Integer.valueOf(R.string.hiad_eventServerTv));
        map.put("configServerTv", Integer.valueOf(R.string.hiad_configServerTv));
    }

    public static String a(Context context, String str) {
        if (context != null && !TextUtils.isEmpty(str)) {
            Map<String, Integer> map = f17197a;
            if (map.containsKey(str) && s.a(context).c()) {
                StringBuilder sbD = androidx.appcompat.app.q.d(str);
                sbD.append(de.a(context));
                if (map.containsKey(sbD.toString())) {
                    StringBuilder sbD2 = androidx.appcompat.app.q.d(str);
                    sbD2.append(de.a(context));
                    str = sbD2.toString();
                }
                return context.getString(map.get(str).intValue());
            }
        }
        return "";
    }
}
