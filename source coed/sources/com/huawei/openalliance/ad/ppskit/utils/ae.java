package com.huawei.openalliance.ad.ppskit.utils;

import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;
import com.huawei.openalliance.ad.ppskit.lw;
import j$.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes3.dex */
public class ae {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18152a = "CtrInfoCacheManager";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static ConcurrentHashMap<String, String> f18153b = new ConcurrentHashMap();

    public static String a(String str) {
        if (str == null) {
            return null;
        }
        return (String) f18153b.get(str);
    }

    public static void a(String str, Content content) {
        if (str == null || content == null || content.w() == null) {
            return;
        }
        lw.a(f18152a, "save slot:%s ctrSwitch:%s", str, content.w());
        f18153b.put(str, content.w());
    }
}
