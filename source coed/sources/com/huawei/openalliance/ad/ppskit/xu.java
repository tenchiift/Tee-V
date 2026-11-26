package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.utils.dd;
import com.huawei.openalliance.ad.ppskit.utils.de;

/* JADX INFO: loaded from: classes3.dex */
public class xu {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f20213a = "pps_oaid_c";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f20214b = "OaidProviderUtil";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f20215c = "content";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f20216d = "com.huawei.hwid.pps.apiprovider";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f20217e = "/oaid/query";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f20218f = "/oaid_scp/get";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final Uri f20219g = new Uri.Builder().scheme("content").authority("com.huawei.hwid.pps.apiprovider").path("/oaid/query").build();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final Uri f20220h = new Uri.Builder().scheme("content").authority("com.huawei.hwid.pps.apiprovider").path("/oaid_scp/get").build();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f20221i = "00000000-0000-0000-0000-000000000000";
    private static final String j = "oaid";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final String f20222k = "limit_track";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final String f20223l = "op_wk";

    public static Pair<String, Boolean> a(Context context) {
        Cursor cursorB;
        if (context != null) {
            Uri uri = f20219g;
            if (a(context, uri)) {
                try {
                    cursorB = com.huawei.openalliance.ad.ppskit.utils.ay.b(context, uri);
                    if (cursorB != null) {
                        try {
                            if (cursorB.moveToFirst()) {
                                int columnIndexOrThrow = cursorB.getColumnIndexOrThrow(j);
                                int columnIndexOrThrow2 = cursorB.getColumnIndexOrThrow(f20222k);
                                String string = cursorB.getString(columnIndexOrThrow);
                                Pair<String, Boolean> pair = new Pair<>(string, Boolean.valueOf(de.d(string, "00000000-0000-0000-0000-000000000000") ? true : Boolean.valueOf(cursorB.getString(columnIndexOrThrow2)).booleanValue()));
                                dd.a(cursorB);
                                return pair;
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            try {
                                lw.c(f20214b, "query oaid via provider ex: %s", th.getClass().getSimpleName());
                                return new Pair<>("00000000-0000-0000-0000-000000000000", Boolean.TRUE);
                            } finally {
                                dd.a(cursorB);
                            }
                        }
                    }
                    Pair<String, Boolean> pair2 = new Pair<>("00000000-0000-0000-0000-000000000000", Boolean.TRUE);
                    dd.a(cursorB);
                    return pair2;
                } catch (Throwable th3) {
                    th = th3;
                    cursorB = null;
                }
            }
        }
        return new Pair<>("00000000-0000-0000-0000-000000000000", Boolean.TRUE);
    }

    public static Pair<String, Boolean> a(final Context context, String str) {
        if (context == null || !a(context, f20220h) || TextUtils.isEmpty(str)) {
            return null;
        }
        final com.huawei.openalliance.ad.ppskit.utils.cw.a aVarA = com.huawei.openalliance.ad.ppskit.utils.cw.a.a(context);
        String strG = aVarA.g();
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.xu.1
            @Override // java.lang.Runnable
            public void run() {
                if (com.huawei.openalliance.ad.ppskit.handlers.af.a(context).A(context.getPackageName(), com.huawei.openalliance.ad.ppskit.constant.cp.f14556b)) {
                    lw.a(xu.f20214b, "within oaid key time interval.");
                    return;
                }
                String strD = xu.d(context);
                if (lw.a()) {
                    lw.a(xu.f20214b, "async get remote key: %s", de.l(strD));
                }
                aVarA.h(strD);
            }
        });
        if (TextUtils.isEmpty(strG)) {
            lw.a(f20214b, "scp is empty");
            return null;
        }
        String strA = com.huawei.openalliance.ad.ppskit.utils.cw.a(str, strG);
        if (!TextUtils.isEmpty(strA)) {
            return new Pair<>(strA, Boolean.valueOf("00000000-0000-0000-0000-000000000000".equalsIgnoreCase(strA)));
        }
        lw.a(f20214b, "decrypt oaid failed.");
        return null;
    }

    public static boolean a(Context context, Uri uri) {
        Integer numA;
        if (context == null || uri == null || (numA = com.huawei.openalliance.ad.ppskit.utils.n.a(context)) == null || 30462100 > numA.intValue()) {
            return false;
        }
        return com.huawei.openalliance.ad.ppskit.utils.ay.a(context, uri);
    }

    public static boolean b(Context context) {
        return a(context, f20219g);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String d(Context context) {
        Object th2;
        Cursor cursorB;
        if (context == null) {
            return "";
        }
        try {
            com.huawei.openalliance.ad.ppskit.handlers.af.a(context).z(context.getPackageName(), com.huawei.openalliance.ad.ppskit.constant.cp.f14556b);
            cursorB = com.huawei.openalliance.ad.ppskit.utils.ay.b(context, f20220h);
            if (cursorB != null) {
                try {
                    if (cursorB.moveToFirst()) {
                        String string = cursorB.getString(cursorB.getColumnIndexOrThrow(f20223l));
                        dd.a(cursorB);
                        return string;
                    }
                } catch (Throwable th3) {
                    th2 = th3;
                    try {
                        lw.c(f20214b, "get remote key ex: %s", th2.getClass().getSimpleName());
                        return "";
                    } finally {
                        dd.a(cursorB);
                    }
                }
            }
            dd.a(cursorB);
            return null;
        } catch (Throwable th4) {
            th2 = th4;
            cursorB = null;
        }
    }
}
