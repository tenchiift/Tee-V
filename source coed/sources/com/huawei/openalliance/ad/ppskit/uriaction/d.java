package com.huawei.openalliance.ad.ppskit.uriaction;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.constant.aq;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.xe;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18091a = "BtnUriActionFactory";

    public static xe a(Context context, ContentRecord contentRecord, Map<String, String> map, Integer num) {
        int iIntValue = num.intValue();
        if (iIntValue == 0) {
            return new k();
        }
        if (iIntValue == 14) {
            return new f(context, contentRecord, true, aq.f14160a, map);
        }
        lw.c(f18091a, "unsupport action:" + num);
        return null;
    }

    public static xe a(Context context, ContentRecord contentRecord, Map<String, String> map, boolean z10, List<Integer> list) {
        if (context == null || contentRecord == null || map == null) {
            return new k();
        }
        List<xe> listA = a(context, contentRecord, map, list, z10);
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
