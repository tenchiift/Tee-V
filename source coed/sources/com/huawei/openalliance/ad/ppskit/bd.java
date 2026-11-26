package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.client.ConfirmResultReq;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;

/* JADX INFO: loaded from: classes3.dex */
public interface bd {
    void a(int i10, int i11, ContentRecord contentRecord);

    void a(ContentRecord contentRecord);

    void a(ContentRecord contentRecord, String str);

    void a(ContentRecord contentRecord, boolean z10);

    void a(ha.z zVar);

    void a(String str);

    void a(String str, ContentRecord contentRecord);

    void a(String str, ContentRecord contentRecord, int i10);

    void a(String str, ContentRecord contentRecord, String str2);

    void a(String str, String str2, ConfirmResultReq confirmResultReq, vn vnVar);

    void a(String str, String str2, ContentRecord contentRecord);

    void a(String str, String str2, String str3, String str4, String str5);

    void b(ContentRecord contentRecord);

    void b(ContentRecord contentRecord, String str);

    void b(String str, ContentRecord contentRecord, int i10);

    void b(String str, ContentRecord contentRecord, String str2);

    void c(ContentRecord contentRecord);

    void c(ContentRecord contentRecord, String str);

    void c(String str, ContentRecord contentRecord, int i10);

    void c(String str, ContentRecord contentRecord, String str2);

    void d(ContentRecord contentRecord);
}
