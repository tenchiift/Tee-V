package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.CachedContentTplate;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public interface jx {
    ContentRecord a(String str, int i10, String str2, long j);

    ContentRecord a(String str, String str2);

    ContentRecord a(String str, String str2, int i10);

    ContentRecord a(String str, String str2, int i10, long j, int i11);

    ContentRecord a(String str, String str2, String str3);

    ContentRecord a(String str, String str2, String str3, int i10, long j);

    ContentRecord a(String str, String str2, String str3, String str4);

    ContentRecord a(String str, String str2, String str3, String str4, int i10, long j);

    List<ContentRecord> a(int i10);

    List<ContentRecord> a(long j);

    List<ContentRecord> a(String str);

    List<ContentRecord> a(String str, int i10, int i11, int i12);

    List<ContentRecord> a(String str, int i10, long j);

    List<String> a(String str, int i10, List<String> list);

    List<String> a(String str, int i10, List<String> list, long j);

    void a(int i10, String str);

    void a(ContentRecord contentRecord);

    void a(ContentRecord contentRecord, List<String> list);

    void a(ContentRecord contentRecord, List<String> list, String str);

    void a(String str, String str2, long j);

    void a(String str, String str2, String str3, String str4, String str5);

    void a(List<ContentRecord> list, List<String> list2);

    List<ContentRecord> b(long j);

    List<String> b(String str, int i10, List<String> list);

    List<ContentRecord> b(String str, String str2);

    List<ContentRecord> b(String str, String str2, int i10, long j, int i11);

    void b(ContentRecord contentRecord);

    void b(ContentRecord contentRecord, List<String> list);

    void b(ContentRecord contentRecord, List<String> list, String str);

    void b(String str, String str2, String str3);

    void b(String str, String str2, String str3, String str4);

    List<ContentRecord> c(long j);

    List<Long> c(String str, int i10, List<String> list);

    void c(String str);

    void c(String str, String str2);

    void c(List<ContentRecord> list);

    long d(String str, String str2);

    void d(String str);

    List<CachedContentTplate> e(String str, String str2);
}
