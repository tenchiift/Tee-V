package com.huawei.openalliance.ad.constant;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.ads.ec;
import com.huawei.hms.ads.ex;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class cu {
    private static final String B = "com.huawei.fastapp.dev";
    private static final String[] C;
    private static final String Code = "WhiteListPkgList";
    private static final String D = "com.huawei.browser";
    private static final String[] F;
    private static final String[] I;
    private static final String[] L;
    private static final String S = "com.hihonor.fastapp";
    private static final String V = "com.huawei.appmarket";
    private static final String Z = "com.huawei.fastapp";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13270a = "com.hicloud.browser";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String[] f13271b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f13272c = "com.android.browser";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String[] f13273d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f13274e = "com.hihonor.browser";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String[] f13275f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final Map<String, List<String>> f13276g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f13277h = "com.petal.litegames";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String[] f13278i;

    static {
        String[] strArr = {"ffe391e0ea186d0734ed601e4e70e3224b7309d48e2075bac46d8c667eae7212", "3baf59a2e5331c30675fab35ff5fff0d116142d3d4664f1c3cb804068b40614f"};
        I = strArr;
        String[] strArr2 = {"b92825c2bd5d6d6d1e7f39eecd17843b7d9016f611136b75441bc6f4d3f00f05", "59321357AB0A6BACBE3D32665B0084DCBB709B1D234EC684431AAEC5A0F0B8B1"};
        C = strArr2;
        String[] strArr3 = {w.aZ};
        F = strArr3;
        String[] strArr4 = {w.f13329bb};
        L = strArr4;
        String[] strArr5 = {w.f13331bd};
        f13271b = strArr5;
        String[] strArr6 = {"bbe2ff269828a0d922498ee87f65afe769c27d62f489d5c19b9cc6c444c80811", "d8a4db56b7ebc39fe5f3004215f0e0decb43b9cfcbe9b2d948383fedd434e7d9", w.f13329bb};
        f13273d = strArr6;
        String[] strArr7 = {"22dcb04cfaa28f382b613794eba4441a8bcb1dbc8576776f1b1e6a457b00d449"};
        f13275f = strArr7;
        HashMap map = new HashMap();
        f13276g = map;
        String[] strArr8 = {"A9436644E0BD71FF512C63839F8AC27114399F36956958688555DFCC63257EDE"};
        f13278i = strArr8;
        map.put(f13274e, Arrays.asList(strArr7));
        map.put(f13272c, Arrays.asList(strArr6));
        map.put("com.huawei.browser", Arrays.asList(strArr4));
        map.put("com.huawei.appmarket", Arrays.asList(strArr));
        map.put("com.huawei.hwid", Arrays.asList("b92825c2bd5d6d6d1e7f39eecd17843b7d9016f611136b75441bc6f4d3f00f05"));
        map.put("com.huawei.hwid.tv", Arrays.asList(al.C));
        map.put("com.huawei.hms", Arrays.asList(al.B));
        map.put("com.huawei.fastapp", Arrays.asList(strArr2));
        map.put("com.huawei.fastapp.dev", Arrays.asList(strArr2));
        map.put("com.hihonor.fastapp", Arrays.asList(strArr3));
        map.put("com.hicloud.browser", Arrays.asList(strArr5));
        map.put(f13277h, Arrays.asList(strArr8));
    }

    public static boolean Code(Context context, String str, String str2) {
        boolean zCode = Code(str, str2);
        return !zCode ? V(context, str, str2) : zCode;
    }

    public static boolean Code(String str, String str2) {
        if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2)) {
            return Code(f13276g.get(str), str2);
        }
        ex.Z(Code, "inWhiteList invalid input");
        return false;
    }

    private static boolean Code(List<String> list, String str) {
        if (list == null) {
            return false;
        }
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            if (str.equalsIgnoreCase(it.next())) {
                return true;
            }
        }
        return false;
    }

    private static boolean V(Context context, String str, String str2) {
        String str3;
        String strCode = ec.Code(context).Code();
        if (TextUtils.isEmpty(strCode)) {
            str3 = "inTrustAppList trustAppList is empty";
        } else {
            com.huawei.openalliance.ad.beans.metadata.b bVar = (com.huawei.openalliance.ad.beans.metadata.b) com.huawei.openalliance.ad.utils.aa.V(strCode, com.huawei.openalliance.ad.beans.metadata.b.class, new Class[0]);
            if (bVar == null) {
                str3 = "inTrustAppList toObjectNoException is null";
            } else {
                Map<String, List<String>> mapCode = bVar.Code();
                if (mapCode == null) {
                    str3 = "inTrustAppList map is null";
                } else {
                    List<String> list = mapCode.get(str);
                    if (list != null) {
                        return Code(list, str2);
                    }
                    str3 = "inTrustAppList signList is null";
                }
            }
        }
        ex.V(Code, str3);
        return false;
    }
}
