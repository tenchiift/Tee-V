package com.huawei.openalliance.ad.ppskit.constant;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.TrustAppList;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class ga {
    private static final String[] A;
    private static final String B = "com.huawei.mycenter";
    private static final String[] C;
    private static final String D = "com.huawei.hwvplayer";
    private static final String[] E;
    private static final String F = "com.huawei.hifolder";
    private static final String[] G;
    private static final String H = "com.huawei.appmarket";
    private static final String[] I;
    private static final String J = "com.huawei.hwid";
    private static final String[] K;
    private static final String L = "com.huawei.hwid.tv";
    private static final String[] M;
    private static final String N = "com.huawei.hms";
    private static final String[] O;
    private static final String P = "com.huawei.fastapp";
    private static final String[] Q;
    private static final String R = "com.hihonor.fastapp";
    private static final String[] S;
    private static final String T = "com.huawei.fastapp.dev";
    private static final String[] U;
    private static final String V = "com.huawei.discover";
    private static final String[] W;
    private static final String X = "com.hicloud.browser";
    private static final String[] Y;
    private static final String Z = "com.hihonor.browser";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15097a = "WhiteListPkgList";

    /* JADX INFO: renamed from: aa, reason: collision with root package name */
    private static final String[] f15098aa;

    /* JADX INFO: renamed from: ab, reason: collision with root package name */
    private static final String f15099ab = "com.petal.litegames";

    /* JADX INFO: renamed from: ac, reason: collision with root package name */
    private static final String[] f15100ac;

    /* JADX INFO: renamed from: ad, reason: collision with root package name */
    private static final String f15101ad = "com.huawei.himovie.tv";

    /* JADX INFO: renamed from: ae, reason: collision with root package name */
    private static final String[] f15102ae;

    /* JADX INFO: renamed from: af, reason: collision with root package name */
    private static final String f15103af = "com.huawei.appmarket.tv";

    /* JADX INFO: renamed from: ag, reason: collision with root package name */
    private static final String[] f15104ag;

    /* JADX INFO: renamed from: ah, reason: collision with root package name */
    private static final String f15105ah = "com.huawei.music.bigscreen";
    private static final String[] ai;
    private static final String aj = "com.huawei.fastapptv";
    private static final String[] ak;
    private static final String al = "com.huawei.hidisk";
    private static final String[] am;
    private static final Map<String, List<String>> an;
    private static final List<String> ao;
    private static final Map<String, List<String>> ap;
    private static final Map<String, List<String>> aq;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15106b = "com.huawei.intelligent";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String[] f15107c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f15108d = "com.android.mediacenter";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String[] f15109e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f15110f = "com.huawei.hwvplayer.youku";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String[] f15111g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f15112h = "com.huawei.himovie";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String[] f15113i;
    private static final String j = "com.huawei.hiskytone";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final String[] f15114k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final String f15115l = "com.huawei.health";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final String[] f15116m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final String f15117n = "com.huawei.wallet";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static final String[] f15118o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static final String f15119p = "com.android.calendar";

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final String[] f15120q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static final String f15121r = "com.huawei.android.totemweather";

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private static final String[] f15122s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private static final String f15123t = "com.huawei.android.thememanager";
    private static final String[] u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private static final String f15124v = "com.android.browser";

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private static final String[] f15125w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private static final String f15126x = "com.vmall.client";

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private static final String[] f15127y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private static final String f15128z = "com.huawei.browser";

    static {
        String[] strArr = {com.huawei.openalliance.ad.constant.w.f13329bb};
        f15107c = strArr;
        String[] strArr2 = {"b92825c2bd5d6d6d1e7f39eecd17843b7d9016f611136b75441bc6f4d3f00f05"};
        f15109e = strArr2;
        String[] strArr3 = {"7031f6af3a934c09ba00f0196c68e7a0e6f2f948a2db7becb3b15c303cf02bde"};
        f15111g = strArr3;
        String[] strArr4 = {"b92825c2bd5d6d6d1e7f39eecd17843b7d9016f611136b75441bc6f4d3f00f05", "595103FD70B6793C64D85343D1549CC7AD4F508F0D310F19D07A50A1C2CE7BA4"};
        f15113i = strArr4;
        String[] strArr5 = {"b92825c2bd5d6d6d1e7f39eecd17843b7d9016f611136b75441bc6f4d3f00f05"};
        f15114k = strArr5;
        String[] strArr6 = {"b92825c2bd5d6d6d1e7f39eecd17843b7d9016f611136b75441bc6f4d3f00f05"};
        f15116m = strArr6;
        String[] strArr7 = {"b92825c2bd5d6d6d1e7f39eecd17843b7d9016f611136b75441bc6f4d3f00f05"};
        f15118o = strArr7;
        String[] strArr8 = {"2771bcfe40c0f6194ce52701daad4efa0f8c380c844e83081e4592f0b13163e5"};
        f15120q = strArr8;
        String[] strArr9 = {"50787dff857ccc7423352c5273275ad14b21f2b977ca3c124cf4684c1a9bc05c"};
        f15122s = strArr9;
        String[] strArr10 = {com.huawei.openalliance.ad.constant.w.f13329bb};
        u = strArr10;
        String[] strArr11 = {"bbe2ff269828a0d922498ee87f65afe769c27d62f489d5c19b9cc6c444c80811", "d8a4db56b7ebc39fe5f3004215f0e0decb43b9cfcbe9b2d948383fedd434e7d9", com.huawei.openalliance.ad.constant.w.f13329bb};
        f15125w = strArr11;
        String[] strArr12 = {"0a612d7aac96ac5d85f1c4a3768dd3ca7032681bae68e0dd7009bd25ad1fa3a0"};
        f15127y = strArr12;
        String[] strArr13 = {com.huawei.openalliance.ad.constant.w.f13329bb};
        A = strArr13;
        String[] strArr14 = {com.huawei.openalliance.ad.constant.w.f13329bb};
        C = strArr14;
        String[] strArr15 = {"7031f6af3a934c09ba00f0196c68e7a0e6f2f948a2db7becb3b15c303cf02bde"};
        E = strArr15;
        String[] strArr16 = {com.huawei.openalliance.ad.constant.w.f13329bb};
        G = strArr16;
        String[] strArr17 = {"ffe391e0ea186d0734ed601e4e70e3224b7309d48e2075bac46d8c667eae7212", "3baf59a2e5331c30675fab35ff5fff0d116142d3d4664f1c3cb804068b40614f"};
        I = strArr17;
        String[] strArr18 = {"b92825c2bd5d6d6d1e7f39eecd17843b7d9016f611136b75441bc6f4d3f00f05"};
        K = strArr18;
        String[] strArr19 = {com.huawei.openalliance.ad.constant.al.C};
        M = strArr19;
        String[] strArr20 = {com.huawei.openalliance.ad.constant.al.B};
        O = strArr20;
        String[] strArr21 = {"b92825c2bd5d6d6d1e7f39eecd17843b7d9016f611136b75441bc6f4d3f00f05", "59321357AB0A6BACBE3D32665B0084DCBB709B1D234EC684431AAEC5A0F0B8B1"};
        Q = strArr21;
        String[] strArr22 = {com.huawei.openalliance.ad.constant.w.aZ};
        S = strArr22;
        U = new String[]{"b92825c2bd5d6d6d1e7f39eecd17843b7d9016f611136b75441bc6f4d3f00f05"};
        String[] strArr23 = {"fb87009b7de1fbee3d19e853f449103633c420ecc0717549cfd0fb9262a544fa"};
        W = strArr23;
        String[] strArr24 = {com.huawei.openalliance.ad.constant.w.f13331bd};
        Y = strArr24;
        String[] strArr25 = {"22dcb04cfaa28f382b613794eba4441a8bcb1dbc8576776f1b1e6a457b00d449"};
        f15098aa = strArr25;
        String[] strArr26 = {"A9436644E0BD71FF512C63839F8AC27114399F36956958688555DFCC63257EDE"};
        f15100ac = strArr26;
        String[] strArr27 = {"18dd69e7e187401aff81e8dccf6b44fc75b7badb1b9fccfdb14242ff1edce7b1"};
        f15102ae = strArr27;
        String[] strArr28 = {"ce1ef7188f820973c191227d95d54311ed3a65ec83e37009e898a1c058bbc775"};
        f15104ag = strArr28;
        String[] strArr29 = {"483ad05d7c0832e16116c42a2617d4b73803e6f94eb64f638c8001d4491c94ef"};
        ai = strArr29;
        String[] strArr30 = {"59321357ab0a6bacbe3d32665b0084dcbb709b1d234ec684431aaec5a0f0b8b1"};
        ak = strArr30;
        String[] strArr31 = {"35ee6832a80d8552eef38408a504f169d27564b87d3bd7a3b0779bee68a57df4"};
        am = strArr31;
        HashMap map = new HashMap();
        an = map;
        ao = new ArrayList();
        HashMap map2 = new HashMap();
        ap = map2;
        HashMap map3 = new HashMap();
        aq = map3;
        map.put("com.huawei.intelligent", Arrays.asList(strArr));
        map.put(f15108d, Arrays.asList(strArr2));
        map.put(f15110f, Arrays.asList(strArr3));
        map.put(f15112h, Arrays.asList(strArr4));
        map.put(j, Arrays.asList(strArr5));
        map.put(f15115l, Arrays.asList(strArr6));
        map.put(f15117n, Arrays.asList(strArr7));
        map.put(f15119p, Arrays.asList(strArr8));
        map.put(f15121r, Arrays.asList(strArr9));
        map.put(f15123t, Arrays.asList(strArr10));
        map.put(f15124v, Arrays.asList(strArr11));
        map.put(f15126x, Arrays.asList(strArr12));
        map.put("com.huawei.browser", Arrays.asList(strArr13));
        map.put(B, Arrays.asList(strArr14));
        map.put(D, Arrays.asList(strArr15));
        map.put(F, Arrays.asList(strArr16));
        map.put("com.huawei.appmarket", Arrays.asList(strArr17));
        map.put("com.huawei.hwid", Arrays.asList(strArr18));
        map.put("com.huawei.hwid.tv", Arrays.asList(strArr19));
        map.put("com.huawei.hms", Arrays.asList(strArr20));
        map.put("com.huawei.fastapp", Arrays.asList(strArr21));
        map.put("com.hihonor.fastapp", Arrays.asList(strArr22));
        map.put("com.huawei.fastapp.dev", Arrays.asList(strArr21));
        map.put(V, Arrays.asList(strArr23));
        map.put("com.hicloud.browser", Arrays.asList(strArr24));
        map.put(Z, Arrays.asList(strArr25));
        map.put(f15099ab, Arrays.asList(strArr26));
        map2.put("com.huawei.intelligent", Arrays.asList(strArr));
        map2.put(f15108d, Arrays.asList(strArr2));
        map2.put(f15110f, Arrays.asList(strArr3));
        map2.put(f15112h, Arrays.asList(strArr4));
        map2.put(j, Arrays.asList(strArr5));
        map2.put(f15115l, Arrays.asList(strArr6));
        map2.put(f15117n, Arrays.asList(strArr7));
        map2.put(f15121r, Arrays.asList(strArr9));
        map2.put(f15123t, Arrays.asList(strArr10));
        map2.put(f15126x, Arrays.asList(strArr12));
        map2.put(B, Arrays.asList(strArr14));
        map2.put(D, Arrays.asList(strArr15));
        map2.put("com.huawei.appmarket", Arrays.asList(strArr17));
        map2.put("com.huawei.hwid", Arrays.asList(strArr18));
        map2.put("com.huawei.hwid.tv", Arrays.asList(strArr19));
        map2.put("com.huawei.hms", Arrays.asList(strArr20));
        map2.put(V, Arrays.asList(strArr23));
        map3.put(f15101ad, Arrays.asList(strArr27));
        map3.put(f15103af, Arrays.asList(strArr28));
        map3.put(al, Arrays.asList(strArr31));
        map3.put("com.huawei.hwid.tv", Arrays.asList(strArr19));
        map3.put(f15121r, Arrays.asList(strArr9));
        map3.put(f15105ah, Arrays.asList(strArr29));
        map3.put(aj, Arrays.asList(strArr30));
    }

    public static boolean a(Context context, String str) {
        return com.huawei.openalliance.ad.ppskit.utils.aw.c(context, str) && ao.contains(str);
    }

    public static boolean a(Context context, String str, String str2) {
        boolean zA = a(str, str2);
        return !zA ? b(context, str, str2) : zA;
    }

    public static boolean a(String str, String str2) {
        return a(str, str2, an.get(str));
    }

    public static boolean a(String str, String str2, List<String> list) {
        if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2)) {
            return a(list, str2);
        }
        lw.d(f15097a, "inWhiteList invalid input");
        return false;
    }

    public static boolean a(List<String> list, String str) {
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

    private static boolean b(Context context, String str, String str2) {
        String str3;
        String strBD = af.a(context).bD(context.getPackageName());
        if (TextUtils.isEmpty(strBD)) {
            str3 = "inTrustAppList trustAppList is empty";
        } else {
            TrustAppList trustAppList = (TrustAppList) com.huawei.openalliance.ad.ppskit.utils.bq.b(strBD, TrustAppList.class, new Class[0]);
            if (trustAppList == null) {
                str3 = "inTrustAppList toObjectNoException is null";
            } else {
                Map<String, List<String>> mapA = trustAppList.a();
                if (mapA == null) {
                    str3 = "inTrustAppList map is null";
                } else {
                    List<String> list = mapA.get(str);
                    if (list != null) {
                        return a(list, str2);
                    }
                    str3 = "inTrustAppList signList is null";
                }
            }
        }
        lw.b(f15097a, str3);
        return false;
    }

    public static boolean b(String str, String str2) {
        return a(str, str2, ap.get(str));
    }

    public static boolean c(String str, String str2) {
        return a(str, str2, aq.get(str));
    }
}
