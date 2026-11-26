package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.db.bean.AppDownloadRecord;
import com.huawei.openalliance.ad.ppskit.jt;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class f extends d implements jt {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15922c = "AppDownloadRecordDao";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static f f15923d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final byte[] f15924e = new byte[0];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final byte[] f15925f = new byte[0];

    public f(Context context) {
        super(context);
    }

    public static f a(Context context) {
        f fVar;
        synchronized (f15924e) {
            try {
                if (f15923d == null) {
                    f15923d = new f(context);
                }
                fVar = f15923d;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return fVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jt
    public AppDownloadRecord a(String str) {
        if (TextUtils.isEmpty(str)) {
            lw.b(f15922c, "fail to query downloadRecord, packageName is null");
            return null;
        }
        List listA = a(AppDownloadRecord.class, null, ah.APP_DWONLOAD_RECORD_BY_PACKAGE_NAME_WHERE, new String[]{str}, null, null);
        if (listA.isEmpty()) {
            return null;
        }
        return (AppDownloadRecord) listA.get(0);
    }

    @Override // com.huawei.openalliance.ad.ppskit.jt
    public void a(AppDownloadRecord appDownloadRecord) {
        if (appDownloadRecord == null) {
            lw.b(f15922c, "fail to insert or update downloadRecord, downloadRecord is null");
            return;
        }
        synchronized (f15925f) {
            try {
                String strA = appDownloadRecord.a();
                if (a(strA) != null) {
                    lw.b(f15922c, "update download record");
                    a(AppDownloadRecord.class, appDownloadRecord.a(this.f15957b), ah.APP_DWONLOAD_RECORD_BY_PACKAGE_NAME_WHERE, new String[]{strA});
                } else {
                    lw.b(f15922c, "insert download record");
                    a(AppDownloadRecord.class, appDownloadRecord.a(this.f15957b));
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jt
    public void c(String str) {
        if (TextUtils.isEmpty(str)) {
            lw.b(f15922c, "fail to delete downloadRecord, packageName is null");
        } else {
            a(AppDownloadRecord.class, ah.APP_DWONLOAD_RECORD_BY_PACKAGE_NAME_WHERE, new String[]{str});
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jt
    public void d() {
        a(AppDownloadRecord.class, ah.APP_DWONLOAD_RECORD_BY_DELETED_ATTR, new String[]{String.valueOf(1)});
    }
}
