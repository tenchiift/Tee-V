package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.metadata.SpareCheckResult;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public interface vd {
    SpareCheckResult a(ContentRecord contentRecord);

    ContentRecord a(ContentRecord contentRecord, int i10, long j);

    ContentRecord a(ContentRecord contentRecord, int i10, long j, byte[] bArr, int i11);

    ContentRecord a(String str, int i10, String str2, long j);

    void a();

    void a(int i10);

    void a(long j);

    void a(long j, int i10);

    void a(ContentRecord contentRecord, long j, byte[] bArr, int i10);

    void a(String str, long j);

    void a(String str, String str2);

    void a(List<String> list);

    void a(List<ContentRecord> list, String str, long j);

    void a(List<ContentRecord> list, List<String> list2);

    void a(boolean z10);

    void b();

    void b(long j);

    void b(ContentRecord contentRecord);

    boolean b(String str, String str2, String str3);

    void c(long j);
}
