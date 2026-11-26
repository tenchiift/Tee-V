package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.client.ApiStatisticsReq;
import com.huawei.openalliance.ad.ppskit.beans.metadata.DelayInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;

/* JADX INFO: loaded from: classes3.dex */
public interface ay {
    void a(int i10, long j, long j10);

    void a(int i10, String str, ContentRecord contentRecord, boolean z10, String str2);

    void a(long j, int i10, String str, int i11, String str2, int i12);

    void a(long j, long j10, int i10);

    void a(ContentRecord contentRecord);

    void a(ContentRecord contentRecord, int i10);

    void a(ContentRecord contentRecord, int i10, int i11, String str, boolean z10);

    void a(ContentRecord contentRecord, long j, int i10);

    void a(ContentRecord contentRecord, long j, long j10, int i10);

    void a(ContentRecord contentRecord, String str);

    void a(Integer num);

    void a(String str);

    void a(String str, int i10);

    void a(String str, int i10, boolean z10, ContentRecord contentRecord);

    void a(String str, long j);

    void a(String str, long j, int i10, ContentRecord contentRecord);

    void a(String str, ax axVar, int i10, boolean z10, String str2, String str3);

    void a(String str, ContentRecord contentRecord);

    void a(String str, ContentRecord contentRecord, int i10);

    void a(String str, ContentRecord contentRecord, int i10, boolean z10);

    void a(String str, ContentRecord contentRecord, long j, long j10);

    void a(String str, ContentRecord contentRecord, String str2);

    void a(String str, ContentRecord contentRecord, String str2, ax axVar);

    void a(String str, ContentRecord contentRecord, boolean z10);

    void a(String str, Integer num, String str2, ContentRecord contentRecord, boolean z10);

    void a(String str, String str2);

    void a(String str, String str2, int i10);

    void a(String str, String str2, int i10, int i11, ContentRecord contentRecord);

    void a(String str, String str2, int i10, int i11, String str3);

    void a(String str, String str2, int i10, String str3, int i11, boolean z10, boolean z11);

    void a(String str, String str2, int i10, String str3, String str4, String str5, boolean z10);

    void a(String str, String str2, long j, String str3, String str4, int i10);

    void a(String str, String str2, ApiStatisticsReq apiStatisticsReq);

    void a(String str, String str2, LocalChannelInfo localChannelInfo);

    void a(String str, String str2, ContentRecord contentRecord, String str3, int i10, String str4, String str5, String str6);

    void a(String str, String str2, ContentRecord contentRecord, String str3, String str4, String str5);

    void a(String str, String str2, String str3);

    void a(String str, String str2, String str3, long j, ContentRecord contentRecord);

    void a(String str, String str2, String str3, long j, ContentRecord contentRecord, String str4);

    void a(String str, String str2, String str3, ContentRecord contentRecord);

    void a(String str, String str2, String str3, String str4, long j, ContentRecord contentRecord);

    void a(String str, String str2, String str3, String str4, DelayInfo delayInfo, int i10, int i11);

    void a(Throwable th2);

    void a(boolean z10, String str);

    void b(ContentRecord contentRecord);

    void b(ContentRecord contentRecord, String str);

    void b(String str);

    void b(String str, int i10);

    void b(String str, ContentRecord contentRecord);

    void b(String str, ContentRecord contentRecord, String str2);

    void c(ContentRecord contentRecord);

    void c(String str, ContentRecord contentRecord);

    void c(String str, ContentRecord contentRecord, String str2);

    void d(ContentRecord contentRecord);

    void d(String str, ContentRecord contentRecord, String str2);

    void e(ContentRecord contentRecord);

    void e(String str, ContentRecord contentRecord, String str2);
}
