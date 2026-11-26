package com.huawei.hms.framework.network.grs.e;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.framework.common.Logger;
import com.huawei.hms.framework.network.grs.GrsBaseInfo;
import com.huawei.hms.framework.network.grs.g.d;
import com.huawei.hms.framework.network.grs.g.g;
import com.huawei.hms.framework.network.grs.h.e;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f12976e = "a";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final Map<String, Map<String, Map<String, String>>> f12977f = new ConcurrentHashMap(16);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Map<String, Long> f12978a = new ConcurrentHashMap(16);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final c f12979b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final c f12980c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final g f12981d;

    public a(c cVar, c cVar2, g gVar) {
        this.f12980c = cVar2;
        this.f12979b = cVar;
        this.f12981d = gVar;
        gVar.a(this);
    }

    private void a(GrsBaseInfo grsBaseInfo, b bVar, Context context, String str) {
        Long l10 = this.f12978a.get(grsBaseInfo.getGrsParasKey(true, true, context));
        if (e.a(l10)) {
            bVar.a(2);
            return;
        }
        if (e.a(l10, 300000L)) {
            this.f12981d.a(new com.huawei.hms.framework.network.grs.g.j.c(grsBaseInfo, context), null, str, this.f12980c);
        }
        bVar.a(1);
    }

    private void a(GrsBaseInfo grsBaseInfo, String str, Context context) {
        if (e.a(this.f12978a.get(str), 300000L)) {
            this.f12981d.a(new com.huawei.hms.framework.network.grs.g.j.c(grsBaseInfo, context), null, null, this.f12980c);
        }
    }

    public c a() {
        return this.f12979b;
    }

    public Map<String, String> a(GrsBaseInfo grsBaseInfo, String str, b bVar, Context context) {
        String grsParasKey = grsBaseInfo.getGrsParasKey(true, true, context);
        Map<String, Map<String, Map<String, String>>> map = f12977f;
        Map<String, Map<String, String>> map2 = map.get(grsParasKey);
        if (map2 != null && !map2.isEmpty()) {
            a(grsBaseInfo, bVar, context, str);
            return map2.get(str);
        }
        Logger.i(f12976e, "Cache size is: " + map.size());
        return new HashMap();
    }

    public void a(GrsBaseInfo grsBaseInfo, Context context) {
        String grsParasKey = grsBaseInfo.getGrsParasKey(true, true, context);
        this.f12979b.b(grsParasKey + "time", "0");
        this.f12978a.remove(grsParasKey + "time");
        Map<String, Map<String, Map<String, String>>> map = f12977f;
        map.remove(grsParasKey);
        Logger.i(f12976e, "Cache size is: " + map.size());
        this.f12981d.a(grsParasKey);
    }

    public void a(GrsBaseInfo grsBaseInfo, d dVar, Context context, com.huawei.hms.framework.network.grs.g.j.c cVar) {
        if (dVar.f() == 2) {
            Logger.w(f12976e, "update cache from server failed");
            return;
        }
        if (cVar.d().size() == 0) {
            String grsParasKey = grsBaseInfo.getGrsParasKey(true, true, context);
            if (dVar.m()) {
                f12977f.put(grsParasKey, com.huawei.hms.framework.network.grs.a.a(this.f12979b.a(grsParasKey, "")));
            } else {
                this.f12979b.b(grsParasKey, dVar.j());
                f12977f.put(grsParasKey, com.huawei.hms.framework.network.grs.a.a(dVar.j()));
            }
            if (!TextUtils.isEmpty(dVar.e())) {
                this.f12979b.b(a9.a.d(grsParasKey, "ETag"), dVar.e());
            }
            this.f12979b.b(a9.a.d(grsParasKey, "time"), dVar.a());
            this.f12978a.put(grsParasKey, Long.valueOf(Long.parseLong(dVar.a())));
        } else {
            this.f12979b.b("geoipCountryCode", dVar.j());
            this.f12979b.b("geoipCountryCodetime", dVar.a());
        }
        Logger.i(f12976e, "Cache size is: " + f12977f.size());
    }

    public g b() {
        return this.f12981d;
    }

    public void b(GrsBaseInfo grsBaseInfo, Context context) {
        String grsParasKey = grsBaseInfo.getGrsParasKey(true, true, context);
        String strA = this.f12979b.a(grsParasKey, "");
        String strA2 = this.f12979b.a(grsParasKey + "time", "0");
        long j = 0;
        if (!TextUtils.isEmpty(strA2) && strA2.matches("\\d+")) {
            try {
                j = Long.parseLong(strA2);
            } catch (NumberFormatException e10) {
                Logger.w(f12976e, "convert urlParamKey from String to Long catch NumberFormatException.", e10);
            }
        }
        Map<String, Map<String, Map<String, String>>> map = f12977f;
        map.put(grsParasKey, com.huawei.hms.framework.network.grs.a.a(strA));
        Logger.i(f12976e, "Cache size is: " + map.size());
        this.f12978a.put(grsParasKey, Long.valueOf(j));
        a(grsBaseInfo, grsParasKey, context);
    }

    public c c() {
        return this.f12980c;
    }
}
