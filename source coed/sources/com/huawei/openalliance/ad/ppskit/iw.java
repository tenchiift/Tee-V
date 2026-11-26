package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.local.a;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;

/* JADX INFO: loaded from: classes3.dex */
public class iw extends it {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f16302a = "30";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f16303b = "31";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f16304c = "TrafficReminder";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f16305d = 150;

    public iw(Context context) {
        super(context);
    }

    private void a(final AppInfo appInfo, final ContentRecord contentRecord) {
        int iK = appInfo.k();
        if (iK <= 0) {
            iK = f16305d;
        }
        com.huawei.openalliance.ad.ppskit.download.app.f.b(a(), iK, new com.huawei.openalliance.ad.ppskit.utils.ai.d() { // from class: com.huawei.openalliance.ad.ppskit.iw.1
            @Override // com.huawei.openalliance.ad.ppskit.utils.ai.d
            public void a() {
                a.a(iw.this.a(), "30", contentRecord, new lf<String>() { // from class: com.huawei.openalliance.ad.ppskit.iw.1.1
                    @Override // com.huawei.openalliance.ad.ppskit.lf
                    public void a(String str, lb<String> lbVar) {
                        if (lbVar.b() != -1) {
                            lw.b(iw.f16304c, " traffic reminder accept");
                        }
                    }
                }, String.class);
                iw.this.a(appInfo);
            }

            @Override // com.huawei.openalliance.ad.ppskit.utils.ai.d
            public void b() {
                a.a(iw.this.a(), "31", contentRecord, new lf<String>() { // from class: com.huawei.openalliance.ad.ppskit.iw.1.2
                    @Override // com.huawei.openalliance.ad.ppskit.lf
                    public void a(String str, lb<String> lbVar) {
                        if (lbVar.b() != -1) {
                            lw.b(iw.f16304c, " traffic reminder reject");
                        }
                    }
                }, String.class);
                iw.this.b(appInfo);
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.it
    public void a(AppInfo appInfo, ContentRecord contentRecord, long j) {
        if (appInfo == null || contentRecord == null) {
            lw.b(f16304c, "appInfo or contentRecord is empty");
            b(appInfo);
            return;
        }
        if (appInfo.getFileSize() <= ((long) appInfo.k()) * 1048576) {
            a(appInfo);
        } else {
            a(appInfo, contentRecord);
        }
    }
}
