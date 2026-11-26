package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.beans.inner.AnalysisEventReport;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ik extends fz implements ix {
    private Context I;
    private com.huawei.openalliance.ad.inter.data.o Z;

    public ik(Context context, jz jzVar) {
        this.I = context;
        Code(jzVar);
    }

    private void Code(com.huawei.openalliance.ad.uriaction.q qVar, MaterialClickInfo materialClickInfo) {
        jh.Code(this.I, this.Code, 0, 0, qVar.I(), materialClickInfo, com.huawei.openalliance.ad.utils.b.Code(I()), com.huawei.openalliance.ad.utils.bb.V(I()));
    }

    @Override // com.huawei.hms.ads.ix
    public void Code() {
        jh.Code(this.I, this.Code, 0, 0, (List<String>) null);
    }

    @Override // com.huawei.hms.ads.ix
    public void Code(long j, int i10) {
        jh.Code(this.I, this.Code, j, i10);
    }

    @Override // com.huawei.hms.ads.ix
    public void Code(long j, int i10, Integer num) {
        String strB = B();
        com.huawei.openalliance.ad.inter.data.o oVar = this.Z;
        if (oVar != null) {
            ex.Code("PlacementAdPresenter", "slotId: %s, contentId: %s, slot pos: %s", oVar.n(), this.Z.L(), strB);
        }
        jg.a aVar = new jg.a();
        if (num != null) {
            aVar.V(Long.valueOf(com.huawei.openalliance.ad.utils.w.Code()));
        }
        aVar.Code(Long.valueOf(j)).Code(Integer.valueOf(i10)).V(num).I(strB).Code(com.huawei.openalliance.ad.utils.b.Code(I()));
        jh.Code(this.I, this.Code, aVar.Code());
    }

    @Override // com.huawei.hms.ads.ix
    public void Code(MaterialClickInfo materialClickInfo) {
        com.huawei.openalliance.ad.inter.data.o oVar = this.Z;
        if (oVar == null) {
            return;
        }
        oVar.Code(true);
        ex.Code("PlacementAdPresenter", "begin to deal click");
        HashMap map = new HashMap();
        map.put("appId", this.Z.u());
        map.put("thirdId", this.Z.Code());
        com.huawei.openalliance.ad.uriaction.q qVarCode = com.huawei.openalliance.ad.uriaction.r.Code(this.I, this.Code, map);
        if (qVarCode.Code()) {
            Code(qVarCode, materialClickInfo);
        }
    }

    @Override // com.huawei.hms.ads.ix
    public void Code(com.huawei.openalliance.ad.inter.data.o oVar) {
        this.Z = oVar;
        this.Code = oVar != null ? oVar.m() : null;
    }

    @Override // com.huawei.hms.ads.ix
    public void Code(String str, int i10, int i11, com.huawei.openalliance.ad.inter.data.o oVar) {
        AdContentData adContentDataM = oVar.m();
        AnalysisEventReport analysisEventReport = new AnalysisEventReport();
        analysisEventReport.Code(str);
        analysisEventReport.Code(i10);
        analysisEventReport.V(i11);
        analysisEventReport.Code(adContentDataM);
        if (adContentDataM != null) {
            analysisEventReport.S(adContentDataM.aD());
            analysisEventReport.F(adContentDataM.D());
            analysisEventReport.C(adContentDataM.L());
            analysisEventReport.I(adContentDataM.aE());
        }
        com.huawei.openalliance.ad.ipc.g.V(this.I).Code(com.huawei.openalliance.ad.ppskit.ez.E, com.huawei.openalliance.ad.utils.aa.V(analysisEventReport), null, null);
    }

    @Override // com.huawei.hms.ads.ix
    public void Code(boolean z10) {
        jh.Code(this.I, this.Code, z10);
    }

    @Override // com.huawei.hms.ads.ix
    public void V() {
        jh.Code(this.I, this.Code);
    }
}
