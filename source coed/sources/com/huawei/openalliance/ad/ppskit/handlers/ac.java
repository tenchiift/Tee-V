package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.content.SharedPreferences;
import com.huawei.openalliance.ad.ppskit.ki;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class ac implements ki {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15792a = "PreloadSpHandler";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15793b = "HiAd_preload_sp";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15794c = "splashPreloadMode";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final byte[] f15795d = new byte[0];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static ki f15796h;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final byte[] f15797e = new byte[0];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Context f15798f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final SharedPreferences f15799g;

    private ac(Context context) {
        Context contextF = com.huawei.openalliance.ad.ppskit.utils.ah.f(context.getApplicationContext());
        this.f15798f = contextF;
        this.f15799g = contextF.getSharedPreferences(f15793b, 0);
    }

    public static ki a(Context context) {
        return b(context);
    }

    private static ki b(Context context) {
        ki kiVar;
        synchronized (f15795d) {
            try {
                if (f15796h == null) {
                    f15796h = new ac(context);
                }
                kiVar = f15796h;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return kiVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ki
    public int a(String str) {
        Integer numF;
        synchronized (this.f15797e) {
            try {
                Map map = (Map) bq.b(this.f15799g.getString(f15794c, ""), Map.class, new Class[0]);
                if (!bv.a(map) && (numF = de.f((String) map.get(str))) != null && numF.intValue() >= 0) {
                    return numF.intValue();
                }
                return 1;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ki
    public String a() {
        String string;
        synchronized (this.f15797e) {
            string = this.f15799g.getString(f15794c, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ki
    public void a(Map<String, String> map) {
        synchronized (this.f15797e) {
            try {
                if (!bv.a(map)) {
                    Map map2 = (Map) bq.b(this.f15799g.getString(f15794c, ""), Map.class, new Class[0]);
                    if (bv.a(map2)) {
                        map2 = new HashMap();
                    }
                    map2.putAll(map);
                    this.f15799g.edit().putString(f15794c, bq.b(map2)).commit();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
