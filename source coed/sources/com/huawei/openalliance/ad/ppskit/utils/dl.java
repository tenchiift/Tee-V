package com.huawei.openalliance.ad.ppskit.utils;

import com.huawei.openalliance.ad.ppskit.lw;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public abstract class dl {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final Map<String, Long> f18642a = new ConcurrentHashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f18643b = 60000;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18644c = "TimeIntervalControl";

    public static boolean a(String str) {
        return a(str, 60000L);
    }

    public static boolean a(String str, long j) {
        boolean z10;
        if (str == null) {
            return true;
        }
        Map<String, Long> map = f18642a;
        Long l10 = map.get(str);
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (l10 != null) {
            z10 = jCurrentTimeMillis - l10.longValue() > j;
            if (!z10) {
                if (lw.a()) {
                    lw.a(f18644c, "tag: %s isExpired %s", str, Boolean.valueOf(z10));
                }
                return z10;
            }
        } else {
            z10 = true;
        }
        if (lw.a()) {
            lw.a(f18644c, "tag: %s isExpired %s", str, Boolean.valueOf(z10));
        }
        map.put(str, Long.valueOf(jCurrentTimeMillis));
        return z10;
    }
}
