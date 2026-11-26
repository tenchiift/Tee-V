package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.db.bean.AdSampleRecord;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public interface jr {
    long a(Class<? extends AdSampleRecord> cls, AdSampleRecord adSampleRecord);

    List<AdSampleRecord> a(String str);

    void a(Class<? extends AdSampleRecord> cls, long j);

    void a(Class<? extends AdSampleRecord> cls, List<AdSampleRecord> list);

    AdSampleRecord g_();
}
