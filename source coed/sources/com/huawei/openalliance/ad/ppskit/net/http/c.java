package com.huawei.openalliance.ad.ppskit.net.http;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class c {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f17096f = "Accept-Encoding";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final String f17097g = "Content-Encoding";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final String f17098h = "Content-Length";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final String f17099i = "Content-Type";
    public static final String j = "User-Agent";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final String f17100k = "application/json";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final String f17101l = "text/plain";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final String f17102m = "gzip";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Map<String, String> f17103a = new HashMap();

    public static String b(Map<String, List<String>> map) {
        if (map == null || map.size() <= 0) {
            return "";
        }
        StringBuilder sb2 = new StringBuilder();
        for (Map.Entry<String, List<String>> entry : map.entrySet()) {
            sb2.append("{");
            sb2.append(entry.getKey());
            sb2.append(":");
            Iterator<String> it = entry.getValue().iterator();
            while (it.hasNext()) {
                sb2.append(it.next());
                sb2.append(aw.aI);
            }
            de.a(sb2, '|');
            sb2.append("}");
        }
        return sb2.toString();
    }

    public Map<String, String> a() {
        return new HashMap(this.f17103a);
    }

    public void a(c cVar) {
        this.f17103a.putAll(cVar.f17103a);
    }

    public void a(String str) {
        this.f17103a.remove(str);
    }

    public void a(String str, String str2) {
        if (str == null || str2 == null) {
            return;
        }
        this.f17103a.put(str, str2);
    }
}
