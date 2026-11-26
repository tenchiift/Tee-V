package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdSource;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18700a = "AdSourceUtil";

    public static void a(final Context context, final List<AdSource> list) {
        r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.h.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    if (!br.a(list) && context != null) {
                        for (AdSource adSource : list) {
                            if (adSource != null) {
                                SourceParam sourceParam = new SourceParam();
                                sourceParam.c(true);
                                sourceParam.b(false);
                                sourceParam.c(adSource.b());
                                com.huawei.openalliance.ad.ppskit.sourcefetch.d dVarA = com.huawei.openalliance.ad.ppskit.handlers.z.a(context.getApplicationContext()).a(sourceParam);
                                lw.b(h.f18700a, "downloadDspLogo result= %s", dVarA != null ? dp.a(dVarA.a()) : null);
                            }
                        }
                    }
                } catch (Throwable unused) {
                    lw.d(h.f18700a, "downloadDspLogo error");
                }
            }
        });
    }
}
