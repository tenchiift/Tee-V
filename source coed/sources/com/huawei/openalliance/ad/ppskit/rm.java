package com.huawei.openalliance.ad.ppskit;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.Uri;
import android.text.TextUtils;
import com.huawei.hms.framework.common.hianalytics.WiseOpenHianalyticsData;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dm;
import java.util.Calendar;

/* JADX INFO: loaded from: classes3.dex */
public class rm {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17516a = "TvSplashReqRegisterEntr";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f17517b = 120;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f17518c = "com.huawei.android.ppskit.CHCHE_AD_ACTION";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static volatile BroadcastReceiver f17519d;

    public static class a extends BroadcastReceiver {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static final String f17520a = "CacheAdTriggerReceiver";

        @Override // android.content.BroadcastReceiver
        public void onReceive(final Context context, Intent intent) {
            try {
                if (TextUtils.equals(rm.f17518c, intent.getAction())) {
                    rm.b(context, rm.f17518c);
                }
                if (dm.a(Calendar.getInstance().get(11))) {
                    lw.b(f17520a, "currently is rest, not request");
                    return;
                }
                long jA = com.huawei.openalliance.ad.ppskit.utils.cq.a(120) * 1000;
                lw.a(f17520a, "CacheAdTriggerReceiver delay: %s", Long.valueOf(jA));
                com.huawei.openalliance.ad.ppskit.utils.by.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.rm.a.1
                    @Override // java.lang.Runnable
                    public void run() {
                        lw.b(a.f17520a, "CacheAdTriggerReceiver trigger");
                        rl.a(context).a();
                        new tn(context).a((tn.a) null);
                    }
                }, jA);
            } catch (RuntimeException e10) {
                androidx.appcompat.view.menu.r.h(e10, "onReceive ", f17520a);
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("onReceive ex: ", f17520a, th2);
            }
        }
    }

    public static void a(Context context) {
        lw.b(f17516a, "start");
        if (!dh.j(context) || !com.huawei.openalliance.ad.ppskit.utils.ag.a(context).b()) {
            lw.b(f17516a, "register failed, mainProcess: %s", Boolean.valueOf(dh.j(context)));
        } else {
            c(context);
            b(context, f17518c);
        }
    }

    public static void a(Context context, Integer num, Integer num2) {
        if (num == null || num.equals(num2)) {
            return;
        }
        lw.b(f17516a, "cache interval changed, restart");
        b(context);
        a(context);
    }

    public static void b(Context context) {
        lw.b(f17516a, "stop");
        d(context);
        re.a(context, f17518c);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(Context context, String str) {
        re.a(context, str);
        Intent intent = new Intent(str, Uri.parse("package:"));
        intent.setPackage(context.getPackageName());
        re.a(context, intent, ConfigSpHandler.a(context).av() * 60000, com.huawei.openalliance.ad.ppskit.constant.ct.f14581l);
    }

    private static void c(Context context) {
        String str;
        try {
            d(context);
            if (f17519d == null) {
                f17519d = new a();
            }
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction(f17518c);
            intentFilter.addDataScheme(WiseOpenHianalyticsData.UNION_PACKAGE);
            lw.b(f17516a, "register receiver");
            context.registerReceiver(f17519d, intentFilter, com.huawei.openalliance.ad.ppskit.constant.aw.f14297hb, null);
        } catch (IllegalStateException unused) {
            str = "registerReceiver IllegalStateException";
            lw.c(f17516a, str);
        } catch (Throwable unused2) {
            str = "registerReceiver Exception";
            lw.c(f17516a, str);
        }
    }

    private static void d(Context context) {
        String str;
        if (dh.l(context)) {
            try {
                lw.b(f17516a, "unregister receiver");
                if (f17519d != null) {
                    context.unregisterReceiver(f17519d);
                    f17519d = null;
                }
            } catch (IllegalStateException unused) {
                str = "unregisterReceiver IllegalStateException";
                lw.c(f17516a, str);
            } catch (Throwable unused2) {
                str = "unregisterReceiver exception";
                lw.c(f17516a, str);
            }
        }
    }
}
