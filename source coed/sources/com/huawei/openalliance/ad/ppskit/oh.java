package com.huawei.openalliance.ad.ppskit;

import a0.a;
import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.beans.base.ReqBean;
import com.huawei.openalliance.ad.ppskit.beans.server.EventReportReq;
import com.huawei.openalliance.ad.ppskit.net.http.c;
import com.huawei.openalliance.ad.ppskit.utils.az;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.j;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class oh extends c {
    private static final String A = "Authorization";
    private static final String B = "Accept-Encoding";
    private static final String C = "Content-Type";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f17219a = "POST";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f17220b = "GET";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f17221c = "application/json";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String f17222d = "User-Agent";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String f17223e = "dl-from";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final String f17224n = "HiAdHeaders";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static final String f17225o = ":";

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static final String f17226p = "X-HW-AD-Androidid";

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final String f17227q = "X-HW-AD-Sdkver";

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static final String f17228r = "X-HW-AD-Appsdkver";

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private static final String f17229s = "X-HW-AD-KitVersion";

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private static final String f17230t = "X-HW-AD-Model";
    private static final String u = "X-HW-App-Id";

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private static final String f17231v = "X-HW-AD-Pkgname";

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private static final String f17232w = "X-HW-AD-Osver";

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private static final String f17233x = "X-HW-AD-Mcc";

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private static final String f17234y = "X-HW-AD-Mnc";

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private static final String f17235z = "X-HW-AD-Oaid";
    private Context E;
    private String D = "POST";
    private boolean F = false;

    public oh(Context context) {
        this.E = context;
    }

    public static void a(Map<String, String> map) {
        map.remove(f17226p);
        map.remove(f17233x);
        map.remove(f17234y);
    }

    private String b(ReqBean reqBean) {
        String strC = reqBean.c();
        String strA = reqBean.a();
        String strValueOf = String.valueOf(System.currentTimeMillis());
        String strA2 = reqBean.a(this.E);
        String strB = reqBean.b();
        if (TextUtils.isEmpty(strA) || TextUtils.isEmpty(strA2) || TextUtils.isEmpty(strB)) {
            return null;
        }
        StringBuilder sbF = a0.g.f("Digest username=", strC, ",realm=", strA, ",nonce=");
        sbF.append(strValueOf);
        sbF.append(",response=");
        return a.c(sbF, a(strC, strA, strValueOf, strA2, strB), ",algorithm=HmacSHA256");
    }

    private void b() {
        String strG = com.huawei.openalliance.ad.ppskit.utils.ah.g();
        if (de.a(strG)) {
            return;
        }
        a(f17230t, strG.toUpperCase(Locale.ENGLISH));
    }

    private void b(String str) {
        Pair<String, Boolean> pairA = xt.a(this.E, str);
        if (pairA == null || TextUtils.isEmpty((CharSequence) pairA.first) || ((Boolean) pairA.second).booleanValue()) {
            return;
        }
        a(f17235z, (String) pairA.first);
    }

    private void b(String str, ReqBean reqBean) {
        b();
        a("Accept-Encoding", "gzip");
        String strB = b(reqBean);
        if (!TextUtils.isEmpty(strB)) {
            a(A, strB);
        }
        a("Content-Type", "application/json");
        b(str);
    }

    public String a(String str, String str2, String str3, String str4, String str5) {
        return az.a(str + ":" + str2 + ":" + j.b(str4, com.huawei.openalliance.ad.ppskit.utils.cw.a(this.E)), str3 + ":" + this.D + ":" + str5);
    }

    public void a(ReqBean reqBean) {
        a(f17229s, com.huawei.openalliance.ad.ppskit.constant.aq.f14160a);
        a(u, reqBean.c());
        b(this.E.getPackageName(), reqBean);
    }

    public void a(ReqBean reqBean, String str, String str2, String str3) {
        Pair pair;
        a(f17227q, str);
        a(f17231v, str2);
        a(f17232w, Build.VERSION.RELEASE);
        if (!TextUtils.isEmpty(str3)) {
            a(f17228r, str3);
        }
        if (this.F && !s.b(this.E) && s.a(this.E).c()) {
            String strV = com.huawei.openalliance.ad.ppskit.utils.f.v(this.E);
            if (!TextUtils.isEmpty(strV)) {
                a(f17226p, strV);
            }
        }
        Pair<Integer, Pair<String, String>> pairD = com.huawei.openalliance.ad.ppskit.handlers.a.a(this.E).d();
        if (pairD == null) {
            pairD = com.huawei.openalliance.ad.ppskit.utils.cf.f(this.E);
        }
        if (pairD != null && (pair = (Pair) pairD.second) != null) {
            a(f17233x, (String) pair.first);
            a(f17234y, (String) pair.second);
        }
        if (reqBean instanceof EventReportReq) {
            a("User-Agent", com.huawei.openalliance.ad.ppskit.utils.f.c(this.E));
        }
        b(str2, reqBean);
    }

    public void a(String str, ReqBean reqBean) {
        a(f17227q, com.huawei.openalliance.ad.ppskit.constant.aq.f14160a);
        a(u, reqBean.c());
        b(str, reqBean);
    }

    public void a(boolean z10) {
        this.F = z10;
    }
}
