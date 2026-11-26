package com.huawei.openalliance.ad.ppskit.utils;

import com.huawei.openalliance.ad.ppskit.beans.metadata.Ad30;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Precontent;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.constant.fb;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class co {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18524a = "PreloadUtil";

    public static Map<String, String> a(AdContentRsp adContentRsp) {
        String str;
        HashMap map = new HashMap();
        if (adContentRsp != null) {
            List<Ad30> listD = adContentRsp.d();
            if (!br.a(listD)) {
                for (Ad30 ad30 : listD) {
                    if (ad30 != null) {
                        String strA = ad30.a();
                        if (de.a(strA)) {
                            str = "empty slot id";
                        } else {
                            String strG = ad30.g();
                            if (de.a(strG)) {
                                str = "empty config map";
                            } else {
                                Map map2 = (Map) bq.b(strG, Map.class, new Class[0]);
                                if (!bv.a(map2)) {
                                    String str2 = (String) map2.get(com.huawei.openalliance.ad.ppskit.constant.b.f14357a);
                                    if (de.a(str2) || !fb.f14945f.contains(str2)) {
                                        str2 = "1";
                                    }
                                    map.put(strA, str2);
                                }
                            }
                        }
                        lw.a(f18524a, str);
                    }
                }
            }
        }
        return map;
    }

    public static Map<String, String> b(AdContentRsp adContentRsp) {
        HashMap map = new HashMap();
        if (adContentRsp != null) {
            List<Precontent> listH = adContentRsp.h();
            if (!br.a(listH)) {
                for (Precontent precontent : listH) {
                    if (precontent != null) {
                        String strA = precontent.a();
                        if (de.a(strA)) {
                            lw.a(f18524a, "empty preload slot id");
                        } else {
                            Integer numN = precontent.n();
                            if (numN != null) {
                                String strA2 = de.a(numN);
                                if (fb.f14945f.contains(strA2)) {
                                    map.put(strA, strA2);
                                }
                            }
                            map.put(strA, "1");
                        }
                    }
                }
            }
        }
        return map;
    }
}
