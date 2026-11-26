package com.huawei.hms.ads;

import android.app.Activity;
import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import com.TryRoom;
import com.huawei.hms.ads.inter.data.IInterstitialAd;
import com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener;
import com.huawei.hms.ads.reward.OnMetadataChangedListener;
import com.huawei.hms.ads.reward.RewardAdListener;
import com.huawei.hms.ads.reward.RewardVerifyConfig;
import com.huawei.openalliance.ad.beans.inner.BaseAdReqParam;
import com.huawei.openalliance.ad.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.listeners.INonwifiActionListener;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.utils.d;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class aa {
    private String B;
    private OnMetadataChangedListener C;
    private Bundle D;
    private Context I;
    private String L;
    private RewardAdListener S;
    private AdListener Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private long f12643a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private long f12644b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private long f12645c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private App f12646d;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private RewardVerifyConfig f12649g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private com.huawei.openalliance.ad.inter.listeners.i f12650h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Integer f12651i;
    private a V = a.IDLE;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private List<IInterstitialAd> f12647e = new ArrayList();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private IInterstitialAd f12648f = null;
    private IInterstitialAdStatusListener j = new b(this);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private INonwifiActionListener f12652k = new INonwifiActionListener() { // from class: com.huawei.hms.ads.aa.1
        @Override // com.huawei.openalliance.ad.inter.listeners.INonwifiActionListener
        public boolean Code(long j) {
            return false;
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.INonwifiActionListener
        public boolean Code(com.huawei.openalliance.ad.inter.data.AppInfo appInfo, long j) {
            return false;
        }
    };

    public enum a {
        IDLE,
        LOADING
    }

    public static class b implements IInterstitialAdStatusListener {
        private WeakReference<aa> Code;

        public b(aa aaVar) {
            this.Code = new WeakReference<>(aaVar);
        }

        @Override // com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener
        public void onAdClicked() {
            aa aaVar = this.Code.get();
            if (aaVar == null || aaVar.Z == null) {
                return;
            }
            AdListener unused = aaVar.Z;
        }

        @Override // com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener
        public void onAdClosed() {
            aa aaVar = this.Code.get();
            if (aaVar != null) {
                if (aaVar.Z != null) {
                    aaVar.Z.onAdClosed();
                }
                if (aaVar.S != null) {
                    aaVar.S.onRewardAdClosed();
                }
            }
        }

        @Override // com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener
        public void onAdCompleted() {
            aa aaVar = this.Code.get();
            if (aaVar == null || aaVar.S == null) {
                return;
            }
            aaVar.S.onRewardAdCompleted();
        }

        @Override // com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener
        public void onAdError(int i10, int i11) {
            aa aaVar = this.Code.get();
            if (aaVar != null) {
                if (aaVar.Z != null) {
                    aaVar.Z.onAdFailed(ci.Code(i10));
                }
                if (aaVar.S != null) {
                    aaVar.S.onRewardAdFailedToLoad(ci.Code(i10));
                }
            }
        }

        @Override // com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener
        public void onAdShown() {
            aa aaVar = this.Code.get();
            if (aaVar != null) {
                if (aaVar.Z != null) {
                    AdListener unused = aaVar.Z;
                }
                if (aaVar.S != null) {
                    aaVar.S.onRewardAdOpened();
                }
            }
        }

        @Override // com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener
        public void onLeftApp() {
            aa aaVar = this.Code.get();
            if (aaVar != null) {
                if (aaVar.Z != null) {
                    AdListener unused = aaVar.Z;
                }
                if (aaVar.S != null) {
                    aaVar.S.onRewardAdLeftApp();
                }
            }
        }

        @Override // com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener
        public void onRewarded() {
            aa aaVar = this.Code.get();
            if (aaVar == null || aaVar.S == null) {
                return;
            }
            RewardAdListener unused = aaVar.S;
            new cb(aaVar.f12648f.B());
        }
    }

    public aa(Context context) {
        this.I = context;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(final int i10) {
        ex.V("InterstitialAdManager", "onAdFailed, errorCode:" + i10);
        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.aa.3
            @Override // java.lang.Runnable
            public void run() {
                aa.this.f12644b = System.currentTimeMillis();
                if (aa.this.Z != null) {
                    aa.this.Z.onAdFailed(ci.Code(i10));
                }
                if (aa.this.f12650h != null) {
                    aa.this.f12650h.Code(i10);
                }
                if (aa.this.S != null) {
                    aa.this.S.onRewardAdFailedToLoad(ci.Code(i10));
                }
                cz.Code(aa.this.I, i10, aa.this.L, 12, null, aa.this.f12643a, aa.this.f12644b, aa.this.f12645c);
            }
        });
    }

    private void Code(Context context) {
        for (IInterstitialAd iInterstitialAd : this.f12647e) {
            if (iInterstitialAd != null && !iInterstitialAd.Z()) {
                this.f12648f = iInterstitialAd;
                iInterstitialAd.Code(this.f12649g);
                iInterstitialAd.setRewardAdListener(this.S);
                iInterstitialAd.setNonwifiActionListener(this.f12652k);
                IInterstitialAdStatusListener iInterstitialAdStatusListener = this.j;
                TryRoom.DianePie();
                return;
            }
        }
    }

    private void Code(AdParam adParam, AdSlotParam.a aVar) {
        ArrayList arrayList = new ArrayList(1);
        arrayList.add(this.B);
        aVar.Code(arrayList).V(com.huawei.openalliance.ad.utils.m.I(this.I)).Code(this.I.getResources().getConfiguration().orientation != 1 ? 0 : 1).I(d.Z(this.I)).Z(d.B(this.I));
        Integer num = this.f12651i;
        if (num != null) {
            aVar.S(num);
        }
        if (adParam != null) {
            RequestOptions requestOptionsCode = cj.Code(adParam.V());
            App app = requestOptionsCode.getApp();
            if (app != null) {
                this.f12646d = app;
            }
            aVar.Code(requestOptionsCode).S(adParam.getGender()).V(adParam.getTargetingContentUrl()).Code(adParam.getKeywords()).Code(this.f12646d).I(adParam.I()).C(adParam.C());
            if (adParam.Code() != null) {
                aVar.Code(adParam.Code());
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(final Map<String, List<IInterstitialAd>> map) {
        StringBuilder sb2 = new StringBuilder("onAdsLoaded, size:");
        sb2.append(map != null ? Integer.valueOf(map.size()) : null);
        ex.V("InterstitialAdManager", sb2.toString());
        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.aa.4
            @Override // java.lang.Runnable
            public void run() {
                aa.this.f12644b = System.currentTimeMillis();
                if (aa.this.Z != null) {
                    AdListener unused = aa.this.Z;
                }
                if (aa.this.S != null) {
                    RewardAdListener unused2 = aa.this.S;
                }
                cz.Code(aa.this.I, 200, aa.this.L, 12, map, aa.this.f12643a, aa.this.f12644b, aa.this.f12645c);
            }
        });
    }

    private boolean F() {
        if (!com.huawei.openalliance.ad.utils.w.Code(this.I)) {
            AdListener adListener = this.Z;
            if (adListener != null) {
                adListener.onAdFailed(5);
            }
            RewardAdListener rewardAdListener = this.S;
            if (rewardAdListener != null) {
                rewardAdListener.onRewardAdFailedToLoad(5);
            }
            return false;
        }
        if (this.V == a.LOADING) {
            ex.V("InterstitialAdManager", "waiting for request finish");
            AdListener adListener2 = this.Z;
            if (adListener2 != null) {
                adListener2.onAdFailed(4);
            }
            RewardAdListener rewardAdListener2 = this.S;
            if (rewardAdListener2 != null) {
                rewardAdListener2.onRewardAdFailedToLoad(4);
            }
            return false;
        }
        if (!TextUtils.isEmpty(this.B)) {
            return true;
        }
        ex.I("InterstitialAdManager", "empty ad ids");
        AdListener adListener3 = this.Z;
        if (adListener3 != null) {
            adListener3.onAdFailed(1);
        }
        RewardAdListener rewardAdListener3 = this.S;
        if (rewardAdListener3 != null) {
            rewardAdListener3.onRewardAdFailedToLoad(1);
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V(Map<String, List<IInterstitialAd>> map) {
        if (map == null || map.isEmpty()) {
            return;
        }
        for (List<IInterstitialAd> list : map.values()) {
            if (!com.huawei.openalliance.ad.utils.ad.Code(list)) {
                for (IInterstitialAd iInterstitialAd : list) {
                    if (iInterstitialAd.g() || !iInterstitialAd.V()) {
                        ex.V("InterstitialAdManager", "ad is invalid, content id:" + iInterstitialAd.L());
                    } else {
                        this.f12647e.add(iInterstitialAd);
                    }
                }
            }
        }
        if (this.C != null) {
        }
    }

    public final Bundle C() {
        Bundle bundle = this.D;
        return bundle == null ? new Bundle() : bundle;
    }

    public final AdListener Code() {
        return this.Z;
    }

    public final void Code(Activity activity) {
        ex.V("InterstitialAdManager", "show activity");
        Code((Context) activity);
    }

    public final void Code(AdListener adListener) {
        this.Z = adListener;
    }

    public final void Code(AdParam adParam) {
        this.f12643a = System.currentTimeMillis();
        ex.V("InterstitialAdManager", "loadAd");
        if (F()) {
            AdSlotParam.a aVar = new AdSlotParam.a();
            Code(adParam, aVar);
            if (this.f12646d != null && !com.huawei.openalliance.ad.utils.w.I(this.I)) {
                ex.I("InterstitialAdManager", "hms ver not support set appInfo.");
                Code(com.huawei.openalliance.ad.constant.ag.T);
                return;
            }
            com.huawei.openalliance.ad.utils.af.Code(this.I.getApplicationContext(), aVar.V());
            this.V = a.LOADING;
            this.f12647e.clear();
            BaseAdReqParam baseAdReqParam = new BaseAdReqParam();
            baseAdReqParam.Code(this.f12643a);
            jd.Code(this.I, com.huawei.openalliance.ad.ppskit.ez.V, aVar.S(), com.huawei.openalliance.ad.utils.aa.V(baseAdReqParam), new RemoteCallResultCallback<String>() { // from class: com.huawei.hms.ads.aa.2
                @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                public void onRemoteCallResult(String str, CallResult<String> callResult) {
                    aa aaVar;
                    int code;
                    aa.this.f12645c = System.currentTimeMillis();
                    if (callResult.getCode() == 200) {
                        Map<String, List<AdContentData>> map = (Map) com.huawei.openalliance.ad.utils.aa.V(callResult.getData(), Map.class, List.class, AdContentData.class);
                        if (aa.this.f12650h != null) {
                            aa.this.f12650h.Code(map);
                        }
                        code = 204;
                        if (map != null && map.size() > 0) {
                            HashMap map2 = new HashMap(map.size());
                            for (Map.Entry<String, List<AdContentData>> entry : map.entrySet()) {
                                String key = entry.getKey();
                                List<AdContentData> value = entry.getValue();
                                if (value != null) {
                                    ArrayList arrayList = new ArrayList(value.size());
                                    for (AdContentData adContentData : value) {
                                        if (aa.this.L == null) {
                                            aa.this.L = adContentData.K();
                                        }
                                        arrayList.add(new com.huawei.hms.ads.inter.data.a(adContentData));
                                    }
                                    map2.put(key, arrayList);
                                }
                            }
                            if (!com.huawei.openalliance.ad.utils.ai.Code(map2)) {
                                aa.this.V(map2);
                                if (!com.huawei.openalliance.ad.utils.ad.Code(aa.this.f12647e)) {
                                    aa.this.Code(map2);
                                }
                                aa.this.V = a.IDLE;
                            }
                        }
                        aaVar = aa.this;
                    } else {
                        aaVar = aa.this;
                        code = callResult.getCode();
                    }
                    aaVar.Code(code);
                    aa.this.V = a.IDLE;
                }
            }, String.class);
        }
    }

    public final void Code(OnMetadataChangedListener onMetadataChangedListener) {
        if (this.C != null) {
            ex.V("InterstitialAdManager", "Update ad metadata listener.");
        }
        this.C = onMetadataChangedListener;
    }

    public final void Code(RewardAdListener rewardAdListener) {
        if (this.S != null) {
            ex.V("InterstitialAdManager", "Update rewarded video listener.");
        }
        this.S = rewardAdListener;
    }

    public final void Code(RewardVerifyConfig rewardVerifyConfig) {
        this.f12649g = rewardVerifyConfig;
    }

    public void Code(com.huawei.openalliance.ad.inter.listeners.i iVar) {
        this.f12650h = iVar;
    }

    public void Code(Integer num) {
        this.f12651i = num;
    }

    public final void Code(String str) {
        this.B = str;
    }

    public final boolean I() {
        if (com.huawei.openalliance.ad.utils.ad.Code(this.f12647e)) {
            return false;
        }
        for (IInterstitialAd iInterstitialAd : this.f12647e) {
            if (iInterstitialAd != null && !iInterstitialAd.Z()) {
                return true;
            }
        }
        return false;
    }

    public final void S() {
        ex.V("InterstitialAdManager", "show");
        Code(this.I);
    }

    public final String V() {
        return this.B;
    }

    public final boolean Z() {
        return this.V == a.LOADING;
    }
}
