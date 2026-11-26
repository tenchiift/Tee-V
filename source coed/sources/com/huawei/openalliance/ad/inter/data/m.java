package com.huawei.openalliance.ad.inter.data;

import android.content.Context;
import android.os.Bundle;
import com.huawei.hms.ads.AdvertiserInfo;
import com.huawei.hms.ads.ck;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jh;
import com.huawei.hms.ads.nativead.NativeAdConfiguration;
import com.huawei.openalliance.ad.beans.metadata.ContentExt;
import com.huawei.openalliance.ad.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.beans.metadata.ImpEX;
import com.huawei.openalliance.ad.beans.metadata.MetaData;
import com.huawei.openalliance.ad.constant.ba;
import com.huawei.openalliance.ad.constant.v;
import com.huawei.openalliance.ad.utils.ad;
import com.huawei.openalliance.ad.utils.ax;
import com.huawei.openalliance.ad.utils.w;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class m extends c implements g {
    private boolean B;
    private String C;
    private List<k> D;
    private k F;
    private u L;
    private String S;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private List<String> f13448a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private List<String> f13449b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f13450c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f13451d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f13452e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f13453f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f13454g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private NativeAdConfiguration f13455h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    @com.huawei.openalliance.ad.annotations.d
    private long f13456i;
    private Integer j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private String f13457k;

    public m(AdContentData adContentData) {
        super(adContentData);
        this.B = false;
        this.f13450c = false;
        this.f13451d = false;
        this.f13452e = false;
        this.f13453f = 0;
        this.j = Integer.valueOf(adContentData.aE());
        this.f13457k = adContentData.aD();
    }

    private boolean C(Context context, Bundle bundle) {
        if (context == null || !y()) {
            return false;
        }
        return B(context, bundle);
    }

    private void Code(Context context, String str, Bundle bundle) {
        ex.V("INativeAd", "api report click event.");
        jh.Code(context, m(), ax.Code(bundle), 0, 0, str, 12, com.huawei.openalliance.ad.utils.b.Code(context), V(bundle));
    }

    private void F(Context context, Bundle bundle) {
        ex.V("INativeAd", "api adShow called.");
        jh.Code(context, m(), ax.Code(bundle), Long.valueOf(Math.min(System.currentTimeMillis() - this.f13456i, s())), Integer.valueOf(t()), (Integer) 7, com.huawei.openalliance.ad.utils.b.Code(context));
    }

    private void S(Context context, Bundle bundle) {
        ex.V("INativeAd", "api report adShowStart event.");
        jh.Code(context, m(), ax.Code(bundle));
    }

    @Override // com.huawei.openalliance.ad.inter.data.g
    public u B() {
        AdContentData adContentData = this.Code;
        if (adContentData == null || adContentData.s() == null) {
            return null;
        }
        if (this.L == null) {
            u uVar = new u(this.Code.s());
            this.L = uVar;
            uVar.Code(this.Code.G());
        }
        return this.L;
    }

    public void B(String str) {
        this.f13454g = str;
        AdContentData adContentData = this.Code;
        if (adContentData != null) {
            adContentData.I(str);
        }
    }

    public void B(boolean z10) {
        this.f13451d = z10;
    }

    public boolean B(Context context, Bundle bundle) {
        if (context == null) {
            return false;
        }
        Code(true);
        com.huawei.openalliance.ad.uriaction.q qVarCode = com.huawei.openalliance.ad.uriaction.r.Code(context, m(), ak());
        boolean zCode = qVarCode.Code();
        if (zCode) {
            Code(context, qVarCode.I(), bundle);
        }
        return zCode;
    }

    public void C(boolean z10) {
        this.f13452e = z10;
    }

    public String Code() {
        MetaData metaDataH_;
        if (this.C == null && (metaDataH_ = h_()) != null) {
            this.C = ax.V(metaDataH_.Z());
        }
        return this.C;
    }

    public void Code(Context context, List<String> list) {
        if (context == null || !y()) {
            return;
        }
        new com.huawei.hms.ads.h(context, this).Code(list);
    }

    public void Code(Bundle bundle) {
    }

    public void Code(NativeAdConfiguration nativeAdConfiguration) {
        this.f13455h = nativeAdConfiguration;
    }

    public void Code(boolean z10) {
        this.B = z10;
    }

    public boolean Code(Context context, Bundle bundle) {
        if (context == null || !y()) {
            return false;
        }
        this.f13456i = System.currentTimeMillis();
        B(String.valueOf(w.Code()));
        V(this.f13456i);
        S(context, bundle);
        return true;
    }

    public List<AdvertiserInfo> E() {
        if (this.Code == null || !g_()) {
            return null;
        }
        return this.Code.aK();
    }

    @Override // com.huawei.openalliance.ad.inter.data.g
    public k I() {
        MetaData metaDataH_;
        List<ImageInfo> listC;
        if (this.F == null && (metaDataH_ = h_()) != null && (listC = metaDataH_.C()) != null && !listC.isEmpty()) {
            this.F = new k(listC.get(0));
        }
        return this.F;
    }

    public boolean I(Context context, Bundle bundle) {
        if (context == null || !y()) {
            ex.V("INativeAd", "record click event failed.");
            return false;
        }
        Code(context, v.D, bundle);
        return true;
    }

    public MaterialClickInfo V(Bundle bundle) {
        JSONObject jSONObjectV = ax.V(bundle);
        int iOptInt = jSONObjectV.optInt(ba.aj, -111111);
        Integer numValueOf = Integer.valueOf(iOptInt);
        int iOptInt2 = jSONObjectV.optInt(ba.ak, -111111);
        Integer numValueOf2 = Integer.valueOf(iOptInt2);
        String strOptString = jSONObjectV.optString(ba.al, "");
        Float fCode = ax.Code(jSONObjectV.optString(ba.ap, "-111111"), Float.valueOf(-111111.0f));
        int iOptInt3 = jSONObjectV.optInt(ba.an, -111111);
        Integer numValueOf3 = Integer.valueOf(iOptInt3);
        int iOptInt4 = jSONObjectV.optInt(ba.ao, -111111);
        Integer numValueOf4 = Integer.valueOf(iOptInt4);
        int iOptInt5 = jSONObjectV.optInt(ba.am, -111111);
        Integer numValueOf5 = Integer.valueOf(iOptInt5);
        if (iOptInt == -111111) {
            numValueOf = null;
        }
        if (iOptInt2 == -111111) {
            numValueOf2 = null;
        }
        if (!ax.D(strOptString)) {
            strOptString = null;
        }
        if (fCode.floatValue() == -111111.0f) {
            fCode = null;
        }
        if (iOptInt3 == -111111) {
            numValueOf3 = null;
        }
        if (iOptInt4 == -111111) {
            numValueOf4 = null;
        }
        if (iOptInt5 == -111111) {
            numValueOf5 = null;
        }
        return new MaterialClickInfo.a().Code(numValueOf).V(numValueOf2).Code(strOptString).Code(fCode).I(numValueOf5).Z(numValueOf3).B(numValueOf4).Code();
    }

    public String V() {
        MetaData metaDataS;
        if (this.S == null && (metaDataS = this.Code.S()) != null) {
            this.S = ax.V(metaDataS.B());
        }
        return this.S;
    }

    public void V(long j) {
        AdContentData adContentData = this.Code;
        if (adContentData != null) {
            adContentData.Z(j);
        }
    }

    public void V(Context context) {
        ck.Code(context, this.Code);
    }

    public void V(boolean z10) {
        this.f13450c = z10;
    }

    public boolean V(Context context, Bundle bundle) {
        if (context == null || !y()) {
            return false;
        }
        F(context, bundle);
        return true;
    }

    public boolean Y() {
        return this.f13450c;
    }

    @Override // com.huawei.openalliance.ad.inter.data.g
    public List<k> Z() {
        MetaData metaDataH_;
        if (this.D == null && (metaDataH_ = h_()) != null) {
            this.D = c.Code(metaDataH_.c());
        }
        return this.D;
    }

    public boolean Z(Context context, Bundle bundle) {
        return C(context, bundle);
    }

    public boolean aa() {
        return this.f13451d;
    }

    public boolean ab() {
        return this.f13452e;
    }

    public String ac() {
        MetaData metaDataH_ = h_();
        return metaDataH_ != null ? metaDataH_.L() : "";
    }

    public String ad() {
        return d();
    }

    public Double ae() {
        return null;
    }

    public String af() {
        return null;
    }

    public String ag() {
        return null;
    }

    public Bundle ah() {
        return new Bundle();
    }

    public void ai() {
    }

    public NativeAdConfiguration aj() {
        return this.f13455h;
    }

    public Map<String, String> ak() {
        HashMap map = new HashMap();
        map.put("appId", u());
        map.put("thirdId", ac());
        if (B() == null) {
            return map;
        }
        map.put("linked_custom_show_id", p());
        int iL = B().L();
        ex.V("INativeAd", "buildLinkedAdConfig, set progress from native view " + iL);
        map.put("linked_custom_linked_video_mode", String.valueOf(ap()));
        map.put("linked_custom_return_ad_direct", B().h() ? "true" : "false");
        map.put("linked_custom_mute_state", B().a());
        map.put("linked_custom_video_progress", String.valueOf(iL));
        return map;
    }

    public Integer ao() {
        return this.j;
    }

    public int ap() {
        AdContentData adContentData = this.Code;
        if (adContentData != null) {
            this.f13453f = adContentData.H();
        }
        return this.f13453f;
    }

    public String aq() {
        AdContentData adContentData = this.Code;
        if (adContentData != null) {
            return adContentData.an();
        }
        return null;
    }

    @Override // com.huawei.openalliance.ad.inter.data.g
    public boolean d_() {
        AdContentData adContentData = this.Code;
        return adContentData != null && adContentData.ak() == 1;
    }

    @Override // com.huawei.openalliance.ad.inter.data.g
    public List<FeedbackInfo> f_() {
        AdContentData adContentData = this.Code;
        if (adContentData != null) {
            return adContentData.aB();
        }
        return null;
    }

    public boolean g_() {
        AdContentData adContentData = this.Code;
        if (adContentData != null) {
            return !ad.Code(adContentData.aK());
        }
        return false;
    }

    @Override // com.huawei.openalliance.ad.inter.data.g
    public List<String> l() {
        AdContentData adContentData;
        List<String> listN;
        if (this.f13448a == null && (adContentData = this.Code) != null && (listN = adContentData.n()) != null && listN.size() > 0) {
            this.f13448a = listN;
        }
        return this.f13448a;
    }

    @Override // com.huawei.openalliance.ad.inter.data.g
    public List<String> o() {
        AdContentData adContentData;
        if (this.f13449b == null && (adContentData = this.Code) != null) {
            List<String> listU = adContentData.U();
            if (!ad.Code(listU) && listU.size() > 0) {
                this.f13449b = listU;
            }
        }
        return this.f13449b;
    }

    @Override // com.huawei.openalliance.ad.inter.data.c
    public String p() {
        return this.f13454g;
    }

    public Map<String, String> r() {
        AdContentData adContentData = this.Code;
        if (adContentData == null) {
            return null;
        }
        List<ImpEX> listAx = adContentData.ax();
        List<ContentExt> listAy = this.Code.ay();
        HashMap map = new HashMap();
        if (!ad.Code(listAy)) {
            for (ContentExt contentExt : listAy) {
                map.put(contentExt.Code(), ax.V(contentExt.V()));
            }
        }
        if (!ad.Code(listAx)) {
            for (ImpEX impEX : listAx) {
                map.put(impEX.Code(), ax.V(impEX.V()));
            }
        }
        return map;
    }
}
