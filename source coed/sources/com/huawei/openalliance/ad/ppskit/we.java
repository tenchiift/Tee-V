package com.huawei.openalliance.ad.ppskit;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import com.huawei.hms.framework.common.hianalytics.WiseOpenHianalyticsData;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class we {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final byte[] f20038a = new byte[0];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f20039b = "GlobalInstallReceiver";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static we f20040d;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Map<BroadcastReceiver, IntentFilter> f20041c = new HashMap();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f20042e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private BroadcastReceiver f20043f = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.ppskit.we.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(final Context context, final Intent intent) {
            if (intent == null) {
                return;
            }
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.we.1.1
                @Override // java.lang.Runnable
                public void run() {
                    String action = intent.getAction();
                    for (Map.Entry entry : we.this.f20041c.entrySet()) {
                        BroadcastReceiver broadcastReceiver = (BroadcastReceiver) entry.getKey();
                        IntentFilter intentFilter = (IntentFilter) entry.getValue();
                        if (intentFilter != null && intentFilter.matchAction(action)) {
                            broadcastReceiver.onReceive(context, intent);
                        }
                    }
                }
            });
        }
    };

    private we() {
    }

    public static we a() {
        we weVar;
        synchronized (f20038a) {
            try {
                if (f20040d == null) {
                    f20040d = new we();
                }
                weVar = f20040d;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return weVar;
    }

    public void a(BroadcastReceiver broadcastReceiver, IntentFilter intentFilter) {
        if (broadcastReceiver == null) {
            return;
        }
        this.f20041c.put(broadcastReceiver, intentFilter);
    }

    public void a(Context context) {
        if (this.f20042e) {
            return;
        }
        try {
            IntentFilter intentFilter = new IntentFilter("android.intent.action.PACKAGE_REMOVED");
            intentFilter.addDataScheme(WiseOpenHianalyticsData.UNION_PACKAGE);
            context.registerReceiver(this.f20043f, intentFilter);
            this.f20042e = true;
        } catch (Throwable th2) {
            lw.c(f20039b, "registerGlobalInstallReceiver e: %s", th2.getClass().getSimpleName());
        }
    }

    public void b(Context context) {
        context.unregisterReceiver(this.f20043f);
    }
}
