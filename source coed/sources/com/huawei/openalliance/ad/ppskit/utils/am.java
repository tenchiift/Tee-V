package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.App;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.beans.parameter.RequestOptions;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.ho;
import com.huawei.openalliance.ad.ppskit.hq;
import com.huawei.openalliance.ad.ppskit.kl;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes3.dex */
public class am {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f18278a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18279b = "ExSplashUtil";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f18280c = 1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f18281d = 0;

    public static Map<String, AdSlotParam> a(Context context, String str) {
        HashMap map = null;
        if (d(context, str)) {
            List<String> listC = al.c(context);
            if (br.a(listC)) {
                lw.c(f18279b, "exsplash list is null");
                return null;
            }
            map = new HashMap();
            for (String str2 : listC) {
                int iAd = com.huawei.openalliance.ad.ppskit.handlers.af.a(context).ad(str2);
                lw.b(f18279b, "splash mode is " + iAd + " for " + str2);
                if (1 == iAd || 4 == iAd || 5 == iAd) {
                    AdSlotParam adSlotParamE = e(context, str2);
                    if (adSlotParamE != null) {
                        map.put(str2, adSlotParamE);
                    }
                }
            }
        }
        return map;
    }

    public static void a(String str, String str2, Context context) {
        if (context == null || TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return;
        }
        lw.b(f18279b, "notify %s to %s", str2, str);
        Intent intent = new Intent(str2);
        intent.setPackage(str);
        intent.putExtra(com.huawei.openalliance.ad.ppskit.constant.aw.f14279fa, ConfigSpHandler.a(context).aq());
        context.sendBroadcast(intent);
        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
        if (com.huawei.openalliance.ad.ppskit.constant.aw.eW.equalsIgnoreCase(str2)) {
            klVarA.i(str, 3);
        } else if (com.huawei.openalliance.ad.ppskit.constant.aw.eS.equalsIgnoreCase(str2)) {
            klVarA.i(str, 2);
        }
    }

    private static boolean a(Context context) {
        return f.k(context) == 1;
    }

    public static boolean a(final Context context, final String str, final AdSlotParam adSlotParam) {
        if (adSlotParam == null) {
            return false;
        }
        if (a(context)) {
            lw.b(f18279b, "enable screen read, isAvailable call false");
            return false;
        }
        int iA = dh.a(context, adSlotParam.b());
        int iB = dh.b(context, adSlotParam.b());
        adSlotParam.c(iA);
        adSlotParam.d(iB);
        final kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
        final com.huawei.openalliance.ad.ppskit.handlers.m mVarA = com.huawei.openalliance.ad.ppskit.handlers.m.a(context);
        boolean zBooleanValue = ((Boolean) dg.a(new Callable<Boolean>() { // from class: com.huawei.openalliance.ad.ppskit.utils.am.1
            @Override // java.util.concurrent.Callable
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public Boolean call() {
                int iAd = klVarA.ad(str);
                long jL = klVarA.L(str);
                lw.b(am.f18279b, "isAvailable mode: " + iAd + " sloganShowTime: " + jL);
                if (1 == iAd && 0 == jL) {
                    mVarA.c(str);
                    if (am.c(context, str) || mVarA.a(str, adSlotParam.a().get(0), adSlotParam.b(), klVarA.v(str), adSlotParam.n()) == null) {
                        lw.b(am.f18279b, "isAvailable call false");
                        return Boolean.FALSE;
                    }
                }
                lw.b(am.f18279b, "isAvailable call true");
                return Boolean.TRUE;
            }
        }, Boolean.FALSE)).booleanValue();
        lw.b(f18279b, "isAvailable " + zBooleanValue);
        return zBooleanValue;
    }

    public static boolean a(Context context, String str, String str2) {
        if (TextUtils.isEmpty(str2)) {
            return false;
        }
        for (String str3 : com.huawei.openalliance.ad.ppskit.handlers.af.a(context).aa(str).split(",")) {
            if (str2.equalsIgnoreCase(str3)) {
                return true;
            }
        }
        return false;
    }

    public static boolean b(Context context, String str, String str2) {
        if (TextUtils.isEmpty(str2)) {
            return false;
        }
        lw.a(f18279b, "needBlock appPkgName %s, sourcePkg %s", str, str2);
        String strAA = com.huawei.openalliance.ad.ppskit.handlers.af.a(context).aA(str);
        if (TextUtils.isEmpty(strAA)) {
            return false;
        }
        String[] strArrSplit = strAA.split(",");
        if (strArrSplit.length > 0) {
            return !Arrays.asList(strArrSplit).contains(str2);
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean c(Context context, String str) {
        ho hoVar = new ho(context);
        hoVar.a(new hq(context));
        return hoVar.a(str);
    }

    private static boolean d(Context context, String str) {
        int iAb = ConfigSpHandler.a(context).ab();
        lw.b(f18279b, "cache exsplash mode:" + iAb);
        if (iAb == 0) {
            return false;
        }
        if (iAb == 2) {
            return !com.huawei.openalliance.ad.ppskit.handlers.af.a(context).E(str);
        }
        if (iAb != 3) {
            return al.d(context, str);
        }
        return true;
    }

    private static AdSlotParam e(Context context, String str) {
        String strR = com.huawei.openalliance.ad.ppskit.handlers.af.a(context).R(str);
        Integer numValueOf = null;
        if (TextUtils.isEmpty(strR)) {
            lw.c(f18279b, "there is no adid for " + str);
            return null;
        }
        ArrayList arrayList = new ArrayList(1);
        arrayList.add(strR);
        AdSlotParam.Builder builder = new AdSlotParam.Builder();
        RequestOptions.Builder builder2 = new RequestOptions.Builder();
        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
        builder2.e(klVarA.ah(str));
        int iIntValue = klVarA.an(str).intValue();
        boolean zAz = klVarA.az(str);
        if (-1 != iIntValue) {
            numValueOf = Integer.valueOf(com.huawei.openalliance.ad.ppskit.constant.au.NON_PERSONALIZED.a());
            com.huawei.openalliance.ad.ppskit.constant.au auVar = com.huawei.openalliance.ad.ppskit.constant.au.PERSONALIZED;
            if (auVar.a() == iIntValue) {
                numValueOf = Integer.valueOf(auVar.a());
            }
        }
        builder2.c(numValueOf);
        if (zAz) {
            builder2.b((Integer) 1);
        } else {
            builder2.b((Integer) 0);
        }
        builder.a(arrayList).h(1).b(4).a(new App(context, str)).a(1).c(dh.a(context, 1)).d(dh.b(context, 1)).a(builder2.a()).a(false);
        builder.c(str);
        Integer numQ = ConfigSpHandler.a(context).Q();
        int iIntValue2 = numQ.intValue();
        boolean zAe = klVarA.ae(str);
        lw.b(f18279b, "linkedSupport %s, linkedEnable %s", numQ, Boolean.valueOf(zAe));
        if (iIntValue2 == 1 && zAe) {
            builder.e((Integer) 1);
        }
        int iAi = klVarA.ai(str);
        if (iAi == 4) {
            builder.a(com.huawei.openalliance.ad.ppskit.handlers.af.a(context).aj(str));
        } else {
            builder.a(iAi);
        }
        return builder.n();
    }
}
