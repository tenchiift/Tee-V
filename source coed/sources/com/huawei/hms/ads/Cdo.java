package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.download.app.c;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;

/* JADX INFO: renamed from: com.huawei.hms.ads.do, reason: invalid class name */
/* JADX INFO: loaded from: classes3.dex */
public class Cdo extends dk {
    public static final String I = "16";
    public static final String V = "15";
    private static final String Z = "AlertReminder";

    public Cdo(Context context) {
        super(context);
    }

    private void I(final com.huawei.openalliance.ad.inter.data.AppInfo appInfo, final AdContentData adContentData, long j) {
        ex.V(Z, "showNonWifiAlert, context:" + Code());
        com.huawei.openalliance.ad.download.app.f.V(Code(), j, new com.huawei.openalliance.ad.utils.n.a() { // from class: com.huawei.hms.ads.do.1
            @Override // com.huawei.openalliance.ad.utils.n.a
            public void Code() {
                c.Code(Cdo.this.Code, "15", adContentData, new RemoteCallResultCallback<String>() { // from class: com.huawei.hms.ads.do.1.1
                    @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                    public void onRemoteCallResult(String str, CallResult<String> callResult) {
                        if (callResult.getCode() != -1) {
                            ex.V(Cdo.Z, " traffic reminder accept");
                        }
                    }
                }, String.class);
                Cdo.this.Code(appInfo);
            }

            @Override // com.huawei.openalliance.ad.utils.n.a
            public void V() {
                c.Code(Cdo.this.Code, "16", adContentData, new RemoteCallResultCallback<String>() { // from class: com.huawei.hms.ads.do.1.2
                    @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                    public void onRemoteCallResult(String str, CallResult<String> callResult) {
                        if (callResult.getCode() != -1) {
                            ex.V(Cdo.Z, " traffic reminder reject");
                        }
                    }
                }, String.class);
                Cdo.this.V(appInfo);
            }
        });
    }

    @Override // com.huawei.hms.ads.dk
    public void Code(com.huawei.openalliance.ad.inter.data.AppInfo appInfo, AdContentData adContentData, long j) {
        if (appInfo != null && adContentData != null) {
            I(appInfo, adContentData, j);
        } else {
            ex.V(Z, "appInfo or contentRecord is empty");
            V(appInfo);
        }
    }
}
