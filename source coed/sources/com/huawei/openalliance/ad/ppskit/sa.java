package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.views.InterstitialVideoView;

/* JADX INFO: loaded from: classes3.dex */
public class sa extends nx {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private InterstitialVideoView f17532b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f17533c;

    public sa(Context context, InterstitialVideoView interstitialVideoView) {
        a(interstitialVideoView);
        this.f17533c = context;
    }

    @Override // com.huawei.openalliance.ad.ppskit.nx, com.huawei.openalliance.ad.ppskit.ny
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public InterstitialVideoView f() {
        return this.f17532b;
    }

    public void a(long j, long j10, long j11) {
        long j12 = 0;
        if (j == 0 || j >= j11) {
            return;
        }
        long j13 = j11 - j;
        if (j10 != 0 && j10 < j11) {
            j12 = j11 - j10;
        }
        an.a(this.f17533c, this.f17192a, j13, j12);
    }

    public void a(long j, long j10, long j11, long j12) {
        th.c(this.f17533c, this.f17192a, j, j10, (int) j11, (int) j12);
    }

    public void a(ContentRecord contentRecord) {
        this.f17192a = contentRecord;
    }

    @Override // com.huawei.openalliance.ad.ppskit.nx, com.huawei.openalliance.ad.ppskit.ny
    public void a(InterstitialVideoView interstitialVideoView) {
        this.f17532b = interstitialVideoView;
    }

    public void a(String str) {
        ContentRecord contentRecord = this.f17192a;
        if (contentRecord == null) {
            return;
        }
        contentRecord.c(str);
    }

    public void b() {
        th.d(this.f17533c, this.f17192a);
    }

    public void b(long j, long j10, long j11, long j12) {
        th.b(this.f17533c, this.f17192a, j, j10, (int) j11, (int) j12);
    }

    public void c() {
        th.g(this.f17533c, this.f17192a);
    }
}
