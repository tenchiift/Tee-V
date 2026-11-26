package com.huawei.openalliance.ad.uriaction;

import android.content.Context;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jo;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class r {
    private static final String Code = "r";

    public static q Code(Context context, AdContentData adContentData, Map<String, String> map) {
        if (context == null || adContentData == null || map == null) {
            return new k();
        }
        List<q> listCode = Code(context, adContentData, map, adContentData.p());
        if (listCode == null || listCode.size() <= 0) {
            return new k();
        }
        q qVar = null;
        for (q qVar2 : listCode) {
            if (qVar != null) {
                qVar.Code(qVar2);
            }
            qVar = qVar2;
        }
        return listCode.get(0);
    }

    private static List<q> Code(Context context, AdContentData adContentData, Map<String, String> map, List<Integer> list) {
        if (list == null || list.size() <= 0) {
            return null;
        }
        ArrayList arrayList = new ArrayList(list.size());
        Object lVar = null;
        for (Integer num : list) {
            int iIntValue = num.intValue();
            if (iIntValue != 300) {
                switch (iIntValue) {
                    case 0:
                        lVar = new k();
                        break;
                    case 1:
                        lVar = new j(context, adContentData, false, map);
                        break;
                    case 2:
                        lVar = new i(context, adContentData, map);
                        break;
                    case 3:
                        lVar = new a(context, adContentData);
                        break;
                    case 4:
                        lVar = new j(context, adContentData, true, map);
                        break;
                    case 5:
                        lVar = new n(context, adContentData);
                        break;
                    case 6:
                        lVar = new c(context, adContentData);
                        break;
                    case 7:
                        lVar = new b(context, adContentData);
                        break;
                    case 8:
                        lVar = new m(context, adContentData);
                        break;
                    case 9:
                        lVar = new p(context, adContentData);
                        break;
                    default:
                        switch (iIntValue) {
                            case 11:
                                lVar = new g(context, adContentData);
                                break;
                            case 12:
                                lVar = new e(context, adContentData);
                                break;
                            case 13:
                                if (jo.Code(context)) {
                                    lVar = new o(context, adContentData);
                                }
                                break;
                            case 14:
                                lVar = new f(context, adContentData, true, map);
                                break;
                            default:
                                ex.I(Code, "unsupport action:" + num);
                                lVar = null;
                                break;
                        }
                        break;
                }
            } else {
                lVar = new l(context, adContentData, map);
            }
            if (lVar != null) {
                arrayList.add(lVar);
            }
        }
        return arrayList;
    }
}
