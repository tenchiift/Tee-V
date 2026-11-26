package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.c;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;

/* JADX INFO: loaded from: classes3.dex */
public interface sr extends ny {
    int a(ContentRecord contentRecord, int i10);

    void a();

    void a(int i10, MaterialClickInfo materialClickInfo);

    void a(long j);

    void a(long j, int i10);

    void a(long j, int i10, int i11, int i12);

    void a(long j, int i10, Integer num);

    void a(Context context, long j, long j10);

    void a(c cVar, ContentRecord contentRecord);

    void a(com.huawei.openalliance.ad.ppskit.inter.listeners.g gVar);

    void a(PPSRewardView pPSRewardView);

    void a(String str);

    void a(String str, int i10, MaterialClickInfo materialClickInfo);

    void a(String str, ContentRecord contentRecord, int i10);

    void a(String str, MaterialClickInfo materialClickInfo);

    void a(boolean z10);

    boolean a(ContentRecord contentRecord);

    boolean a(String str, int i10);

    void b();

    void b(long j, int i10);

    void b(String str);

    void b(boolean z10);

    boolean b(ContentRecord contentRecord);

    void c();

    void c(String str);

    void d();
}
