package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.beans.metadata.Om;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class gq {
    private static final String Code = "AdSessionAgentFactory";

    public static hl Code(Context context, AdContentData adContentData, gk gkVar, boolean z10) {
        hf hfVarCode;
        if (adContentData == null || context == null) {
            return new gt();
        }
        if (z10 && (gkVar == null || gkVar.getOpenMeasureView() == null)) {
            ex.V(Code, "MeasureView is null");
            return new gt();
        }
        if (!gp.Code()) {
            return new gt();
        }
        ex.Code(Code, "AdSessionAgent is avalible");
        gp gpVar = new gp();
        List<Om> listAi = adContentData.ai();
        if (listAi == null) {
            ex.V(Code, "Oms is null");
            return gpVar;
        }
        if (adContentData.s() != null || (adContentData.t() != null && "video/mp4".equals(adContentData.t().Code()))) {
            ex.V(Code, "Video adsession");
            hi hiVar = hi.VIDEO;
            hn hnVar = hn.VIEWABLE;
            ho hoVar = ho.NATIVE;
            hfVarCode = hf.Code(hiVar, hnVar, hoVar, hoVar, false);
        } else {
            hfVarCode = hf.Code(hi.NATIVE_DISPLAY, hn.VIEWABLE, ho.NATIVE, ho.NONE, false);
        }
        if (hfVarCode != null) {
            ex.V(Code, "init adSessionAgent");
            gpVar.Code(context, listAi, hfVarCode);
            if (z10) {
                gpVar.Code(gkVar.getOpenMeasureView());
            }
        }
        return gpVar;
    }
}
