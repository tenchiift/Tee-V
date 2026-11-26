package com.huawei.openalliance.ad.ppskit.uriaction;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.constant.aq;
import com.huawei.openalliance.ad.ppskit.constant.di;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.xe;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18120a = "p";

    public static xe a(Context context, ContentRecord contentRecord, Map<String, String> map, Integer num) {
        int iIntValue = num.intValue();
        if (iIntValue == 11) {
            return new g(context, contentRecord);
        }
        if (iIntValue == 12) {
            return new e(context, contentRecord);
        }
        if (iIntValue == 14) {
            if (map == null || !"1".equals(map.get(di.aN))) {
                return null;
            }
            return new f(context, contentRecord, true, aq.f14160a, map);
        }
        if (iIntValue == 300) {
            return new l(context, contentRecord, true, aq.f14160a, map);
        }
        switch (iIntValue) {
            case 0:
                return new k();
            case 1:
                return new j(context, contentRecord, false, aq.f14160a, map);
            case 2:
                return new i(context, contentRecord, map);
            case 3:
                return new a(context, contentRecord);
            case 4:
                return new j(context, contentRecord, true, aq.f14160a, map);
            case 5:
                return new n(context, contentRecord);
            case 6:
                return new c(context, contentRecord);
            case 7:
                return new b(context, contentRecord);
            case 8:
                return new m(context, contentRecord);
            case 9:
                return new o(context, contentRecord);
            default:
                lw.c(f18120a, "unsupport action:" + num);
                return null;
        }
    }

    public static xe a(Context context, ContentRecord contentRecord, Map<String, String> map, boolean z10) {
        if (context == null || contentRecord == null || map == null) {
            return new k();
        }
        List<xe> listA = a(context, contentRecord, map, contentRecord.J(), z10);
        if (listA == null || listA.size() <= 0) {
            return new k();
        }
        xe xeVar = null;
        for (xe xeVar2 : listA) {
            if (xeVar != null) {
                xeVar.a(xeVar2);
            }
            xeVar = xeVar2;
        }
        return listA.get(0);
    }

    private static List<xe> a(Context context, ContentRecord contentRecord, Map<String, String> map, List<Integer> list, boolean z10) {
        if (list == null || list.size() <= 0) {
            return null;
        }
        ArrayList arrayList = new ArrayList(list.size());
        Iterator<Integer> it = list.iterator();
        while (it.hasNext()) {
            xe xeVarA = a(context, contentRecord, map, it.next());
            if (xeVarA != null) {
                xeVarA.b(z10);
                arrayList.add(xeVarA);
            }
        }
        return arrayList;
    }
}
