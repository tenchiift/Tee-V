package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Ad30;
import com.huawei.openalliance.ad.ppskit.beans.metadata.FlowControl;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class uw {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18856a = "FlowControlManager";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f18857b = 100;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f18858c = 0;

    private static Map<String, Integer> a(List<String> list) {
        HashMap map = new HashMap();
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            Iterator<String> it = list.iterator();
            while (it.hasNext()) {
                map.put(it.next(), 0);
            }
        }
        return map;
    }

    public static void a(Context context, String str, AdContentRsp adContentRsp) {
        try {
            if (context == null || adContentRsp == null) {
                lw.b(f18856a, "para is empty");
                return;
            }
            List<Ad30> listD = adContentRsp.d();
            if (com.huawei.openalliance.ad.ppskit.utils.br.a(listD)) {
                return;
            }
            for (Ad30 ad30 : listD) {
                if (ad30 != null && ad30.h() != null) {
                    com.huawei.openalliance.ad.ppskit.handlers.af.a(context).a(str, ad30.a(), ad30.h());
                }
            }
        } catch (Throwable th2) {
            lw.c(f18856a, "save fc err, %s", th2.getClass().getSimpleName());
        }
    }

    private static void a(final Context context, final String str, final String str2, final int i10) {
        com.huawei.openalliance.ad.ppskit.utils.r.f(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.uw.1
            @Override // java.lang.Runnable
            public void run() {
                Context context2 = context;
                if (context2 == null) {
                    return;
                }
                kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(context2);
                int iX = klVarA.x(str, str2);
                lw.a(uw.f18856a, "fc counts: %d", Integer.valueOf(iX));
                if (iX <= 0) {
                    lw.b(uw.f18856a, "no need report");
                } else {
                    new av(context).a(str, str2, iX, i10);
                    klVarA.y(str, str2);
                }
            }
        });
    }

    private static void a(Context context, String str, Map<String, Integer> map, List<String> list, SecureRandom secureRandom, String str2, FlowControl flowControl, int i10) {
        if (System.currentTimeMillis() > flowControl.b()) {
            a(context, str, str2, i10);
            map.put(str2, 0);
            return;
        }
        int iA = flowControl.a();
        if (iA <= 0 || iA > 100) {
            map.put(str2, 0);
        } else {
            if (secureRandom.nextInt(101) > iA) {
                map.put(str2, 1);
                return;
            }
            lw.b(f18856a, "discard slot %s", str2);
            com.huawei.openalliance.ad.ppskit.handlers.af.a(context).w(str, str2);
            list.remove(str2);
        }
    }

    public static boolean a(Context context, String str, AdSlotParam adSlotParam) {
        Context context2;
        String str2;
        HashMap map = new HashMap();
        if (adSlotParam == null) {
            return false;
        }
        List<String> listA = adSlotParam.a();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listA) || context == null) {
            return false;
        }
        List<String> arrayList = new ArrayList<>(listA);
        try {
            if (com.huawei.openalliance.ad.ppskit.handlers.af.a(context).cd(str) == 0) {
                adSlotParam.a(a(listA));
                return true;
            }
            SecureRandom secureRandom = new SecureRandom();
            for (String str3 : listA) {
                FlowControl flowControlV = com.huawei.openalliance.ad.ppskit.handlers.af.a(context).v(str, str3);
                if (flowControlV != null) {
                    context2 = context;
                    str2 = str;
                    a(context2, str2, map, arrayList, secureRandom, str3, flowControlV, adSlotParam.n());
                } else {
                    context2 = context;
                    str2 = str;
                    map.put(str3, 0);
                }
                context = context2;
                str = str2;
            }
            if (com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList)) {
                return false;
            }
            adSlotParam.a(map);
            adSlotParam.a(arrayList);
            return true;
        } catch (Throwable th2) {
            lw.c(f18856a, "filter err, %s", th2.getClass().getSimpleName());
        }
    }
}
