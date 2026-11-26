package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.server.AppConfigRsp;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public abstract class bs extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f14062b = 31;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f14063c = 4;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f14064d = "splashmode";

    public bs(String str) {
        super(str);
    }

    private void a(final Context context, final Integer num, final Integer num2) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.bs.1
            @Override // java.lang.Runnable
            public void run() {
                ip ipVarA = im.a(context, com.huawei.openalliance.ad.ppskit.constant.aw.hr);
                ip ipVarA2 = im.a(context, com.huawei.openalliance.ad.ppskit.constant.aw.hq);
                ip ipVarA3 = im.a(context, com.huawei.openalliance.ad.ppskit.constant.aw.hs);
                Integer num3 = num;
                if (num3 != null) {
                    long jIntValue = ((long) num3.intValue()) * 1048576;
                    long jA = ipVarA.a(context);
                    if (jA > 0 && jA != jIntValue) {
                        ipVarA.a(context, jIntValue);
                    }
                    long jA2 = ipVarA2.a(context);
                    if (jA2 > 0 && jA2 != jIntValue) {
                        ipVarA2.a(context, jIntValue);
                    }
                    long jA3 = ipVarA3.a(context);
                    if (jA3 > 0 && jA3 != jIntValue) {
                        ipVarA3.a(context, jIntValue);
                    }
                }
                if (num2 != null) {
                    int iB = ipVarA.b(context);
                    if (iB > 0 && iB != num2.intValue()) {
                        ipVarA.a(context, num2.intValue());
                    }
                    int iB2 = ipVarA2.b(context);
                    if (iB2 > 0 && iB2 != num2.intValue()) {
                        ipVarA2.a(context, num2.intValue());
                    }
                    int iB3 = ipVarA3.b(context);
                    if (iB3 <= 0 || iB3 == num2.intValue()) {
                        return;
                    }
                    ipVarA3.a(context, num2.intValue());
                }
            }
        });
    }

    /* JADX WARN: Code duplicated, block: B:27:0x008b  */
    /* JADX WARN: Code duplicated, block: B:28:0x0094  */
    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) throws JSONException {
        Integer numValueOf;
        String strOptString;
        String strOptString2;
        List<String> list;
        Pair<AppConfigRsp, String> pairA;
        String str4;
        String strC;
        String str5;
        if (de.a(str3)) {
            strC = c();
            str5 = "adId is empty, please check it!";
        } else {
            if (lw.a()) {
                lw.a(c(), "callerSdkVersion: %s", str2);
            }
            String[] strArrSplit = str2.split("\\.");
            if (strArrSplit.length >= 4) {
                AppConfigRsp appConfigRsp = null;
                try {
                    JSONObject jSONObject = new JSONObject(str3);
                    String strOptString3 = jSONObject.optString("slotid");
                    numValueOf = Integer.valueOf(jSONObject.optInt("sdk_type"));
                    try {
                        strOptString = jSONObject.optString("uiEngineVer");
                        try {
                            strOptString2 = jSONObject.optString("sha256");
                            try {
                                list = (List) bq.b(context, jSONObject.optString("blackIdList"), List.class, new Class[0]);
                                str3 = strOptString3;
                            } catch (Throwable unused) {
                                list = null;
                            }
                        } catch (Throwable unused2) {
                            strOptString2 = null;
                        }
                    } catch (Throwable unused3) {
                        strOptString = null;
                        strOptString2 = strOptString;
                        list = null;
                        fe feVar = new fe(str3, numValueOf, strOptString, strOptString2);
                        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
                        pairA = com.huawei.openalliance.ad.ppskit.handlers.z.a(context).a(str, str2, feVar);
                        if (pairA != null) {
                            appConfigRsp = (AppConfigRsp) pairA.first;
                            str4 = (String) pairA.second;
                        } else {
                            str4 = null;
                        }
                        if (appConfigRsp != null) {
                        }
                        if (appConfigRsp != null) {
                        }
                        bk.a(dVar, this.f14037a, -1, "");
                        return;
                    }
                } catch (Throwable unused4) {
                    numValueOf = null;
                    strOptString = null;
                }
                fe feVar2 = new fe(str3, numValueOf, strOptString, strOptString2);
                kl klVarA2 = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
                pairA = com.huawei.openalliance.ad.ppskit.handlers.z.a(context).a(str, str2, feVar2);
                if (pairA != null) {
                    appConfigRsp = (AppConfigRsp) pairA.first;
                    str4 = (String) pairA.second;
                } else {
                    str4 = null;
                }
                if (appConfigRsp != null || appConfigRsp.responseCode != 0 || 200 != appConfigRsp.i() || TextUtils.isEmpty(str4)) {
                    if (appConfigRsp != null || 206 != appConfigRsp.i()) {
                        bk.a(dVar, this.f14037a, -1, "");
                        return;
                    }
                    bk.a(dVar, this.f14037a, 200, bq.a(appConfigRsp));
                    klVarA2.b(str, System.currentTimeMillis());
                    lw.b(c(), "service config is no change");
                    return;
                }
                klVarA2.a(str, appConfigRsp, false);
                JSONObject jSONObject2 = new JSONObject(str4);
                if (Integer.parseInt(strArrSplit[2]) < 31 && appConfigRsp.g() != null && appConfigRsp.g().intValue() == 3) {
                    jSONObject2 = jSONObject2.put(f14064d, 2);
                }
                bk.a(dVar, this.f14037a, 200, jSONObject2.toString());
                jw jwVarA = ConfigSpHandler.a(context);
                jwVarA.a(appConfigRsp.J());
                im.a(context, com.huawei.openalliance.ad.ppskit.constant.aw.hr).b(context, jwVarA.J().longValue());
                im.a(context, com.huawei.openalliance.ad.ppskit.constant.aw.hq).b(context, jwVarA.J().longValue());
                im.a(context, com.huawei.openalliance.ad.ppskit.constant.aw.hs).b(context, jwVarA.J().longValue());
                if (!com.huawei.openalliance.ad.ppskit.utils.al.d(context)) {
                    jwVarA.a(appConfigRsp.S());
                    Integer numS = appConfigRsp.S();
                    Integer numR = appConfigRsp.R();
                    jwVarA.f(numR);
                    jwVarA.e(numS);
                    a(context, numS, numR);
                }
                jwVarA.s(appConfigRsp.W());
                com.huawei.openalliance.ad.ppskit.handlers.ak.a(context).a(str, appConfigRsp.ao(), list);
                com.huawei.openalliance.ad.ppskit.handlers.ak.a(context).a(str, appConfigRsp.ar());
                return;
            }
            strC = c();
            str5 = "sdkVersion is wrong, please check it!";
        }
        lw.d(strC, str5);
    }

    public abstract String c();
}
