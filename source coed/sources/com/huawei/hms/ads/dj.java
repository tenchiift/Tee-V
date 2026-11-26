package com.huawei.hms.ads;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import com.huawei.openalliance.ad.msgnotify.NotifyCallback;

/* JADX INFO: loaded from: classes3.dex */
public class dj {
    private static dj I;
    private static final byte[] V = new byte[0];
    private BroadcastReceiver B;
    private Context Z;

    public static class a extends BroadcastReceiver {
        private a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            try {
                if (com.huawei.openalliance.ad.ppskit.constant.aw.jy.equals(intent.getAction())) {
                    ec.Code(context).B(intent.getStringExtra(com.huawei.openalliance.ad.ppskit.constant.aw.jz));
                }
            } catch (Throwable th2) {
                ex.I("SplashAdInteractConfigHandler", "SplashAdBroadcastReceiver error: %s", th2.getClass().getSimpleName());
            }
            dj.I.V();
        }
    }

    private dj(Context context) {
        if (context != null) {
            this.Z = context.getApplicationContext();
        }
    }

    public static dj Code(Context context) {
        return V(context);
    }

    private static synchronized dj V(Context context) {
        dj djVar;
        synchronized (V) {
            try {
                if (I == null) {
                    I = new dj(context);
                }
                djVar = I;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return djVar;
    }

    public void Code() {
        Code(new a());
    }

    public void Code(final BroadcastReceiver broadcastReceiver) {
        ex.Code("SplashAdInteractConfigHandler", "registerPpsReceiver ");
        if (this.B != null) {
            V();
        }
        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.dj.1
            @Override // java.lang.Runnable
            public void run() {
                IntentFilter intentFilter = new IntentFilter(com.huawei.openalliance.ad.ppskit.constant.aw.jy);
                dj.this.B = broadcastReceiver;
                if (com.huawei.openalliance.ad.utils.w.B(dj.this.Z)) {
                    dj.this.Z.registerReceiver(dj.this.B, intentFilter, "com.huawei.permission.app.DOWNLOAD", null);
                } else {
                    com.huawei.openalliance.ad.msgnotify.b.Code(dj.this.Z, "splash_interact_close_config_receive", new NotifyCallback() { // from class: com.huawei.hms.ads.dj.1.1
                        @Override // com.huawei.openalliance.ad.msgnotify.NotifyCallback
                        public void onMessageNotify(String str, Intent intent) {
                            if (dj.this.B != null) {
                                dj.this.B.onReceive(dj.this.Z, intent);
                            }
                        }
                    });
                }
                ex.V("SplashAdInteractConfigHandler", "registerPpsReceiver");
            }
        });
    }

    public void V() {
        if (this.B != null) {
            com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.dj.2
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        ex.V("SplashAdInteractConfigHandler", "unregisterPpsReceiver");
                        dj.this.Z.unregisterReceiver(dj.this.B);
                    } catch (Throwable th2) {
                        try {
                            ex.V("SplashAdInteractConfigHandler", "unregister error,".concat(th2.getClass().getSimpleName()));
                        } finally {
                            dj.this.B = null;
                        }
                    }
                }
            });
        }
    }
}
