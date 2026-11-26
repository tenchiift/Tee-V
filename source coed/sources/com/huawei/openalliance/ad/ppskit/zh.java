package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;
import com.huawei.openalliance.ad.ppskit.views.RewardVideoView;

/* JADX INFO: loaded from: classes3.dex */
public class zh {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final qe f20300a = new ps();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f20301b = "RewardOmProxy";

    public static void a() {
        f20300a.a(ra.CLICK);
    }

    public static void a(PPSRewardView pPSRewardView, AdContentData adContentData, Context context) {
        if (adContentData == null || adContentData.ah() == null) {
            lw.c(f20301b, "there is no reward ad or om is null");
            return;
        }
        lw.b(f20301b, "init om");
        qe qeVar = f20300a;
        qeVar.a(context, adContentData, pPSRewardView, true);
        qeVar.b();
        a(pPSRewardView.getRewardVideoView());
    }

    private static void a(RewardVideoView rewardVideoView) {
        if (rewardVideoView != null) {
            rewardVideoView.a(f20300a);
        }
    }

    public static void b() {
        f20300a.g();
    }

    public static void c() {
        f20300a.a();
    }

    public static void d() {
        f20300a.l();
    }
}
