package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.local.a;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;

/* JADX INFO: loaded from: classes3.dex */
public class iu extends it {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16286a = "ConfirmDownloadAlertStrategy";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16287b = "115";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f16288c = "116";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f16289d = "117";

    public iu(Context context) {
        super(context);
    }

    private void a(final AppInfo appInfo, final ContentRecord contentRecord) {
        lw.b(f16286a, "showConfirmDownloadAlert, context:" + a());
        a("115", contentRecord);
        com.huawei.openalliance.ad.ppskit.download.app.f.c(a(), new com.huawei.openalliance.ad.ppskit.utils.ai.d() { // from class: com.huawei.openalliance.ad.ppskit.iu.1
            @Override // com.huawei.openalliance.ad.ppskit.utils.ai.d
            public void a() {
                iu.this.a("116", contentRecord);
                iu.this.a(appInfo);
            }

            @Override // com.huawei.openalliance.ad.ppskit.utils.ai.d
            public void b() {
                iu.this.a("117", contentRecord);
                iu.this.b(appInfo);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, ContentRecord contentRecord) {
        a.a(a(), str, contentRecord, new lf<String>() { // from class: com.huawei.openalliance.ad.ppskit.iu.2
            @Override // com.huawei.openalliance.ad.ppskit.lf
            public void a(String str2, lb<String> lbVar) {
                if (lbVar.b() != -1) {
                    lw.b(iu.f16286a, "confirm reminder reject");
                }
            }
        }, String.class);
    }

    @Override // com.huawei.openalliance.ad.ppskit.it
    public void a(AppInfo appInfo, ContentRecord contentRecord, long j) {
        if (appInfo != null && contentRecord != null) {
            a(appInfo, contentRecord);
        } else {
            lw.b(f16286a, "appInfo or contentRecord is empty");
            b(appInfo);
        }
    }
}
