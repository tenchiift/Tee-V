package com.huawei.hms.ads.inter.data;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.huawei.hms.ads.e;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.f;
import com.huawei.hms.ads.inter.listeners.IInterstitialAdStatusListener;
import com.huawei.hms.ads.je;
import com.huawei.hms.ads.reward.RewardAdListener;
import com.huawei.openalliance.ad.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.beans.metadata.MetaData;
import com.huawei.openalliance.ad.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.AppInfo;
import com.huawei.openalliance.ad.inter.listeners.INonwifiActionListener;
import com.huawei.openalliance.ad.ipc.g;
import com.huawei.openalliance.ad.ppskit.constant.eq;
import com.huawei.openalliance.ad.ppskit.ez;
import com.huawei.openalliance.ad.utils.ad;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class a extends com.huawei.openalliance.ad.inter.data.a implements IInterstitialAd {
    private transient INonwifiActionListener B;
    private RewardAdListener C;
    private List<ImageInfo> F;
    private VideoInfo S;
    private transient IInterstitialAdStatusListener Z;

    public a(AdContentData adContentData) {
        super(adContentData);
    }

    private void Code(Activity activity) {
        ex.V("InnerInterstitialAd", "startInterstitialViaActivity");
        Intent intent = new Intent();
        intent.setAction(w.aj);
        intent.setPackage(com.huawei.openalliance.ad.utils.w.Z(activity));
        intent.putExtra("content_id", L());
        intent.putExtra("sdk_version", "13.4.66.300");
        intent.putExtra("request_id", i_());
        intent.putExtra("show_id", p());
        intent.putExtra("custom_data_key", G());
        intent.putExtra("user_id_key", H());
        intent.putExtra("slotid", n());
        if (this.B != null) {
            VideoInfo videoInfoY = Y();
            if (videoInfoY != null) {
                intent.putExtra(eq.f14852a, this.B.Code(videoInfoY.Z()));
            }
            AppInfo appInfoW = w();
            if (appInfoW != null) {
                intent.putExtra(eq.f14853b, this.B.Code(appInfoW, appInfoW.B()));
            }
        }
        AppInfo appInfoW2 = w();
        if (appInfoW2 != null && !TextUtils.isEmpty(appInfoW2.e())) {
            intent.putExtra("unique_id", appInfoW2.e());
        }
        intent.setClipData(w.cH);
        activity.startActivityForResult(intent, 1);
    }

    private void Code(IInterstitialAdStatusListener iInterstitialAdStatusListener) {
        this.Z = iInterstitialAdStatusListener;
    }

    private void V(Context context) {
        ex.V("InnerInterstitialAd", "startInterstitialViaAidl");
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("content_id", L());
            jSONObject.put("sdk_version", "13.4.66.300");
            jSONObject.put("request_id", i_());
            jSONObject.put("show_id", p());
            jSONObject.put("custom_data_key", G());
            jSONObject.put("user_id_key", H());
            jSONObject.put("slotid", n());
            if (this.B != null) {
                VideoInfo videoInfoY = Y();
                if (videoInfoY != null) {
                    jSONObject.put(eq.f14852a, this.B.Code(videoInfoY.Z()));
                }
                AppInfo appInfoW = w();
                if (appInfoW != null) {
                    jSONObject.put(eq.f14853b, this.B.Code(appInfoW, appInfoW.B()));
                }
            }
            AppInfo appInfoW2 = w();
            if (appInfoW2 != null && !TextUtils.isEmpty(appInfoW2.e())) {
                jSONObject.put("unique_id", appInfoW2.e());
            }
            g.V(context).Code(ez.W, jSONObject.toString(), null, null);
        } catch (JSONException e10) {
            ex.I("InnerInterstitialAd", "startInterstitialViaAidl, e:".concat(e10.getClass().getSimpleName()));
        }
    }

    private VideoInfo Y() {
        MetaData metaDataH_;
        if (this.S == null && (metaDataH_ = h_()) != null) {
            this.S = metaDataH_.V();
        }
        return this.S;
    }

    public RewardAdListener Code() {
        return this.C;
    }

    public IInterstitialAdStatusListener I() {
        return this.Z;
    }

    @Override // com.huawei.openalliance.ad.inter.data.a, com.huawei.openalliance.ad.inter.data.e
    public boolean V() {
        AdContentData adContentData = this.Code;
        if (adContentData != null) {
            this.S = adContentData.s();
            MetaData metaDataS = this.Code.S();
            if (metaDataS != null) {
                this.F = metaDataS.c();
            }
            if (this.Code.k() == 9) {
                return this.S != null;
            }
            if (this.Code.k() == 2 || this.Code.k() == 4) {
                return !ad.Code(this.F);
            }
        }
        return false;
    }

    @Override // com.huawei.hms.ads.inter.data.IInterstitialAd
    public void setNonwifiActionListener(INonwifiActionListener iNonwifiActionListener) {
        this.B = iNonwifiActionListener;
    }

    @Override // com.huawei.hms.ads.inter.data.IInterstitialAd
    public void setRewardAdListener(RewardAdListener rewardAdListener) {
        this.C = rewardAdListener;
    }

    @Override // com.huawei.hms.ads.inter.data.IInterstitialAd
    public void show(Context context, IInterstitialAdStatusListener iInterstitialAdStatusListener) {
        if (context == null) {
            return;
        }
        V(true);
        Code(iInterstitialAdStatusListener);
        e.Code(context).Code();
        f.Code(this);
        AppInfo appInfoW = w();
        if (appInfoW != null) {
            ex.Code("InnerInterstitialAd", "appName:" + appInfoW.L() + ", uniqueId:" + v() + ", appuniqueId:" + appInfoW.e());
        }
        if (!(context instanceof Activity)) {
            V(context);
        } else {
            Code((Activity) context);
            je.Code(context).V(context);
        }
    }
}
