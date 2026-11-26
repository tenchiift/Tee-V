package com.huawei.hms.ads;

import android.content.Context;
import android.view.View;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.views.PPSNativeView;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class bz implements by {
    private static final String Code = "bz";
    private com.huawei.openalliance.ad.inter.data.m B;
    private PPSNativeView.e C;
    private View I;
    private Context V;
    private AdContentData Z;

    public bz(Context context, View view) {
        this.V = context;
        Code(view);
    }

    private void Code(com.huawei.openalliance.ad.uriaction.q qVar) {
        jh.Code(this.V, this.Z, 0, 0, qVar.I(), com.huawei.openalliance.ad.utils.b.Code(I()), com.huawei.openalliance.ad.utils.bb.V(I()));
    }

    @Override // com.huawei.hms.ads.by
    public void Code() {
        jh.Code(this.V, this.Z);
    }

    @Override // com.huawei.hms.ads.by
    public void Code(long j, int i10) {
        jh.Code(this.V, this.Z, j, i10);
    }

    public final void Code(View view) {
        this.I = view;
    }

    @Override // com.huawei.hms.ads.by
    public void Code(com.huawei.openalliance.ad.inter.data.m mVar) {
        this.B = mVar;
        this.Z = mVar != null ? mVar.m() : null;
    }

    @Override // com.huawei.hms.ads.by
    public void Code(PPSNativeView.e eVar) {
        this.C = eVar;
    }

    @Override // com.huawei.hms.ads.by
    public void Code(Long l10, Integer num, Integer num2, boolean z10) {
        jg.a aVar = new jg.a();
        if (z10) {
            aVar.V(Long.valueOf(com.huawei.openalliance.ad.utils.w.Code()));
        }
        String strCode = com.huawei.openalliance.ad.utils.bb.Code(I());
        com.huawei.openalliance.ad.inter.data.m mVar = this.B;
        if (mVar != null) {
            ex.Code(Code, "slotId: %s, contentId: %s, slot pos: %s", mVar.n(), this.B.L(), strCode);
        }
        aVar.Code(l10).Code(num).V(num2).I(strCode).Code(com.huawei.openalliance.ad.utils.b.Code(I()));
        jh.Code(this.V, this.Z, aVar.Code());
    }

    @Override // com.huawei.hms.ads.by
    public void Code(String str) {
        AdContentData adContentData = this.Z;
        if (adContentData == null) {
            return;
        }
        adContentData.I(str);
    }

    @Override // com.huawei.hms.ads.by
    public void Code(List<String> list) {
        jh.Code(this.V, this.Z, 0, 0, list);
    }

    public View I() {
        return this.I;
    }

    @Override // com.huawei.hms.ads.by
    public boolean V() {
        com.huawei.openalliance.ad.inter.data.m mVar = this.B;
        if (mVar == null) {
            return false;
        }
        mVar.Code(true);
        ex.Code(Code, "deal click");
        com.huawei.openalliance.ad.uriaction.q qVarCode = com.huawei.openalliance.ad.uriaction.r.Code(this.V, this.Z, this.B.ak());
        boolean zCode = qVarCode.Code();
        if (zCode) {
            Code(qVarCode);
            PPSNativeView.e eVar = this.C;
            if (eVar != null) {
                eVar.V();
                this.C.I();
            }
        }
        return zCode;
    }
}
