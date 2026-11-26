package com.huawei.hms.ads;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.ads.instreamad.InstreamAdLoadListener;
import com.huawei.openalliance.ad.inter.HiAd;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class z implements y, com.huawei.openalliance.ad.inter.listeners.p {
    private InstreamAdLoadListener B;
    private int C;
    private boolean D = false;
    private com.huawei.openalliance.ad.inter.o.a F;
    private Context I;
    private int L;
    private int S;
    private String V;
    private com.huawei.openalliance.ad.inter.o Z;

    public z(Context context, String str) {
        this.V = str;
        Context applicationContext = context.getApplicationContext();
        this.I = applicationContext;
        this.F = new com.huawei.openalliance.ad.inter.o.a(applicationContext);
        this.L = com.huawei.openalliance.ad.utils.m.I(this.I);
    }

    private void V(AdParam adParam) {
        com.huawei.openalliance.ad.inter.o.a aVar;
        if (adParam == null || (aVar = this.F) == null) {
            return;
        }
        aVar.Code(cj.Code(adParam.V())).Code(new String[]{this.V}).Code(this.L).Code(false).V(true);
        com.huawei.openalliance.ad.inter.o oVarCode = this.F.Code();
        this.Z = oVarCode;
        oVarCode.V(adParam.getTargetingContentUrl());
        this.Z.V(adParam.getGender());
        this.Z.Code(adParam.getKeywords());
        this.Z.I(adParam.I());
        this.Z.Code(adParam.C());
        HiAd.getInstance(this.I).setCountryCode(adParam.Z());
    }

    private void Z(int i10) {
        InstreamAdLoadListener instreamAdLoadListener = this.B;
        if (instreamAdLoadListener != null) {
            instreamAdLoadListener.onAdFailed(i10);
        }
    }

    @Override // com.huawei.hms.ads.y
    public void Code(int i10) {
        this.C = i10;
    }

    @Override // com.huawei.hms.ads.y
    public void Code(AdParam adParam) {
        if (TextUtils.isEmpty(this.V)) {
            Z(1);
            ex.V("InstreamAdLoadMediator", "ad unit id is invalid.");
            return;
        }
        if (this.C <= 0) {
            Z(1);
            ex.V("InstreamAdLoadMediator", "totalDuration is invalid.");
            return;
        }
        if (this.D) {
            Z(4);
            ex.V("InstreamAdLoadMediator", "ad is loading.");
            return;
        }
        k.Code().Code(this.I);
        V(adParam);
        com.huawei.openalliance.ad.inter.o oVar = this.Z;
        if (oVar != null) {
            this.D = true;
            oVar.Code(this, this.C, this.S);
        }
    }

    @Override // com.huawei.hms.ads.y
    public void Code(InstreamAdLoadListener instreamAdLoadListener) {
        this.B = instreamAdLoadListener;
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.p
    public void Code(Map<String, List<com.huawei.openalliance.ad.inter.data.h>> map) {
        this.D = false;
        if (!map.keySet().contains(this.V)) {
            Z(3);
            return;
        }
        List<com.huawei.openalliance.ad.inter.data.h> list = map.get(this.V);
        if (list == null || list.size() <= 0) {
            Z(3);
            return;
        }
        ArrayList arrayList = new ArrayList();
        Iterator<com.huawei.openalliance.ad.inter.data.h> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(new x(this.I, it.next()));
        }
        if (this.B != null) {
        }
    }

    @Override // com.huawei.hms.ads.y
    public boolean Code() {
        return this.D;
    }

    @Override // com.huawei.openalliance.ad.inter.listeners.p
    public void I(int i10) {
        Z(ci.Code(i10));
        this.D = false;
    }

    @Override // com.huawei.hms.ads.y
    public void V(int i10) {
        this.S = i10;
    }
}
