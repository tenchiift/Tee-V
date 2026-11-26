package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.VideoInfo;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dn;

/* JADX INFO: loaded from: classes3.dex */
public class sh extends nx implements ss {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17561b = "RewardVideoViewPresenter";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f17562c;

    public sh(Context context, yn ynVar) {
        a(ynVar);
        this.f17562c = context;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ss
    public void a() {
        th.d(this.f17562c, this.f17192a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ss
    public void a(int i10) {
        an.a(this.f17562c, this.f17192a, i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ss
    public void a(long j, long j10, long j11) {
        long j12 = 0;
        if (j == 0 || j >= j11) {
            return;
        }
        long j13 = j11 - j;
        if (j10 != 0 && j10 < j11) {
            j12 = j11 - j10;
        }
        an.a(this.f17562c, this.f17192a, j13, j12);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ss
    public void a(long j, long j10, long j11, long j12) {
        th.c(this.f17562c, this.f17192a, j, j10, (int) j11, (int) j12);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ss
    public void a(Context context, long j, long j10, int i10) {
        an.a(context, this.f17192a, j, j10, i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ss
    public void a(ContentRecord contentRecord) {
        this.f17192a = contentRecord;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ss
    public void a(final VideoInfo videoInfo) {
        if (videoInfo == null) {
            return;
        }
        lw.b(f17561b, "checkVideoHash");
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sh.1
            @Override // java.lang.Runnable
            public void run() {
                if (de.i(videoInfo.getVideoDownloadUrl()) || videoInfo.b(sh.this.f17562c)) {
                    dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.sh.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            ((yn) sh.this.f()).a(videoInfo, true);
                        }
                    });
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.ss
    public void a(String str) {
        ContentRecord contentRecord = this.f17192a;
        if (contentRecord == null) {
            return;
        }
        contentRecord.c(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ss
    public void b() {
        th.g(this.f17562c, this.f17192a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ss
    public void b(long j, long j10, long j11, long j12) {
        th.b(this.f17562c, this.f17192a, j, j10, (int) j11, (int) j12);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ss
    public boolean c() {
        if (this.f17192a == null) {
            return false;
        }
        return com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17562c).e(this.f17192a.ac());
    }
}
