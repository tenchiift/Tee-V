package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.download.local.AppLocalDownloadTask;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;

/* JADX INFO: loaded from: classes3.dex */
public class zn implements com.huawei.openalliance.ad.ppskit.download.local.base.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20310a = "RewardViewOLSCL";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final PPSRewardView f20311b;

    public zn(PPSRewardView pPSRewardView) {
        this.f20311b = pPSRewardView;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
    public void a(AppLocalDownloadTask appLocalDownloadTask) {
        this.f20311b.a();
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
    public void a(String str) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
    public void a(String str, int i10) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
    public void b(AppLocalDownloadTask appLocalDownloadTask) {
        lw.b(f20310a, "onStatusChanged");
        if (appLocalDownloadTask != null) {
            int status = appLocalDownloadTask.getStatus();
            lw.b(f20310a, "status:" + status);
            if (2 == status) {
                this.f20311b.b("3");
            }
        }
        this.f20311b.a();
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
    public void b(String str) {
        this.f20311b.a();
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.local.base.e
    public void c(String str) {
    }
}
