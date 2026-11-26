package com.huawei.openalliance.ad.ppskit.utils;

import android.text.TextUtils;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class g {
    public static Map<String, String> a(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        HashMap map = new HashMap();
        map.put(com.huawei.openalliance.ad.ppskit.constant.aw.f14293gg, str);
        return map;
    }
}
