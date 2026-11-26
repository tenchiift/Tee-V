package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.inter.listeners.IAppDownloadManager;

/* JADX INFO: loaded from: classes3.dex */
public class as extends ag {
    private static final String Z = "CmdBaseDownload";

    public as(String str) {
        super(str);
    }

    public IAppDownloadManager V(Context context, String str) {
        IAppDownloadManager iAppDownloadManagerCode = com.huawei.hms.ads.jsb.a.Code(context).Code();
        iAppDownloadManagerCode.Code(B(str));
        if (com.huawei.openalliance.ad.utils.w.B(context)) {
            iAppDownloadManagerCode.Code(true);
        }
        return iAppDownloadManagerCode;
    }
}
