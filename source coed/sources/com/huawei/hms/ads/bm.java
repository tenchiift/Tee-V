package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;

/* JADX INFO: loaded from: classes3.dex */
public class bm extends bi {
    private static final String Z = "JsbReportPlayPauseEvent";

    public bm() {
        super(aj.f12665l);
    }

    @Override // com.huawei.hms.ads.ag, com.huawei.hms.ads.ad
    public void execute(final Context context, String str, final RemoteCallResultCallback<String> remoteCallResultCallback) {
        ex.Code(Z, "start");
        final AdEventReport adEventReport = (AdEventReport) com.huawei.openalliance.ad.utils.aa.Code(str, AdEventReport.class, new Class[0]);
        Code(context, str, new ac() { // from class: com.huawei.hms.ads.bm.1
            @Override // com.huawei.hms.ads.ac
            public void Code(AdContentData adContentData) {
                AdEventReport adEventReport2 = adEventReport;
                if (adEventReport2 != null) {
                    jh.Code(context, adContentData, "playPause", Long.valueOf(adEventReport2.b() == null ? 0L : adEventReport.b().longValue()), Long.valueOf(adEventReport.c() != null ? adEventReport.c().longValue() : 0L), Integer.valueOf(adEventReport.d() == null ? 0 : adEventReport.d().intValue()), Integer.valueOf(adEventReport.e() != null ? adEventReport.e().intValue() : 0));
                }
                bm.this.V(remoteCallResultCallback, true);
            }
        });
    }
}
