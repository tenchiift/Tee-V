package com.huawei.hms.ads;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import com.huawei.hms.ads.inter.data.IInterstitialAd;
import com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener;
import com.huawei.hms.ads.reward.RewardAdListener;
import com.huawei.openalliance.ad.msgnotify.NotifyCallback;

/* JADX INFO: loaded from: classes3.dex */
public class e {
    private static final byte[] V = new byte[0];
    private static e Z;
    private Context B;
    private BroadcastReceiver C;

    /* JADX INFO: renamed from: com.huawei.hms.ads.e$1, reason: invalid class name */
    public class AnonymousClass1 implements Runnable {
        public AnonymousClass1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            IntentFilter intentFilter = new IntentFilter(com.huawei.openalliance.ad.ppskit.constant.cn.f14543a);
            e.this.C = new a(null);
            if (com.huawei.openalliance.ad.utils.w.B(e.this.B)) {
                e.this.B.registerReceiver(e.this.C, intentFilter, "com.huawei.permission.app.DOWNLOAD", null);
            } else {
                com.huawei.openalliance.ad.msgnotify.b.Code(e.this.B, "interstitial_status_receive", new NotifyCallback() { // from class: com.huawei.hms.ads.e.1.1
                    @Override // com.huawei.openalliance.ad.msgnotify.NotifyCallback
                    public void onMessageNotify(String str, final Intent intent) {
                        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.e.1.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                if (e.this.C != null) {
                                    e.this.C.onReceive(e.this.B, intent);
                                }
                            }
                        });
                    }
                });
            }
            ex.V("InterstitialAdStatusHandler", "registerPpsReceiver");
        }
    }

    public static class a extends BroadcastReceiver {
        private a() {
        }

        public /* synthetic */ a(AnonymousClass1 anonymousClass1) {
            this();
        }

        private boolean Code(int i10, RewardAdListener rewardAdListener) {
            if (rewardAdListener == null) {
                return false;
            }
            if (i10 == 8) {
                rewardAdListener.onRewardAdLeftApp();
                return false;
            }
            if (i10 != 9) {
                return false;
            }
            rewardAdListener.onRewardAdStarted();
            return true;
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String str;
            ex.V("InterstitialAdStatusHandler", "onReceive:" + intent.getAction());
            if (com.huawei.openalliance.ad.ppskit.constant.cn.f14543a.equals(intent.getAction())) {
                try {
                    IInterstitialAd iInterstitialAdCode = f.Code();
                    if (iInterstitialAdCode instanceof com.huawei.hms.ads.inter.data.a) {
                        com.huawei.hms.ads.inter.data.a aVar = (com.huawei.hms.ads.inter.data.a) iInterstitialAdCode;
                        IInterstitialAdStatusListener iInterstitialAdStatusListenerI = aVar.I();
                        RewardAdListener rewardAdListenerCode = aVar.Code();
                        int intExtra = intent.getIntExtra(com.huawei.openalliance.ad.ppskit.constant.cn.f14544b, -1);
                        ex.V("InterstitialAdStatusHandler", "status:" + intExtra);
                        if (Code(intExtra, rewardAdListenerCode)) {
                            return;
                        }
                        if (iInterstitialAdStatusListenerI != null) {
                            switch (intExtra) {
                                case 1:
                                    aVar.V(true);
                                    break;
                                case 2:
                                    break;
                                case 3:
                                    break;
                                case 4:
                                    iInterstitialAdStatusListenerI.onAdClosed();
                                    break;
                                case 5:
                                    if (!aVar.C()) {
                                        aVar.Code(true);
                                        jh.Code(context, aVar.m(), aVar.G(), aVar.H(), "");
                                    }
                                    break;
                                case 6:
                                    iInterstitialAdStatusListenerI.onAdError(intent.getIntExtra(com.huawei.openalliance.ad.ppskit.constant.cn.f14545c, -1), intent.getIntExtra(com.huawei.openalliance.ad.ppskit.constant.cn.f14546d, -1));
                                    break;
                                case 7:
                                    if (e.Z != null) {
                                        e.Z.I();
                                    }
                                    break;
                                case 8:
                                    iInterstitialAdStatusListenerI.onLeftApp();
                                    break;
                                default:
                                    break;
                            }
                        }
                        str = "there is no status listener";
                    } else {
                        str = "can not get interstitial ad.";
                    }
                    ex.I("InterstitialAdStatusHandler", str);
                } catch (Exception e10) {
                    e = e10;
                    ex.Z("InterstitialAdStatusHandler", "handler interstitial status changed error,".concat(e.getClass().getSimpleName()));
                } catch (Throwable th2) {
                    e = th2;
                    ex.Z("InterstitialAdStatusHandler", "handler interstitial status changed error,".concat(e.getClass().getSimpleName()));
                }
            }
        }
    }

    private e(Context context) {
        if (context != null) {
            this.B = context.getApplicationContext();
        }
    }

    public static e Code(Context context) {
        return V(context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void I() {
        if (this.C != null) {
            com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.e.2
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        ex.V("InterstitialAdStatusHandler", "unregisterPpsReceiver");
                        e.this.B.unregisterReceiver(e.this.C);
                    } catch (Throwable th2) {
                        try {
                            ex.V("InterstitialAdStatusHandler", "unregister error,".concat(th2.getClass().getSimpleName()));
                        } finally {
                            e.this.C = null;
                        }
                    }
                }
            });
        }
        com.huawei.openalliance.ad.msgnotify.b.Code(this.B, "interstitial_status_receive");
    }

    private static synchronized e V(Context context) {
        e eVar;
        synchronized (V) {
            try {
                if (Z == null) {
                    Z = new e(context);
                }
                eVar = Z;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return eVar;
    }

    public void Code() {
        if (this.C != null) {
            I();
        }
        com.huawei.openalliance.ad.utils.bd.Code(new AnonymousClass1());
    }
}
