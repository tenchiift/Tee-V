package com.huawei.hms.ads;

import android.content.Context;
import android.location.Location;
import android.os.Bundle;
import android.text.TextUtils;
import com.huawei.hms.ads.data.Keyword;
import com.huawei.hms.ads.data.SearchInfo;
import com.huawei.openalliance.ad.inter.HiAd;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.regex.Pattern;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public abstract class af extends ag {
    private static final int B = -111111;
    private static final String Z = "JsbBaseAdRequest";

    public af(String str) {
        super(str);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0040  */
    /* JADX WARN: Code duplicated, block: B:19:0x0048  */
    /* JADX WARN: Code duplicated, block: B:21:0x004e  */
    /* JADX WARN: Code duplicated, block: B:22:0x0059  */
    /* JADX WARN: Code duplicated, block: B:35:0x0062 A[SYNTHETIC] */
    private SearchInfo Code(JSONObject jSONObject) {
        String[] strArrSplit;
        int length;
        int i10;
        Integer numValueOf;
        if (jSONObject == null) {
            return null;
        }
        String strOptString = jSONObject.optString(com.huawei.openalliance.ad.constant.av.ay);
        String strOptString2 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.az);
        String strOptString3 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.aA);
        ArrayList arrayList = new ArrayList();
        if (!TextUtils.isEmpty(strOptString3)) {
            String[] strArrSplit2 = strOptString3.split(",");
            if (TextUtils.isEmpty(strOptString2)) {
                strArrSplit = null;
            } else {
                strArrSplit = strOptString2.split(",");
                if (!TextUtils.isEmpty(strOptString2)) {
                    length = strArrSplit.length;
                }
                for (i10 = 0; i10 < strArrSplit2.length; i10++) {
                    if (TextUtils.isEmpty(strArrSplit2[i10])) {
                        if (length >= i10 + 1) {
                            numValueOf = Integer.valueOf(com.huawei.openalliance.ad.utils.ax.Code(strArrSplit[i10], 0));
                        } else {
                            numValueOf = null;
                        }
                        arrayList.add(new Keyword(numValueOf, strArrSplit2[i10]));
                    }
                }
            }
            length = 0;
            while (i10 < strArrSplit2.length) {
                if (TextUtils.isEmpty(strArrSplit2[i10])) {
                    if (length >= i10 + 1) {
                        numValueOf = Integer.valueOf(com.huawei.openalliance.ad.utils.ax.Code(strArrSplit[i10], 0));
                    } else {
                        numValueOf = null;
                    }
                    arrayList.add(new Keyword(numValueOf, strArrSplit2[i10]));
                }
            }
        }
        String strOptString4 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.aB);
        if (TextUtils.isEmpty(strOptString) && arrayList.isEmpty() && TextUtils.isEmpty(strOptString4)) {
            return null;
        }
        return new SearchInfo(strOptString, arrayList, strOptString4);
    }

    private void Code(Context context, String str, RequestOptions.Builder builder, AdParam.Builder builder2) {
        Integer num;
        String str2;
        String str3;
        JSONObject jSONObject = new JSONObject(str);
        int iOptInt = jSONObject.optInt(com.huawei.openalliance.ad.constant.av.f13209m, -111111);
        Integer numValueOf = Integer.valueOf(iOptInt);
        int iOptInt2 = jSONObject.optInt(com.huawei.openalliance.ad.constant.av.f13210n, -111111);
        Integer numValueOf2 = Integer.valueOf(iOptInt2);
        int iOptInt3 = jSONObject.optInt(com.huawei.openalliance.ad.constant.av.j, -111111);
        Integer numValueOf3 = Integer.valueOf(iOptInt3);
        int iOptInt4 = jSONObject.optInt(com.huawei.openalliance.ad.constant.av.f13207k, -111111);
        Integer numValueOf4 = Integer.valueOf(iOptInt4);
        int iOptInt5 = jSONObject.optInt(com.huawei.openalliance.ad.constant.av.f13208l, -111111);
        Integer numValueOf5 = Integer.valueOf(iOptInt5);
        String strOptString = jSONObject.optString(com.huawei.openalliance.ad.constant.av.f13211o);
        boolean zOptBoolean = jSONObject.optBoolean(com.huawei.openalliance.ad.constant.av.E, true);
        Boolean boolValueOf = Boolean.valueOf(zOptBoolean);
        boolean zOptBoolean2 = jSONObject.optBoolean(com.huawei.openalliance.ad.constant.av.G, true);
        int iOptInt6 = jSONObject.optInt(com.huawei.openalliance.ad.constant.av.H, 0);
        boolean zOptBoolean3 = jSONObject.optBoolean(com.huawei.openalliance.ad.constant.av.J, false);
        String strOptString2 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.O);
        String strOptString3 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.f13218w);
        String strOptString4 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.M);
        String strOptString5 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.N);
        String str4 = strOptString2;
        int iOptInt7 = jSONObject.optInt(com.huawei.openalliance.ad.constant.av.f13214r, -111111);
        String strOptString6 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.f13215s);
        String strOptString7 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.U);
        Map<String, Bundle> mapF = F(jSONObject.optString("extras"));
        App appV = V(jSONObject.optJSONObject("app"));
        Location locationI = I(str);
        SearchInfo searchInfoCode = Code(jSONObject.optJSONObject(com.huawei.openalliance.ad.constant.av.ax));
        if (builder != null) {
            if (-111111 != iOptInt) {
                builder.setTagForChildProtection(numValueOf);
            }
            if (-111111 != iOptInt2) {
                builder.setTagForUnderAgeOfPromise(numValueOf2);
            }
            if (!TextUtils.isEmpty(strOptString)) {
                builder.setAdContentClassification(strOptString);
            }
            if (-111111 != iOptInt3) {
                builder.setNonPersonalizedAd(numValueOf3);
            }
            if (-111111 != iOptInt4) {
                builder.setHwNonPersonalizedAd(numValueOf4);
            }
            if (-111111 != iOptInt5) {
                num = numValueOf5;
                builder.setThirdNonPersonalizedAd(num);
            } else {
                num = numValueOf5;
            }
            if (!TextUtils.isEmpty(str4)) {
                builder.setConsent(str4);
            }
            str4 = str4;
            if (!TextUtils.isEmpty(strOptString3)) {
                builder.setSearchTerm(strOptString3);
            }
            builder.setRequestLocation(boolValueOf);
            if (appV != null) {
                builder.setApp(appV);
            }
            if (TextUtils.isEmpty(strOptString4)) {
                str3 = strOptString4;
            } else {
                str3 = strOptString4;
                builder.setAppLang(str3);
            }
            strOptString4 = str3;
            str2 = strOptString5;
            if (!TextUtils.isEmpty(strOptString5)) {
                builder.setAppCountry(str2);
            }
            if (mapF != null) {
                builder.setExtras(mapF);
            }
            if (searchInfoCode != null) {
                builder.setSearchInfo(searchInfoCode);
            }
        } else {
            num = numValueOf5;
            str2 = strOptString5;
        }
        if (builder2 != null) {
            if (-111111 != iOptInt) {
                builder2.setTagForChildProtection(numValueOf);
            }
            if (-111111 != iOptInt2) {
                builder2.setTagForUnderAgeOfPromise(numValueOf2);
            }
            if (!TextUtils.isEmpty(strOptString)) {
                builder2.setAdContentClassification(strOptString);
            }
            if (-111111 != iOptInt3) {
                builder2.setNonPersonalizedAd(numValueOf3);
            }
            if (-111111 != iOptInt4) {
                builder2.setHwNonPersonalizedAd(numValueOf4);
            }
            if (-111111 != iOptInt5) {
                builder2.setThirdNonPersonalizedAd(num);
            }
            if (!TextUtils.isEmpty(str4)) {
                builder2.setConsent(str4);
            }
            if (!TextUtils.isEmpty(strOptString3)) {
                builder2.setSearchTerm(strOptString3);
            }
            builder2.setRequestLocation(zOptBoolean);
            if (appV != null) {
                builder2.setAppInfo(appV);
            }
            if (!TextUtils.isEmpty(strOptString4)) {
                builder2.setAppLang(strOptString4);
            }
            if (!TextUtils.isEmpty(str2)) {
                builder2.setAppCountry(str2);
            }
            if (!TextUtils.isEmpty(strOptString7)) {
                builder2.setContentBundle(Z(strOptString7));
            }
            if (locationI != null) {
                builder2.setLocation(locationI);
            }
            if (searchInfoCode != null) {
                builder2.setSearchInfo(searchInfoCode);
            }
        }
        if (-111111 != iOptInt7) {
            HiAd.getInstance(context).setBrand(iOptInt7);
        }
        HiAd.getInstance(context).setAppInstalledNotify(zOptBoolean2);
        if (iOptInt6 != 0) {
            HiAd.getInstance(context).setAppActivateStyle(iOptInt6);
        }
        HiAd.getInstance(context).setAppAutoOpenForbidden(zOptBoolean3);
        if (TextUtils.isEmpty(strOptString6)) {
            return;
        }
        HiAd.getInstance(context).setCountryCode(strOptString6);
    }

    private Map<String, Bundle> F(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        Map map = (Map) com.huawei.openalliance.ad.utils.aa.V(str, Map.class, Map.class);
        ex.Code(Z, "extras: %s", str);
        if (map == null || map.size() == 0) {
            return null;
        }
        HashMap map2 = new HashMap();
        for (Map.Entry entry : map.entrySet()) {
            if (entry != null) {
                Bundle bundle = new Bundle();
                String str2 = (String) entry.getKey();
                for (Map.Entry entry2 : ((Map) entry.getValue()).entrySet()) {
                    if (entry2 != null) {
                        bundle.putString((String) entry2.getKey(), (String) entry2.getValue());
                    }
                }
                map2.put(str2, bundle);
            }
        }
        return map2;
    }

    private App V(JSONObject jSONObject) {
        if (jSONObject == null) {
            return null;
        }
        String strOptString = jSONObject.optString("name");
        String strOptString2 = jSONObject.optString("version");
        String strOptString3 = jSONObject.optString(com.huawei.openalliance.ad.constant.av.f13220y);
        if (TextUtils.isEmpty(strOptString) && TextUtils.isEmpty(strOptString3) && TextUtils.isEmpty(strOptString2)) {
            return null;
        }
        return new App(strOptString3, strOptString, strOptString2);
    }

    public abstract void Code(Context context, String str, RemoteCallResultCallback<String> remoteCallResultCallback);

    public Location I(String str) {
        JSONObject jSONObjectOptJSONObject = new JSONObject(str).optJSONObject(com.huawei.openalliance.ad.constant.av.at);
        if (jSONObjectOptJSONObject == null) {
            return null;
        }
        String strOptString = jSONObjectOptJSONObject.optString(com.huawei.openalliance.ad.constant.av.au);
        String strOptString2 = jSONObjectOptJSONObject.optString(com.huawei.openalliance.ad.constant.av.av);
        if (TextUtils.isEmpty(strOptString) || TextUtils.isEmpty(strOptString2) || !Pattern.matches(com.huawei.openalliance.ad.constant.w.bV, strOptString) || !Pattern.matches(com.huawei.openalliance.ad.constant.w.bV, strOptString2)) {
            return null;
        }
        Location location = new Location("");
        location.setLatitude(new BigDecimal(strOptString).doubleValue());
        location.setLongitude(new BigDecimal(strOptString2).doubleValue());
        return location;
    }

    public AdParam I(Context context, String str) {
        AdParam.Builder builder = new AdParam.Builder();
        Code(context, str, (RequestOptions.Builder) null, builder);
        return builder.build();
    }

    public RequestOptions V(Context context, String str) {
        RequestOptions.Builder builder = new RequestOptions.Builder();
        Code(context, str, builder, (AdParam.Builder) null);
        return builder.build();
    }

    public String Z(String str) {
        return str;
    }

    @Override // com.huawei.hms.ads.ag, com.huawei.hms.ads.ad
    public void execute(final Context context, final String str, final RemoteCallResultCallback<String> remoteCallResultCallback) {
        com.huawei.openalliance.ad.utils.g.Code(new Runnable() { // from class: com.huawei.hms.ads.af.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    af.this.Code(context, str, remoteCallResultCallback);
                } catch (Throwable th2) {
                    ex.Code(5, af.Z, "executeInNetworkThread exception", th2);
                    ag.Code(remoteCallResultCallback, af.this.Code, -1, th2.getClass().getSimpleName() + ":" + th2.getMessage(), true);
                }
            }
        });
    }
}
