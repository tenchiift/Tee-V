package com.huawei.openalliance.ad.ppskit;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static i f16095a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final byte[] f16096b = new byte[0];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Map<BroadcastReceiver, IntentFilter> f16097c = new HashMap();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private BroadcastReceiver f16098d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Context f16099e;

    public class a extends BroadcastReceiver {
        private a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(final Context context, final Intent intent) {
            if (intent == null) {
                return;
            }
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.i.a.1
                @Override // java.lang.Runnable
                public void run() {
                    String action = intent.getAction();
                    for (Map.Entry entry : i.this.f16097c.entrySet()) {
                        BroadcastReceiver broadcastReceiver = (BroadcastReceiver) entry.getKey();
                        IntentFilter intentFilter = (IntentFilter) entry.getValue();
                        if (intentFilter != null && intentFilter.matchAction(action)) {
                            broadcastReceiver.onReceive(context, intent);
                        }
                    }
                }
            });
        }
    }

    private i(Context context) {
        this.f16099e = context.getApplicationContext();
    }

    public static i a() {
        return f16095a;
    }

    public static i a(Context context) {
        i iVar;
        synchronized (f16096b) {
            try {
                if (f16095a == null) {
                    f16095a = new i(context);
                }
                iVar = f16095a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.i.1
            @Override // java.lang.Runnable
            public void run() {
                if (i.this.f16098d != null) {
                    i.this.d();
                }
                i.this.f16098d = new a();
                IntentFilter intentFilter = new IntentFilter();
                intentFilter.addAction("android.intent.action.SCREEN_ON");
                intentFilter.addAction("android.intent.action.SCREEN_OFF");
                intentFilter.addAction("android.intent.action.USER_PRESENT");
                intentFilter.addAction("android.net.conn.CONNECTIVITY_CHANGE");
                if (i.this.f16099e != null) {
                    i.this.f16099e.registerReceiver(i.this.f16098d, intentFilter);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.i.2
            @Override // java.lang.Runnable
            public void run() {
                if (i.this.f16098d == null) {
                    return;
                }
                if (i.this.f16099e != null) {
                    i.this.f16099e.unregisterReceiver(i.this.f16098d);
                }
                i.this.f16098d = null;
            }
        });
    }

    public void a(final BroadcastReceiver broadcastReceiver) {
        if (broadcastReceiver == null) {
            return;
        }
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.i.4
            @Override // java.lang.Runnable
            public void run() {
                i.this.f16097c.remove(broadcastReceiver);
                if (i.this.f16097c.isEmpty()) {
                    i.this.d();
                }
            }
        });
    }

    public void a(final BroadcastReceiver broadcastReceiver, final IntentFilter intentFilter) {
        if (broadcastReceiver == null) {
            return;
        }
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.i.3
            @Override // java.lang.Runnable
            public void run() {
                if (i.this.f16097c.isEmpty()) {
                    i.this.c();
                }
                i.this.f16097c.put(broadcastReceiver, intentFilter);
            }
        });
    }

    public Context b() {
        return this.f16099e;
    }
}
