package com.huawei.openalliance.ad.ppskit;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class vy {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static com.huawei.openalliance.ad.ppskit.constant.fy f20012a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static Map<com.huawei.openalliance.ad.ppskit.constant.fy, vs> f20013b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static Map<com.huawei.openalliance.ad.ppskit.constant.fy, vq> f20014c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static Map<com.huawei.openalliance.ad.ppskit.constant.fy, vr> f20015d;

    static {
        com.huawei.openalliance.ad.ppskit.constant.fy fyVar = com.huawei.openalliance.ad.ppskit.constant.fy.VAST_30;
        f20012a = fyVar;
        f20013b = new HashMap();
        f20014c = new HashMap();
        f20015d = new HashMap();
        Map<com.huawei.openalliance.ad.ppskit.constant.fy, vs> map = f20013b;
        com.huawei.openalliance.ad.ppskit.constant.fy fyVar2 = com.huawei.openalliance.ad.ppskit.constant.fy.VAST_20;
        map.put(fyVar2, new vz());
        f20013b.put(fyVar, new wa());
        f20014c.put(fyVar2, new vt());
        f20014c.put(fyVar, new vu());
        f20015d.put(fyVar2, new vv());
        f20015d.put(fyVar, new vw());
    }

    public static com.huawei.openalliance.ad.ppskit.constant.fy a() {
        return f20012a;
    }

    public static void a(com.huawei.openalliance.ad.ppskit.constant.fy fyVar) {
        f20012a = fyVar;
    }

    public static vs b() {
        return f20013b.get(f20012a);
    }

    public static vr c() {
        return f20015d.get(f20012a);
    }

    public static vq d() {
        return f20014c.get(f20012a);
    }
}
