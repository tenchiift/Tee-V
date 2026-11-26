package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.inner.HttpConnection;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdTimeStatistics;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentResource;
import com.huawei.openalliance.ad.ppskit.net.http.Response;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public interface bc {
    void a(ContentRecord contentRecord, String str);

    void a(ja jaVar, String str, long j);

    void a(SourceParam sourceParam, String str, long j, long j10, int i10, String str2);

    void a(String str, int i10, String str2, Long l10, Long l11, long j, ContentRecord contentRecord, String str3, HttpConnection httpConnection);

    void a(String str, int i10, String str2, String str3, int i11, String str4, int i12, ContentRecord contentRecord);

    void a(String str, Long l10, Long l11, long j, ContentRecord contentRecord, String str2);

    void a(String str, Long l10, Long l11, Long l12, Long l13, boolean z10, ContentRecord contentRecord, String str2, long j, HttpConnection httpConnection);

    void a(String str, Long l10, Long l11, boolean z10, ContentRecord contentRecord, String str2, HttpConnection httpConnection);

    void a(String str, String str2, int i10, int i11);

    void a(String str, String str2, int i10, int i11, long j, boolean z10, Response response, String str3, boolean z11);

    void a(String str, String str2, int i10, int i11, Integer num, boolean z10, AdTimeStatistics adTimeStatistics);

    void a(String str, String str2, int i10, int i11, String str3, int i12, long j, boolean z10, Response response);

    void a(String str, String str2, int i10, long j, AdSlotParam adSlotParam, Response response, String str3, boolean z10);

    void a(String str, String str2, ContentRecord contentRecord, long j);

    void a(String str, String str2, List<String> list, int i10, Response response);

    void a(List<ContentResource> list);
}
