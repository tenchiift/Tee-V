package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.metadata.SpareCheckResult;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public interface vj {
    SpareCheckResult a(ContentRecord contentRecord);

    ContentRecord a(long j, int i10, int i11);

    ContentRecord a(ContentRecord contentRecord, int i10, long j, byte[] bArr, int i11);

    ContentRecord a(String str, ContentRecord contentRecord, int i10, long j);

    void a();

    void a(long j);

    void a(long j, int i10);

    void a(ContentRecord contentRecord, String str);

    void a(String str);

    void a(List<String> list);

    void a(boolean z10);

    void b();

    void b(List<String> list);
}
