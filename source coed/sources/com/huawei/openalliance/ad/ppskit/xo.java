package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.content.IntentFilter;
import android.database.Cursor;
import android.net.Uri;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.constant.a;
import com.huawei.openalliance.ad.ppskit.utils.dd;

/* JADX INFO: loaded from: classes3.dex */
public class xo {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20155a = "MediaGroupIdUtils";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f20156b = "content://com.huawei.hms.ads.brain.open/groupid/query";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f20157c = "group_id";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f20158d = "com.huawei.hms.permission.INNER_BROADCAST";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f20159e = "code";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static volatile boolean f20160f;

    public static Pair<String, Integer> a(Context context) {
        e(context);
        com.huawei.openalliance.ad.ppskit.utils.cp cpVarA = com.huawei.openalliance.ad.ppskit.utils.cp.a(context);
        String strR = cpVarA.R();
        int iAa = cpVarA.aa();
        lw.a(f20155a, "get groupId: %s", com.huawei.openalliance.ad.ppskit.utils.dp.a(strR));
        lw.b(f20155a, "get grpIdStatusCode: %s", Integer.valueOf(iAa));
        return new Pair<>(strR, Integer.valueOf(iAa));
    }

    public static void b(final Context context) {
        com.huawei.openalliance.ad.ppskit.utils.by.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.xo.2
            @Override // java.lang.Runnable
            public void run() {
                com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.xo.2.1
                    @Override // java.lang.Runnable
                    public void run() {
                        xo.g(context);
                    }
                });
            }
        }, 1000L);
    }

    public static void c(Context context) {
        if (f20160f) {
            return;
        }
        lw.b(f20155a, "init");
        f20160f = true;
        if (!f(context)) {
            g(context);
        }
        i(context);
    }

    private static void e(final Context context) {
        if (f(context)) {
            return;
        }
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.xo.1
            @Override // java.lang.Runnable
            public void run() {
                xo.g(context);
            }
        });
    }

    private static boolean f(Context context) {
        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
        String packageName = context.getPackageName();
        long jBX = klVarA.bX(packageName);
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - jBX < com.huawei.openalliance.ad.ppskit.constant.aw.bv) {
            lw.a(f20155a, "update groupId too quick");
            return true;
        }
        klVarA.m(packageName, jCurrentTimeMillis);
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void g(Context context) {
        Pair<String, Integer> pairH = h(context);
        lw.a(f20155a, "update groupId: %s", com.huawei.openalliance.ad.ppskit.utils.dp.a((String) pairH.first));
        lw.b(f20155a, "update grpIdStatusCode: %s", pairH.second);
        com.huawei.openalliance.ad.ppskit.utils.cp cpVarA = com.huawei.openalliance.ad.ppskit.utils.cp.a(context);
        cpVarA.b(((Integer) pairH.second).intValue());
        cpVarA.H((String) pairH.first);
    }

    private static Pair<String, Integer> h(Context context) {
        String string = "";
        if (context == null) {
            return new Pair<>("", 1);
        }
        if (s.a(context).c()) {
            return new Pair<>("", 12);
        }
        Uri uri = Uri.parse(f20156b);
        int i10 = 11;
        if (!com.huawei.openalliance.ad.ppskit.utils.ay.a(context, uri)) {
            lw.b(f20155a, "target provider not exists");
            return new Pair<>("", 11);
        }
        Cursor cursorQuery = null;
        try {
            cursorQuery = context.getContentResolver().query(uri, null, null, null, null);
            if (cursorQuery != null && cursorQuery.moveToFirst()) {
                string = cursorQuery.getString(cursorQuery.getColumnIndex(f20157c));
                i10 = cursorQuery.getInt(cursorQuery.getColumnIndex("code"));
            }
        } catch (Throwable th2) {
            try {
                lw.d(f20155a, "getGroupId ex: %s", th2.getClass().getSimpleName());
            } finally {
                dd.a(cursorQuery);
            }
        }
        return new Pair<>(string, Integer.valueOf(i10));
    }

    private static void i(Context context) {
        try {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction(a.f14085a);
            intentFilter.addAction(a.f14086b);
            lw.b(f20155a, "register hw account receiver");
            context.registerReceiver(new wf(), intentFilter, f20158d, null);
        } catch (Throwable th2) {
            lw.b(f20155a, "register hw account receiver ex: %s", th2.getClass().getSimpleName());
        }
    }
}
