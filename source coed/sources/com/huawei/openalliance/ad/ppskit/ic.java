package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.metadata.GlobalShareData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.CachedContentTplate;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ic {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16112a = "GlobalDataShare";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static GlobalShareData f16113b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static GlobalShareData f16114c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static List<String> f16115d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static Map<String, List<CachedContentTplate>> f16116e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final byte[] f16117f = new byte[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final byte[] f16118g = new byte[0];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static HashMap<String, ContentRecord> f16119h = new HashMap<>();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static HashMap<String, ContentRecord> f16120i = new HashMap<>();

    public static GlobalShareData a() {
        GlobalShareData globalShareData;
        synchronized (f16117f) {
            globalShareData = f16113b;
        }
        return globalShareData;
    }

    public static ContentRecord a(String str) {
        synchronized (f16117f) {
            try {
                if (!f16119h.containsKey(str)) {
                    return null;
                }
                return f16119h.get(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public static void a(GlobalShareData globalShareData) {
        synchronized (f16117f) {
            try {
                if (globalShareData == null) {
                    lw.a(f16112a, "set contentRecord null");
                    f16113b = null;
                } else {
                    f16113b = globalShareData;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public static void a(String str, ContentRecord contentRecord) {
        synchronized (f16117f) {
            try {
                if (str == null) {
                    lw.a(f16112a, "set normal splash ad null");
                    f16119h.clear();
                } else {
                    f16119h.put(str, contentRecord);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public static void a(List<String> list) {
        synchronized (f16117f) {
            try {
                if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
                    lw.a(f16112a, "set kit cached contentIds null");
                    f16115d = null;
                } else {
                    f16115d = list;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public static void a(Map<String, List<CachedContentTplate>> map) {
        synchronized (f16117f) {
            try {
                if (bv.a(map)) {
                    lw.a(f16112a, "set kit cached templateIds null");
                    f16116e = null;
                } else {
                    f16116e = map;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public static GlobalShareData b() {
        GlobalShareData globalShareData;
        synchronized (f16118g) {
            globalShareData = f16114c;
        }
        return globalShareData;
    }

    public static ContentRecord b(String str) {
        synchronized (f16117f) {
            try {
                if (!f16120i.containsKey(str)) {
                    return null;
                }
                return f16120i.get(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public static void b(GlobalShareData globalShareData) {
        synchronized (f16118g) {
            try {
                if (globalShareData == null) {
                    lw.a(f16112a, "set contentRecord null");
                    f16114c = null;
                } else {
                    f16114c = globalShareData;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public static void b(String str, ContentRecord contentRecord) {
        synchronized (f16117f) {
            try {
                if (str == null) {
                    lw.a(f16112a, "set spare splash ad null");
                    f16120i.clear();
                } else {
                    f16120i.put(str, contentRecord);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public static List<String> c() {
        List<String> list;
        synchronized (f16117f) {
            list = f16115d;
        }
        return list;
    }

    public static Map<String, List<CachedContentTplate>> d() {
        Map<String, List<CachedContentTplate>> map;
        synchronized (f16117f) {
            map = f16116e;
        }
        return map;
    }
}
