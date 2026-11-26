package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Ad30;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImpEX;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class uc {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18015a = "AdFilterManager";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static Map<String, Integer> f18016b;

    public static AdContentRsp a(String str, String str2, Context context, AdContentRsp adContentRsp, int i10) {
        long jD = com.huawei.openalliance.ad.ppskit.utils.ay.d();
        f18016b = new HashMap();
        if (adContentRsp == null) {
            return null;
        }
        List<Ad30> listD = adContentRsp.d();
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listD)) {
            for (Ad30 ad30 : listD) {
                List<Content> listC = ad30.c();
                ArrayList arrayList = new ArrayList();
                List<ImpEX> listE = ad30.e();
                if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
                    com.huawei.openalliance.ad.ppskit.utils.ae.a(ad30.a(), listC.get(0));
                    for (Content content : listC) {
                        if (content != null) {
                            content.a(adContentRsp.k(), i10);
                            content.h(a(listE, content.P()));
                            List<uj> listA = a(context, content.y());
                            if (a(str, str2, ad30.a(), listA, content, i10, adContentRsp.x())) {
                                b(str, str2, ad30.a(), listA, content, i10, adContentRsp.x());
                            } else {
                                arrayList.add(content);
                            }
                        }
                    }
                }
                ad30.a(arrayList);
            }
            if (!bv.a(f18016b)) {
                adContentRsp.a(f18016b);
            }
            long jD2 = com.huawei.openalliance.ad.ppskit.utils.ay.d() - jD;
            adContentRsp.a(jD2);
            if (lw.a()) {
                lw.a(f18015a, "filter ad contents, duration: %s ms", Long.valueOf(jD2));
            }
        }
        return adContentRsp;
    }

    private static List<uj> a(Context context, List<Integer> list) {
        uj udVar;
        if (list == null || context == null) {
            if (list == null) {
                lw.c(f18015a, "createFilters filterList is null");
            }
            if (context != null) {
                return null;
            }
            lw.c(f18015a, "createFilters context is null");
            return null;
        }
        ArrayList arrayList = new ArrayList();
        for (Integer num : list) {
            if (num != null) {
                int iIntValue = num.intValue();
                if (iIntValue == 1) {
                    udVar = new ud(context);
                } else if (iIntValue == 2) {
                    udVar = new ue(context);
                } else if (iIntValue == 3) {
                    udVar = new uk(context);
                } else if (iIntValue == 4) {
                    udVar = new uf(context);
                } else if (iIntValue == 99) {
                    udVar = new ui(context);
                }
                arrayList.add(udVar);
            }
        }
        return arrayList;
    }

    private static List<ImpEX> a(List<ImpEX> list, List<ImpEX> list2) {
        ArrayList arrayList = new ArrayList();
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(list2)) {
            arrayList.addAll(list2);
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            arrayList.addAll(list);
        }
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList)) {
            return null;
        }
        return arrayList;
    }

    private static boolean a(String str, String str2, String str3, List<uj> list, Content content, int i10, int i11) {
        boolean zA = false;
        if (list == null) {
            return false;
        }
        Iterator<uj> it = list.iterator();
        while (it.hasNext()) {
            String str4 = str;
            zA |= it.next().a(str4, str2, str3, i10, i11, content);
            str = str4;
        }
        return zA;
    }

    private static void b(String str, String str2, String str3, List<uj> list, Content content, int i10, int i11) {
        if (list != null) {
            for (uj ujVar : list) {
                String str4 = str;
                String str5 = str2;
                String str6 = str3;
                Content content2 = content;
                int i12 = i10;
                int i13 = i11;
                if (ujVar.a(str4, str5, str6, i12, i13, content2)) {
                    String strA = de.a(Integer.valueOf(ujVar.b()));
                    if (!de.a(strA)) {
                        if (!f18016b.containsKey(strA)) {
                            f18016b.put(strA, 1);
                            return;
                        } else {
                            f18016b.put(strA, Integer.valueOf(f18016b.get(strA).intValue() + 1));
                            return;
                        }
                    }
                }
                str = str4;
                str2 = str5;
                str3 = str6;
                i10 = i12;
                i11 = i13;
                content = content2;
            }
        }
    }
}
