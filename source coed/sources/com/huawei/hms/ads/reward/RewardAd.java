package com.huawei.hms.ads.reward;

import android.app.Activity;
import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import com.TryRoom;
import com.huawei.hms.ads.AdParam;
import com.huawei.hms.ads.annotation.GlobalApi;
import com.huawei.hms.ads.cb;
import com.huawei.hms.ads.ci;
import com.huawei.hms.ads.cj;
import com.huawei.hms.ads.k;
import com.huawei.openalliance.ad.inter.HiAd;
import com.huawei.openalliance.ad.inter.data.RewardItem;
import com.huawei.openalliance.ad.inter.data.i;
import com.huawei.openalliance.ad.inter.data.r;
import com.huawei.openalliance.ad.inter.listeners.g;
import com.huawei.openalliance.ad.inter.listeners.h;
import com.huawei.openalliance.ad.inter.listeners.q;
import com.huawei.openalliance.ad.inter.p;
import com.huawei.openalliance.ad.utils.ad;
import com.huawei.openalliance.ad.utils.m;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class RewardAd {
    private Reward B;
    private RewardVerifyConfig C;
    private OnMetadataChangedListener Code;
    private p F;
    private RewardAdListener L;
    private r S;
    private Context V;
    private String Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private String f12907a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f12908b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f12910d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f12911e;
    private boolean I = false;
    private Bundle D = new Bundle();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f12909c = false;

    public class a implements q {
        private RewardAdListener I;
        private RewardAdLoadListener V;

        public a(RewardAdLoadListener rewardAdLoadListener, RewardAdListener rewardAdListener) {
            this.V = rewardAdLoadListener;
            this.I = rewardAdListener;
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.q
        public void Code(int i10) {
            RewardAd.this.I = false;
            RewardAdLoadListener rewardAdLoadListener = this.V;
            if (rewardAdLoadListener != null) {
                rewardAdLoadListener.onRewardAdFailedToLoad(ci.Code(i10));
            }
            RewardAdListener rewardAdListener = this.I;
            if (rewardAdListener != null) {
                rewardAdListener.onRewardAdFailedToLoad(ci.Code(i10));
            }
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.q
        public void Code(Map<String, List<i>> map) {
            RewardAd.this.I = true;
            List<i> list = map.get(RewardAd.this.Z);
            if (ad.Code(list)) {
                RewardAdLoadListener rewardAdLoadListener = this.V;
                if (rewardAdLoadListener != null) {
                    rewardAdLoadListener.onRewardAdFailedToLoad(3);
                }
                RewardAdListener rewardAdListener = this.I;
                if (rewardAdListener != null) {
                    rewardAdListener.onRewardAdFailedToLoad(3);
                    return;
                }
                return;
            }
            i iVar = list.get(0);
            if (!(iVar instanceof r)) {
                RewardAdLoadListener rewardAdLoadListener2 = this.V;
                if (rewardAdLoadListener2 != null) {
                    rewardAdLoadListener2.onRewardAdFailedToLoad(3);
                }
                RewardAdListener rewardAdListener2 = this.I;
                if (rewardAdListener2 != null) {
                    rewardAdListener2.onRewardAdFailedToLoad(3);
                    return;
                }
                return;
            }
            RewardAd.this.S = (r) iVar;
            RewardAd.this.S.b_(RewardAd.this.f12911e);
            RewardAd rewardAd = RewardAd.this;
            rewardAd.B = new cb(rewardAd.S.B());
            if (this.V != null) {
            }
            if (this.I != null) {
            }
            if (RewardAd.this.Code != null) {
                OnMetadataChangedListener unused = RewardAd.this.Code;
            }
        }
    }

    public class b implements g, h {
        private RewardAdListener I;
        private RewardAdStatusListener V;

        public b(RewardAdStatusListener rewardAdStatusListener, RewardAdListener rewardAdListener) {
            this.V = rewardAdStatusListener;
            this.I = rewardAdListener;
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.g
        public void B() {
            RewardItem rewardItemB = RewardAd.this.S.B();
            if (this.V != null) {
                if (rewardItemB != null) {
                    new cb(rewardItemB);
                } else {
                    Reward reward = Reward.DEFAULT;
                }
            }
            if (this.I != null) {
                new cb(rewardItemB);
            }
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.h
        public void C() {
            RewardAdListener rewardAdListener = this.I;
            if (rewardAdListener != null) {
                rewardAdListener.onRewardAdStarted();
            }
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.g
        public void Code() {
            RewardAdStatusListener rewardAdStatusListener = this.V;
            if (rewardAdStatusListener != null) {
                rewardAdStatusListener.onRewardAdOpened();
            }
            RewardAdListener rewardAdListener = this.I;
            if (rewardAdListener != null) {
                rewardAdListener.onRewardAdOpened();
            }
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.g
        public void Code(int i10, int i11) {
            RewardAdStatusListener rewardAdStatusListener = this.V;
            if (rewardAdStatusListener != null) {
                rewardAdStatusListener.onRewardAdFailedToShow(0);
            }
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.g
        public void I() {
            RewardAdListener rewardAdListener = this.I;
            if (rewardAdListener != null) {
                rewardAdListener.onRewardAdCompleted();
            }
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.h
        public void S() {
            RewardAdListener rewardAdListener = this.I;
            if (rewardAdListener != null) {
                rewardAdListener.onRewardAdLeftApp();
            }
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.g
        public void V() {
        }

        @Override // com.huawei.openalliance.ad.inter.listeners.g
        public void Z() {
            RewardAdStatusListener rewardAdStatusListener = this.V;
            if (rewardAdStatusListener != null) {
                rewardAdStatusListener.onRewardAdClosed();
            }
            RewardAdListener rewardAdListener = this.I;
            if (rewardAdListener != null) {
                rewardAdListener.onRewardAdClosed();
            }
        }
    }

    private RewardAd(Context context) {
        if (context != null) {
            this.V = context.getApplicationContext();
        }
    }

    @GlobalApi
    public RewardAd(Context context, String str) {
        this.Z = str;
        this.V = context.getApplicationContext();
        this.F = new p(context, TextUtils.isEmpty(str) ? null : new String[]{str});
        this.f12910d = m.I(context);
    }

    private void Code() {
        this.I = false;
        this.S = null;
    }

    private void Code(Context context) {
        r rVar;
        if (!this.I || (rVar = this.S) == null) {
            return;
        }
        rVar.V(this.f12908b);
        this.S.Code(this.f12907a);
        b bVar = new b(null, this.L);
        this.S.Code((h) bVar);
        this.S.Code(context, bVar);
    }

    private void Code(AdParam adParam) {
        if (adParam == null || this.F == null) {
            return;
        }
        this.F.Code(cj.Code(adParam.V()));
        this.F.Code(adParam.getKeywords());
        this.F.Code(adParam.getGender());
        this.F.V(adParam.getTargetingContentUrl());
        this.F.I(adParam.I());
        this.F.Code(adParam.C());
        this.F.Code(adParam.Code());
        HiAd.getInstance(this.V).setCountryCode(adParam.Z());
    }

    private void Code(RewardAdStatusListener rewardAdStatusListener, int i10) {
        if (rewardAdStatusListener != null) {
            rewardAdStatusListener.onRewardAdFailedToShow(i10);
        }
    }

    @GlobalApi
    public static RewardAd createRewardAdInstance(Context context) {
        return new RewardAd(context);
    }

    @GlobalApi
    public void destroy() {
    }

    @GlobalApi
    public void destroy(Context context) {
    }

    @GlobalApi
    public String getData() {
        return this.f12907a;
    }

    @GlobalApi
    public Bundle getMetadata() {
        return this.D;
    }

    @GlobalApi
    public Reward getReward() {
        return this.B;
    }

    @GlobalApi
    public RewardAdListener getRewardAdListener() {
        return this.L;
    }

    @GlobalApi
    public String getUserId() {
        return this.f12908b;
    }

    @GlobalApi
    public boolean isLoaded() {
        return this.I;
    }

    @GlobalApi
    public void loadAd(AdParam adParam, RewardAdLoadListener rewardAdLoadListener) {
        k.Code().Code(this.V);
        Code();
        Code(adParam);
        this.F.Code(new a(rewardAdLoadListener, null));
        this.F.Code(this.f12910d, false);
    }

    @GlobalApi
    public void loadAd(String str, AdParam adParam) {
        this.Z = str;
        k.Code().Code(this.V);
        Code();
        p pVar = new p(this.V, TextUtils.isEmpty(str) ? null : new String[]{str});
        this.F = pVar;
        pVar.Code(new a(null, this.L));
        Code(adParam);
        this.F.Code(this.f12910d, false);
    }

    @GlobalApi
    public void pause() {
    }

    @GlobalApi
    public void pause(Context context) {
    }

    @GlobalApi
    public void resume() {
    }

    @GlobalApi
    public void resume(Context context) {
    }

    @GlobalApi
    public void setData(String str) {
        this.f12907a = str;
    }

    @GlobalApi
    public void setImmersive(boolean z10) {
        this.f12909c = z10;
    }

    @GlobalApi
    public void setMobileDataAlertSwitch(boolean z10) {
        this.f12911e = z10;
    }

    @GlobalApi
    public void setOnMetadataChangedListener(OnMetadataChangedListener onMetadataChangedListener) {
        this.Code = onMetadataChangedListener;
    }

    @GlobalApi
    public void setRewardAdListener(RewardAdListener rewardAdListener) {
        this.L = rewardAdListener;
    }

    @GlobalApi
    public void setRewardVerifyConfig(RewardVerifyConfig rewardVerifyConfig) {
        this.C = rewardVerifyConfig;
    }

    @GlobalApi
    public void setUserId(String str) {
        this.f12908b = str;
    }

    @GlobalApi
    @Deprecated
    public void show() {
        Code(this.V);
    }

    @GlobalApi
    public void show(Activity activity) {
        Code(activity);
    }

    @GlobalApi
    public void show(Activity activity, RewardAdStatusListener rewardAdStatusListener) {
        TryRoom.DianePie();
    }

    @GlobalApi
    public void show(Activity activity, RewardAdStatusListener rewardAdStatusListener, boolean z10) {
        r rVar = this.S;
        if (rVar == null) {
            Code(rewardAdStatusListener, 2);
            return;
        }
        if (rVar.Z()) {
            Code(rewardAdStatusListener, 1);
            return;
        }
        RewardVerifyConfig rewardVerifyConfig = this.C;
        if (rewardVerifyConfig != null) {
            this.S.Code(rewardVerifyConfig);
            this.S.V(this.C.getUserId());
            this.S.Code(this.C.getData());
        }
        b bVar = new b(rewardAdStatusListener, null);
        this.S.Code((h) bVar);
        this.S.Code(activity, (g) bVar);
    }
}
