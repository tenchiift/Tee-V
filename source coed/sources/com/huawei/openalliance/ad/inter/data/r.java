package com.huawei.openalliance.ad.inter.data;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.huawei.hms.ads.dg;
import com.huawei.hms.ads.di;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.je;
import com.huawei.hms.ads.jf;
import com.huawei.openalliance.ad.beans.metadata.MetaData;
import com.huawei.openalliance.ad.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.inter.listeners.INonwifiActionListener;
import com.huawei.openalliance.ad.ppskit.constant.eq;
import com.huawei.openalliance.ad.ppskit.ez;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class r extends a implements i {
    private VideoInfo B;
    private boolean C;
    private boolean D;
    private transient INonwifiActionListener F;
    private RewardItem L;
    private transient com.huawei.openalliance.ad.inter.listeners.g S;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private com.huawei.openalliance.ad.inter.listeners.h f13461c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f13462d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f13463e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f13464f;

    public r(AdContentData adContentData) {
        super(adContentData);
        this.C = false;
        this.f13462d = 1;
        this.f13463e = true;
        this.f13464f = true;
        if (adContentData.M() == null || adContentData.N() == 0) {
            return;
        }
        this.L = new RewardItem(adContentData.M(), adContentData.N());
    }

    private void Code(Activity activity) {
        ex.V("RewardAd", "startRewardViaActivity");
        Intent intent = new Intent();
        intent.setAction(w.f13324af);
        intent.setPackage(com.huawei.openalliance.ad.utils.w.Z(activity));
        intent.putExtra("content_id", L());
        intent.putExtra("slotid", n());
        intent.putExtra("sdk_version", "13.4.66.300");
        intent.putExtra("request_id", i_());
        intent.putExtra("audio_focus_type", this.f13462d);
        intent.putExtra("is_mute", this.f13463e);
        intent.putExtra("show_id", p());
        intent.putExtra("mobile_data_alert_switch", aa());
        intent.putExtra("custom_data_key", G());
        intent.putExtra("user_id_key", H());
        if (this.F != null) {
            VideoInfo videoInfoAb = ab();
            if (videoInfoAb != null) {
                intent.putExtra(eq.f14852a, this.F.Code(videoInfoAb.Z()));
            }
            AppInfo appInfoW = w();
            if (appInfoW != null) {
                intent.putExtra(eq.f14853b, this.F.Code(appInfoW, appInfoW.B()));
            }
        }
        Code(activity, intent);
        AppInfo appInfoW2 = w();
        if (appInfoW2 != null && !TextUtils.isEmpty(appInfoW2.e())) {
            intent.putExtra("unique_id", appInfoW2.e());
        }
        intent.setClipData(w.cH);
        activity.startActivityForResult(intent, 1);
    }

    private void Code(Context context, Intent intent) {
        String strU = this.Code.u();
        if (com.huawei.openalliance.ad.utils.w.B(context) && strU != null && jf.F(strU)) {
            intent.addFlags(268959744);
            intent.putExtra("add_flag_activity_new_task", true);
        }
    }

    private void V(Context context) {
        ex.V("RewardAd", "startRewardViaAidl");
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("content_id", L());
            jSONObject.put("slotid", n());
            jSONObject.put("sdk_version", "13.4.66.300");
            jSONObject.put("request_id", i_());
            jSONObject.put("audio_focus_type", this.f13462d);
            jSONObject.put("is_mute", this.f13463e);
            jSONObject.put("show_id", p());
            jSONObject.put("custom_data_key", G());
            jSONObject.put("mobile_data_alert_switch", aa());
            jSONObject.put("user_id_key", H());
            if (this.F != null) {
                VideoInfo videoInfoAb = ab();
                if (videoInfoAb != null) {
                    jSONObject.put(eq.f14852a, this.F.Code(videoInfoAb.Z()));
                }
                AppInfo appInfoW = w();
                if (appInfoW != null) {
                    jSONObject.put(eq.f14853b, this.F.Code(appInfoW, appInfoW.B()));
                }
            }
            AppInfo appInfoW2 = w();
            if (appInfoW2 != null && !TextUtils.isEmpty(appInfoW2.e())) {
                jSONObject.put("unique_id", appInfoW2.e());
            }
            com.huawei.openalliance.ad.ipc.g.V(context).Code(ez.L, jSONObject.toString(), null, null);
        } catch (JSONException e10) {
            ex.I("RewardAd", "startRewardViaAidl, e:".concat(e10.getClass().getSimpleName()));
        }
    }

    private void V(Context context, com.huawei.openalliance.ad.inter.listeners.g gVar) {
        ex.V("RewardAd", "showAd");
        if (context == null) {
            return;
        }
        Code(gVar);
        di.Code(context).Code();
        dg.Code(this);
        AppInfo appInfoW = w();
        if (appInfoW != null) {
            ex.Code("RewardAd", "appName:" + appInfoW.L() + ", uniqueId:" + v() + ", appuniqueId:" + appInfoW.e());
        }
        if (!(context instanceof Activity)) {
            V(context);
        } else {
            Code((Activity) context);
            je.Code(context).V(context);
        }
    }

    private VideoInfo ab() {
        MetaData metaDataH_;
        if (this.B == null && (metaDataH_ = h_()) != null) {
            this.B = metaDataH_.V();
        }
        return this.B;
    }

    @Override // com.huawei.openalliance.ad.inter.data.a, com.huawei.openalliance.ad.inter.data.e
    public RewardItem B() {
        return this.L;
    }

    @Override // com.huawei.openalliance.ad.inter.data.a
    public boolean C() {
        return this.D;
    }

    public void Code(int i10) {
        this.f13462d = i10;
    }

    public void Code(Activity activity, com.huawei.openalliance.ad.inter.listeners.g gVar) {
        V(activity, gVar);
    }

    public void Code(Context context, com.huawei.openalliance.ad.inter.listeners.g gVar) {
        V(context, gVar);
    }

    public void Code(com.huawei.openalliance.ad.inter.listeners.g gVar) {
        this.S = gVar;
    }

    public void Code(com.huawei.openalliance.ad.inter.listeners.h hVar) {
        this.f13461c = hVar;
    }

    @Override // com.huawei.openalliance.ad.inter.data.a
    public void Code(boolean z10) {
        this.D = z10;
    }

    public com.huawei.openalliance.ad.inter.listeners.h I() {
        return this.f13461c;
    }

    @Override // com.huawei.openalliance.ad.inter.data.a
    public void V(boolean z10) {
        this.C = z10;
    }

    @Override // com.huawei.openalliance.ad.inter.data.a, com.huawei.openalliance.ad.inter.data.e
    public boolean V() {
        AdContentData adContentData = this.Code;
        if (adContentData != null) {
            this.B = adContentData.s();
        }
        return this.B != null;
    }

    public com.huawei.openalliance.ad.inter.listeners.g Y() {
        return this.S;
    }

    @Override // com.huawei.openalliance.ad.inter.data.a, com.huawei.openalliance.ad.inter.data.e
    public boolean Z() {
        return this.C;
    }

    public void a_(boolean z10) {
        this.f13463e = z10;
    }

    public boolean aa() {
        return this.f13464f;
    }

    public void b_(boolean z10) {
        this.f13464f = z10;
    }
}
