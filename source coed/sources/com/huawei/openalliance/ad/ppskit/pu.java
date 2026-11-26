package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Om;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class pu {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17319a = "AdSessionAgentFactory";

    public static qp a(Context context, AdContentData adContentData, pp ppVar, boolean z10) {
        qj qjVarA;
        if (adContentData == null || context == null) {
            lw.b(f17319a, "adContentData or context is null");
            return new px();
        }
        if (z10 && (ppVar == null || ppVar.getOpenMeasureView() == null)) {
            lw.b(f17319a, "MeasureView is null");
            return new px();
        }
        if (!pt.a()) {
            lw.a(f17319a, "AdSessionAgent is not avalible");
            return new px();
        }
        lw.a(f17319a, "AdSessionAgent is avalible");
        pt ptVar = new pt();
        List<Om> listAh = adContentData.ah();
        if (listAh == null) {
            lw.b(f17319a, "Oms is null");
            return ptVar;
        }
        if (adContentData.e() == null || (adContentData.e().b() == null && (adContentData.e().s() == null || !"video/mp4".equals(adContentData.e().s().a())))) {
            qjVarA = qj.a(qm.NATIVE_DISPLAY, qr.VIEWABLE, qs.NATIVE, qs.NONE, false);
        } else {
            lw.b(f17319a, "Video adsession");
            qm qmVar = qm.VIDEO;
            qr qrVar = qr.VIEWABLE;
            qs qsVar = qs.NATIVE;
            qjVarA = qj.a(qmVar, qrVar, qsVar, qsVar, false);
        }
        if (qjVarA != null) {
            lw.b(f17319a, "init adSessionAgent");
            ptVar.a(context, listAh, qjVarA);
            if (z10) {
                ptVar.a(ppVar.getOpenMeasureView());
            }
        }
        return ptVar;
    }
}
