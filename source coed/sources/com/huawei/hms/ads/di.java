package com.huawei.hms.ads;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.msgnotify.NotifyCallback;

/* JADX INFO: loaded from: classes3.dex */
public class di {
    private static di V;
    private static final byte[] Z = new byte[0];
    private BroadcastReceiver B;
    private Context I;

    /* JADX INFO: renamed from: com.huawei.hms.ads.di$1, reason: invalid class name */
    public class AnonymousClass1 implements Runnable {
        public AnonymousClass1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            IntentFilter intentFilter = new IntentFilter(com.huawei.openalliance.ad.ppskit.constant.eq.f14854c);
            di.this.B = new a(null);
            if (com.huawei.openalliance.ad.utils.w.B(di.this.I)) {
                di.this.I.registerReceiver(di.this.B, intentFilter, "com.huawei.permission.app.DOWNLOAD", null);
            } else {
                com.huawei.openalliance.ad.msgnotify.b.Code(di.this.I, "reward_status_receive", new NotifyCallback() { // from class: com.huawei.hms.ads.di.1.1
                    @Override // com.huawei.openalliance.ad.msgnotify.NotifyCallback
                    public void onMessageNotify(String str, final Intent intent) {
                        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.di.1.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                if (di.this.B != null) {
                                    di.this.B.onReceive(di.this.I, intent);
                                }
                            }
                        });
                    }
                });
            }
            ex.V("RewardAdStatusHandler", "registerPPSReceiver");
        }
    }

    public static class a extends BroadcastReceiver {
        private a() {
        }

        public /* synthetic */ a(AnonymousClass1 anonymousClass1) {
            this();
        }

        private boolean Code(int i10, com.huawei.openalliance.ad.inter.listeners.h hVar) {
            if (hVar == null) {
                return false;
            }
            if (8 == i10) {
                hVar.S();
                return true;
            }
            if (9 != i10) {
                return false;
            }
            hVar.C();
            return true;
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String str;
            ex.V("RewardAdStatusHandler", "onReceive:" + intent.getAction());
            if (com.huawei.openalliance.ad.ppskit.constant.eq.f14854c.equals(intent.getAction())) {
                try {
                    com.huawei.openalliance.ad.inter.data.i iVarCode = dg.Code();
                    if (iVarCode == null || !(iVarCode instanceof com.huawei.openalliance.ad.inter.data.r)) {
                        str = "can not get reward";
                    } else {
                        com.huawei.openalliance.ad.inter.data.r rVar = (com.huawei.openalliance.ad.inter.data.r) iVarCode;
                        com.huawei.openalliance.ad.inter.listeners.g gVarY = rVar.Y();
                        com.huawei.openalliance.ad.inter.listeners.h hVarI = rVar.I();
                        int intExtra = intent.getIntExtra(com.huawei.openalliance.ad.ppskit.constant.eq.f14855d, -1);
                        String stringExtra = intent.getStringExtra("show_id");
                        ex.V("RewardAdStatusHandler", "status:" + intExtra);
                        if (Code(intExtra, hVarI)) {
                            return;
                        }
                        if (gVarY != null) {
                            switch (intExtra) {
                                case 1:
                                    gVarY.Code();
                                    rVar.V(true);
                                    break;
                                case 2:
                                    gVarY.V();
                                    break;
                                case 3:
                                    gVarY.I();
                                    break;
                                case 4:
                                    gVarY.Z();
                                    break;
                                case 5:
                                    if (!rVar.C()) {
                                        gVarY.B();
                                        rVar.Code(true);
                                        AdContentData adContentDataM = rVar.m();
                                        adContentDataM.I(stringExtra);
                                        jh.Code(context, adContentDataM, rVar.G(), rVar.H(), "");
                                    }
                                    break;
                                case 6:
                                    gVarY.Code(intent.getIntExtra(com.huawei.openalliance.ad.ppskit.constant.eq.f14857f, -1), intent.getIntExtra(com.huawei.openalliance.ad.ppskit.constant.eq.f14858g, -1));
                                    break;
                                case 7:
                                    if (di.V != null) {
                                        di.V.V();
                                    }
                                    break;
                                default:
                                    break;
                            }
                        }
                        str = "there is no status listener";
                    }
                    ex.I("RewardAdStatusHandler", str);
                } catch (Exception e10) {
                    e = e10;
                    ex.Z("RewardAdStatusHandler", "handler reward status changed error,".concat(e.getClass().getSimpleName()));
                } catch (Throwable th2) {
                    e = th2;
                    ex.Z("RewardAdStatusHandler", "handler reward status changed error,".concat(e.getClass().getSimpleName()));
                }
            }
        }
    }

    private di(Context context) {
        this.I = context.getApplicationContext();
    }

    public static di Code(Context context) {
        return V(context);
    }

    private static di V(Context context) {
        di diVar;
        synchronized (Z) {
            try {
                if (V == null) {
                    V = new di(context);
                }
                diVar = V;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return diVar;
    }

    public void Code() {
        if (this.B != null) {
            V();
        }
        com.huawei.openalliance.ad.utils.bd.Code(new AnonymousClass1());
    }

    public void V() {
        if (this.B != null) {
            com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.di.2
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        ex.V("RewardAdStatusHandler", "unregisterPPSReceiver");
                        di.this.I.unregisterReceiver(di.this.B);
                    } catch (Throwable th2) {
                        try {
                            ex.V("RewardAdStatusHandler", "unregister error,".concat(th2.getClass().getSimpleName()));
                        } finally {
                            di.this.B = null;
                        }
                    }
                }
            });
        }
        com.huawei.openalliance.ad.msgnotify.b.Code(this.I, "reward_status_receive");
    }
}
