package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class im {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16155a = "im";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static Map<String, ip> f16156b = new HashMap();

    public static synchronized ip a(Context context, String str) {
        ip ipVar;
        try {
            if (de.a(str)) {
                str = com.huawei.openalliance.ad.ppskit.constant.aw.hr;
            }
            ipVar = f16156b.get(str);
            if (ipVar == null) {
                ipVar = new ip(context, str);
            }
            f16156b.put(str, ipVar);
        } catch (Throwable th2) {
            throw th2;
        }
        return ipVar;
    }

    public static synchronized void a() {
        try {
            Iterator<String> it = f16156b.keySet().iterator();
            while (it.hasNext()) {
                ip ipVar = f16156b.get(it.next());
                if (ipVar != null) {
                    ipVar.a();
                }
            }
            f16156b.clear();
        } catch (Throwable th2) {
            throw th2;
        }
    }
}
