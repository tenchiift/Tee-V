package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.inter.data.VideoInfo;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.views.VideoView;

/* JADX INFO: loaded from: classes3.dex */
public class lp implements lq {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f16733i = "LinkedAlertAndPlayStrategy";
    private int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private int f16734k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private int f16735l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private boolean f16736m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private VideoView f16737n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private VideoInfo f16738o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private lm f16739p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private int f16740q = 0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private Context f16741r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private String f16742s;

    public lp(Context context, VideoView videoView, VideoInfo videoInfo, lm lmVar) {
        this.f16741r = context;
        this.f16737n = videoView;
        this.f16738o = videoInfo;
        this.f16735l = videoInfo.getAutoPlayNetwork();
        this.j = this.f16738o.getDownloadNetwork();
        this.f16734k = this.f16738o.getVideoPlayMode();
        this.f16736m = this.f16738o.e();
        this.f16739p = lmVar;
        this.f16742s = lmVar.S();
        lw.a(f16733i, "isDirectReturn %s", Boolean.valueOf(this.f16736m));
    }

    private int a(boolean z10) {
        lw.a(f16733i, "switchData, notShowDataUsageAlert is %s", Boolean.valueOf(z10));
        if (!z10 || this.f16735l == 1) {
            return this.f16740q + 100;
        }
        if (!TextUtils.isEmpty(this.f16742s) && !de.i(this.f16742s)) {
            return this.f16740q + 100;
        }
        if (this.f16740q == 0) {
            this.f16740q = 1;
        }
        return this.f16740q + 200;
    }

    private int c() {
        lw.a(f16733i, "switchWifi, mManualOrAuto is %s", Integer.valueOf(this.f16740q));
        if (this.f16740q == 0) {
            this.f16740q = 2;
        }
        return this.f16740q + 100;
    }

    @Override // com.huawei.openalliance.ad.ppskit.lq
    public int a() {
        lw.a(f16733i, "switchToNoNetwork");
        if (this.f16737n == null) {
            return -1;
        }
        if (TextUtils.isEmpty(this.f16742s) || de.i(this.f16742s)) {
            return 1;
        }
        return this.f16740q == 0 ? 102 : 0;
    }

    @Override // com.huawei.openalliance.ad.ppskit.lq
    public int a(int i10, boolean z10) {
        this.f16740q = i10;
        lw.a(f16733i, "startPlayVideo， mManualOrAuto %s", Integer.valueOf(i10));
        if (!TextUtils.isEmpty(this.f16742s) && !de.i(this.f16742s)) {
            return i10 + 100;
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.cf.e(this.f16741r)) {
            return 1;
        }
        if (com.huawei.openalliance.ad.ppskit.utils.cf.c(this.f16741r) || this.f16735l == 1) {
            return i10 + 100;
        }
        return !z10 ? i10 + 100 : this.f16740q + 200;
    }

    @Override // com.huawei.openalliance.ad.ppskit.lq
    public int a(boolean z10, boolean z11) {
        lw.a(f16733i, "switchToNetworkConnected, wifi is " + z10 + ", notShowDataUsageAlert is " + z11);
        if (this.f16737n == null) {
            return -1;
        }
        return z10 ? c() : a(z11);
    }

    @Override // com.huawei.openalliance.ad.ppskit.lq
    public void b() {
        this.f16740q = 0;
    }
}
