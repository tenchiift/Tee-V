package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;

/* JADX INFO: loaded from: classes3.dex */
public class bg extends as {
    public bg() {
        super(aj.S);
    }

    @Override // com.huawei.hms.ads.ag, com.huawei.hms.ads.ad
    public void execute(final Context context, final String str, final RemoteCallResultCallback<String> remoteCallResultCallback) {
        Code(context, str, true, new ac() { // from class: com.huawei.hms.ads.bg.1
            @Override // com.huawei.hms.ads.ac
            public void Code(AdContentData adContentData) {
                if (adContentData == null) {
                    ag.Code(remoteCallResultCallback, bg.this.Code, br.f12682d, null, true);
                    return;
                }
                final com.huawei.openalliance.ad.inter.data.t tVar = new com.huawei.openalliance.ad.inter.data.t(adContentData);
                if (bg.this.Code(adContentData)) {
                    com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.bg.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            AnonymousClass1 anonymousClass1 = AnonymousClass1.this;
                            int iCode = bg.this.V(context, str).Code(context, tVar);
                            AnonymousClass1 anonymousClass2 = AnonymousClass1.this;
                            ag.Code(remoteCallResultCallback, bg.this.Code, 1000, Integer.valueOf(iCode), true);
                        }
                    });
                } else {
                    ag.Code(remoteCallResultCallback, bg.this.Code, br.f12684f, null, true);
                }
            }
        });
    }
}
