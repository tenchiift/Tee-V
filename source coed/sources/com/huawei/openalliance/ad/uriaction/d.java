package com.huawei.openalliance.ad.uriaction;

import android.content.Context;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class d {
    private static final String Code = "BtnUriActionFactory";

    public static q Code(Context context, AdContentData adContentData, Map<String, String> map, List<Integer> list) {
        if (context == null || adContentData == null || map == null) {
            return new k();
        }
        List<q> listV = V(context, adContentData, map, list);
        if (listV == null || listV.size() <= 0) {
            return new k();
        }
        q qVar = null;
        for (q qVar2 : listV) {
            if (qVar != null) {
                qVar.Code(qVar2);
            }
            qVar = qVar2;
        }
        return listV.get(0);
    }

    private static List<q> V(Context context, AdContentData adContentData, Map<String, String> map, List<Integer> list) {
        q kVar;
        if (list == null || list.size() <= 0) {
            return null;
        }
        ArrayList arrayList = new ArrayList(list.size());
        for (Integer num : list) {
            int iIntValue = num.intValue();
            if (iIntValue == 0) {
                kVar = new k();
            } else if (iIntValue != 14) {
                ex.I(Code, "unsupport action:" + num);
                kVar = null;
            } else {
                kVar = new f(context, adContentData, true, map);
            }
            if (kVar != null) {
                arrayList.add(kVar);
            }
        }
        return arrayList;
    }
}
