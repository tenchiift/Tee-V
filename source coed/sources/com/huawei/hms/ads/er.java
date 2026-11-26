package com.huawei.hms.ads;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import com.huawei.openalliance.ad.msgnotify.NotifyCallback;

/* JADX INFO: loaded from: classes3.dex */
public class er {
    private static final String Code = "LinkedAdStatusHandler";
    private static final int I = 0;
    private static final byte[] V = new byte[0];
    private static er Z;
    private Context B;
    private BroadcastReceiver C;

    public static class a extends BroadcastReceiver {
        private a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            try {
                if ("com.huawei.hms.pps.action.LINKED_AD_STATUS_CHANGED".equals(intent.getAction())) {
                    boolean booleanExtra = intent.getBooleanExtra("linked_ad_played_in_linked", false);
                    int intExtra = intent.getIntExtra("linked_ad_play_progress", 0);
                    ex.V(er.Code, "LinkedAdBroadcastReceiver playProgress " + intExtra);
                    ep epVar = new ep();
                    epVar.V(booleanExtra);
                    epVar.Code(intExtra);
                    eq.Code(epVar);
                }
            } catch (Throwable th2) {
                ex.I(er.Code, "LinkedAdBroadcastReceiver error: %s", th2.getClass().getSimpleName());
            }
        }
    }

    private er(Context context) {
        if (context != null) {
            this.B = context.getApplicationContext();
        }
    }

    public static er Code(Context context) {
        return V(context);
    }

    private static synchronized er V(Context context) {
        er erVar;
        synchronized (V) {
            try {
                if (Z == null) {
                    Z = new er(context);
                }
                erVar = Z;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return erVar;
    }

    public void Code() {
        Code(new a());
    }

    public void Code(final BroadcastReceiver broadcastReceiver) {
        ex.Code(Code, "registerPpsReceiver ");
        if (this.C != null) {
            V();
        }
        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.er.1
            @Override // java.lang.Runnable
            public void run() {
                IntentFilter intentFilter = new IntentFilter("com.huawei.hms.pps.action.LINKED_AD_STATUS_CHANGED");
                intentFilter.addAction("com.huawei.hms.pps.action.AD_DETAIL_CLOSED");
                er.this.C = broadcastReceiver;
                if (com.huawei.openalliance.ad.utils.w.B(er.this.B)) {
                    er.this.B.registerReceiver(er.this.C, intentFilter, "com.huawei.permission.app.DOWNLOAD", null);
                } else {
                    com.huawei.openalliance.ad.msgnotify.b.Code(er.this.B, "linked_landing_status_receive", new NotifyCallback() { // from class: com.huawei.hms.ads.er.1.1
                        @Override // com.huawei.openalliance.ad.msgnotify.NotifyCallback
                        public void onMessageNotify(String str, Intent intent) {
                            if (er.this.C != null) {
                                er.this.C.onReceive(er.this.B, intent);
                            }
                        }
                    });
                }
                ex.V(er.Code, "registerPpsReceiver");
            }
        });
    }

    public void V() {
        if (this.C != null) {
            com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.er.2
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        ex.V(er.Code, "unregisterPpsReceiver");
                        er.this.B.unregisterReceiver(er.this.C);
                    } catch (Throwable th2) {
                        try {
                            ex.V(er.Code, "unregister error,".concat(th2.getClass().getSimpleName()));
                        } finally {
                            er.this.C = null;
                        }
                    }
                }
            });
        }
        com.huawei.openalliance.ad.msgnotify.b.Code(this.B, "linked_landing_status_receive");
    }
}
