package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.OaidRecord;
import com.huawei.openalliance.ad.ppskit.kh;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.bq;

/* JADX INFO: loaded from: classes3.dex */
public class aa implements kh {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15778a = "OaidRecordSpHandler";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15779b = "HiAd_OaidRecords";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static kh f15780d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final byte[] f15781e = new byte[0];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final SharedPreferences f15782c;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final byte[] f15783f = new byte[0];

    private aa(Context context) {
        this.f15782c = com.huawei.openalliance.ad.ppskit.utils.ah.f(context).getSharedPreferences(f15779b, 0);
    }

    public static kh a(Context context) {
        return b(context);
    }

    private static kh b(Context context) {
        kh khVar;
        synchronized (f15781e) {
            try {
                if (f15780d == null) {
                    f15780d = new aa(context);
                }
                khVar = f15780d;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return khVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kh
    public OaidRecord a(String str) {
        lw.a(f15778a, "getOaidRecord, key:%s", str);
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        synchronized (this.f15783f) {
            try {
                String string = this.f15782c.getString(str, "");
                if (!TextUtils.isEmpty(string)) {
                    return (OaidRecord) bq.b(string, OaidRecord.class, new Class[0]);
                }
                lw.c(f15778a, "oaid record do not exist for: " + str);
                return null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kh
    public void a(String str, OaidRecord oaidRecord) {
        lw.a(f15778a, "saveOaidRecord, key:%s", str);
        if (TextUtils.isEmpty(str) || oaidRecord == null) {
            return;
        }
        String strB = bq.b(oaidRecord);
        if (TextUtils.isEmpty(strB)) {
            lw.c(f15778a, "oaid record is null");
            return;
        }
        synchronized (this.f15783f) {
            SharedPreferences.Editor editorEdit = this.f15782c.edit();
            editorEdit.putString(str, strB);
            editorEdit.commit();
        }
    }
}
