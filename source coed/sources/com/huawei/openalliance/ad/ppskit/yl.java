package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.c;

/* JADX INFO: loaded from: classes3.dex */
public interface yl extends nz {
    void a();

    void a(long j);

    void a(c cVar, ContentRecord contentRecord);

    void a(nh nhVar);

    void a(ni niVar);

    void a(nk nkVar);

    void a(nl nlVar);

    void a(nn nnVar);

    void a(String str);

    void a(boolean z10, boolean z11);

    void b();

    void b(nh nhVar);

    void b(ni niVar);

    void b(nk nkVar);

    void b(nl nlVar);

    void b(nn nnVar);

    boolean c();

    void d();

    void e();

    int getPlayedProgress();

    int getPlayedTime();

    c getRewardAd();
}
