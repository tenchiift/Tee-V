package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.EventRecord;

/* JADX INFO: loaded from: classes3.dex */
public interface uq {
    void a(EventRecord eventRecord, ContentRecord contentRecord);

    void a(String str, EventRecord eventRecord, ContentRecord contentRecord);

    void a(String str, EventRecord eventRecord, boolean z10, ContentRecord contentRecord);

    void a(String str, boolean z10);

    void b(String str, EventRecord eventRecord, ContentRecord contentRecord);

    void b(String str, EventRecord eventRecord, boolean z10, ContentRecord contentRecord);

    void c(String str, EventRecord eventRecord, boolean z10, ContentRecord contentRecord);
}
