package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.download.app.c;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;

/* JADX INFO: loaded from: classes3.dex */
public class dl extends dk {
    private static final String B = "117";
    private static final String I = "115";
    private static final String V = "ConfirmDownloadAlertStrategy";
    private static final String Z = "116";

    public static class a implements RemoteCallResultCallback<String> {
        private a() {
        }

        @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
        public void onRemoteCallResult(String str, CallResult<String> callResult) {
            if (callResult.getCode() != -1) {
                ex.V(dl.V, "confirm reminder reject");
            }
        }
    }

    public dl(Context context) {
        super(context);
    }

    private void Code(final com.huawei.openalliance.ad.inter.data.AppInfo appInfo, final AdContentData adContentData) {
        ex.V(V, "showConfirmDownloadAlert, context:" + Code());
        Code("115", adContentData);
        com.huawei.openalliance.ad.download.app.f.Code(Code(), new com.huawei.openalliance.ad.utils.n.a() { // from class: com.huawei.hms.ads.dl.1
            @Override // com.huawei.openalliance.ad.utils.n.a
            public void Code() {
                dl.this.Code("116", adContentData);
                dl.this.Code(appInfo);
            }

            @Override // com.huawei.openalliance.ad.utils.n.a
            public void V() {
                dl.this.Code("117", adContentData);
                dl.this.V(appInfo);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(String str, AdContentData adContentData) {
        c.Code(this.Code, str, adContentData, new a(), String.class);
    }

    @Override // com.huawei.hms.ads.dk
    public void Code(com.huawei.openalliance.ad.inter.data.AppInfo appInfo, AdContentData adContentData, long j) {
        if (appInfo != null && adContentData != null) {
            Code(appInfo, adContentData);
        } else {
            ex.V(V, "appInfo or contentRecord is empty");
            V(appInfo);
        }
    }
}
