package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.db.bean.EventMonitorRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.EventRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ThirdPartyEventRecord;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public interface kb {
    long a(Class<? extends EventRecord> cls, EventRecord eventRecord);

    EventMonitorRecord a(String str);

    Map<String, EventRecord> a(Class<? extends EventRecord> cls, int i10);

    void a(long j, int i10);

    void a(long j, List<String> list);

    void a(EventMonitorRecord eventMonitorRecord, int i10);

    void a(ThirdPartyEventRecord thirdPartyEventRecord);

    void a(Class<? extends EventRecord> cls, String str, String str2, long j, List<String> list);

    void a(Class<? extends EventRecord> cls, List<String> list);

    void a(String str, long j);

    void a(String str, String str2);

    List<ThirdPartyEventRecord> b(long j, int i10);

    void b(long j, List<String> list);

    void c(List<String> list);
}
