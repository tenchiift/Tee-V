package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.db.bean.EventMonitorRecord;

/* JADX INFO: loaded from: classes3.dex */
public class nt {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final int f17163a = 100;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final byte[] f17164b = new byte[0];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static nt f17165c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f17166d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.handlers.r f17167e;

    public nt(Context context) {
        this.f17167e = com.huawei.openalliance.ad.ppskit.handlers.r.a(context);
    }

    public static nt a(Context context, String str) {
        return b(context, str);
    }

    private static nt b(Context context, String str) {
        nt ntVar;
        synchronized (f17164b) {
            try {
                if (f17165c == null) {
                    f17165c = new nt(context);
                }
                f17165c.f17166d = com.huawei.openalliance.ad.ppskit.handlers.af.a(context).I(str) * 100;
                ntVar = f17165c;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return ntVar;
    }

    public synchronized boolean a(int i10, String str) {
        try {
            boolean z10 = false;
            if (!TextUtils.isEmpty(str) && this.f17166d > 0) {
                EventMonitorRecord eventMonitorRecordA = this.f17167e.a(str);
                if (eventMonitorRecordA == null) {
                    EventMonitorRecord eventMonitorRecord = new EventMonitorRecord();
                    eventMonitorRecord.a(System.currentTimeMillis());
                    eventMonitorRecord.a(i10);
                    eventMonitorRecord.b(str);
                    this.f17167e.a(eventMonitorRecord, this.f17166d);
                } else {
                    this.f17167e.a(eventMonitorRecordA.d(), System.currentTimeMillis());
                    z10 = true;
                }
                return z10;
            }
            return false;
        } catch (Throwable th2) {
            throw th2;
        }
    }
}
