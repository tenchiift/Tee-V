package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.views.PPSNativeView;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ie extends fz implements ir {
    private static final String V = "ie";
    private PPSNativeView.e B;
    private Context I;
    private com.huawei.openalliance.ad.inter.data.m Z;

    public ie(Context context, jy jyVar) {
        this.I = context;
        Code(jyVar);
    }

    private void Code(com.huawei.openalliance.ad.uriaction.q qVar, MaterialClickInfo materialClickInfo, Integer num) {
        jh.Code(this.I, this.Code, 0, 0, qVar.I(), num.intValue(), materialClickInfo, com.huawei.openalliance.ad.utils.b.Code(I()), com.huawei.openalliance.ad.utils.bb.V(I()));
    }

    @Override // com.huawei.hms.ads.ir
    public void Code() {
        jh.Code(this.I, this.Code);
    }

    @Override // com.huawei.hms.ads.ir
    public void Code(long j, int i10) {
        jh.Code(this.I, this.Code, j, i10);
    }

    @Override // com.huawei.hms.ads.ir
    public void Code(com.huawei.openalliance.ad.inter.data.m mVar) {
        this.Z = mVar;
        this.Code = mVar != null ? mVar.m() : null;
    }

    @Override // com.huawei.hms.ads.ir
    public void Code(PPSNativeView.e eVar) {
        this.B = eVar;
    }

    @Override // com.huawei.hms.ads.ir
    public void Code(Long l10, Integer num, Integer num2, boolean z10) {
        String strB = B();
        com.huawei.openalliance.ad.inter.data.m mVar = this.Z;
        if (mVar != null) {
            ex.Code(V, "slotId: %s, contentId: %s, slot pos: %s", mVar.n(), this.Z.L(), strB);
        }
        jg.a aVar = new jg.a();
        if (z10) {
            aVar.V(Long.valueOf(com.huawei.openalliance.ad.utils.w.Code()));
        }
        aVar.Code(l10).Code(num).V(num2).I(strB).Code(com.huawei.openalliance.ad.utils.b.Code(I()));
        jh.Code(this.I, this.Code, aVar.Code());
    }

    @Override // com.huawei.hms.ads.ir
    public void Code(List<String> list) {
        jh.Code(this.I, this.Code, 0, 0, list);
    }

    @Override // com.huawei.hms.ads.ir
    public boolean Code(MaterialClickInfo materialClickInfo, Integer num) {
        com.huawei.openalliance.ad.inter.data.m mVar = this.Z;
        if (mVar == null) {
            return false;
        }
        mVar.Code(true);
        ex.Code(V, "deal click");
        com.huawei.openalliance.ad.uriaction.q qVarCode = com.huawei.openalliance.ad.uriaction.r.Code(this.I, this.Code, this.Z.ak());
        boolean zCode = qVarCode.Code();
        if (zCode) {
            Code(qVarCode, materialClickInfo, num);
            PPSNativeView.e eVar = this.B;
            if (eVar != null) {
                eVar.V();
                this.B.I();
            }
        }
        return zCode;
    }

    @Override // com.huawei.hms.ads.ir
    public void V() {
        jh.V(this.I, this.Code);
    }

    @Override // com.huawei.hms.ads.ir
    public void V(String str) {
        AdContentData adContentData = this.Code;
        if (adContentData == null) {
            return;
        }
        adContentData.c(str);
    }
}
