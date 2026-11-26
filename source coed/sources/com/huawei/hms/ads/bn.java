package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;

/* JADX INFO: loaded from: classes3.dex */
public class bn extends bi {
    private static final String Z = "JsbReportPlayResumeEvent";

    public bn() {
        super(aj.f12665l);
    }

    @Override // com.huawei.hms.ads.ag, com.huawei.hms.ads.ad
    public void execute(final Context context, String str, final RemoteCallResultCallback<String> remoteCallResultCallback) {
        ex.Code(Z, "start");
        Code(context, str, new ac() { // from class: com.huawei.hms.ads.bn.1
            @Override // com.huawei.hms.ads.ac
            public void Code(AdContentData adContentData) {
                jh.Code(context, adContentData, "playResume", (Long) null, (Long) null, (Integer) null, (Integer) null);
                bn.this.V(remoteCallResultCallback, true);
            }
        });
    }
}
