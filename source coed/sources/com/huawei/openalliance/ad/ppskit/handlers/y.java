package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.MgtApkInfo;
import com.huawei.openalliance.ad.ppskit.db.bean.MgtCertRecord;
import com.huawei.openalliance.ad.ppskit.kf;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class y extends d implements kf {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f16038c = "MgtCertRecordDao";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f16039d = 1000;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final byte[] f16040e = new byte[0];

    public y(Context context) {
        super(context);
    }

    public static y a(Context context) {
        return new y(context);
    }

    private void a(MgtCertRecord mgtCertRecord) {
        a(MgtCertRecord.class, mgtCertRecord.a(this.f15957b));
    }

    @Override // com.huawei.openalliance.ad.ppskit.kf
    public boolean a(String str, String str2) {
        if (lw.a()) {
            lw.a(f16038c, "checkIsIn");
        }
        if (TextUtils.isEmpty(str2)) {
            lw.b(f16038c, "checkIsIn, package:%s certs is null", str);
            return false;
        }
        List<MgtCertRecord> listA = a(MgtCertRecord.class, null, ah.MGT_QUERY_BY_CERT_LIST, new String[]{str}, null, null);
        if (br.a(listA)) {
            if (lw.a()) {
                lw.a(f16038c, "packageName: %s not in mgtApks", str);
            }
            return false;
        }
        if (lw.a()) {
            for (MgtCertRecord mgtCertRecord : listA) {
                if (lw.a()) {
                    lw.a(f16038c, "MgtCertRecord item= %s", mgtCertRecord.toString());
                }
            }
        }
        for (MgtCertRecord mgtCertRecord2 : listA) {
            if (mgtCertRecord2.b() != null && (mgtCertRecord2.b().contains(str2.toLowerCase(Locale.getDefault())) || mgtCertRecord2.b().contains(str2.toUpperCase(Locale.getDefault())))) {
                return true;
            }
        }
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kf
    public void c(List<MgtApkInfo> list) {
        lw.b(f16038c, "insertContents");
        if (br.a(list)) {
            lw.b(f16038c, "insertContents, apkInfos is null, delete all");
            a(MgtCertRecord.class, (ah) null, (String[]) null);
            return;
        }
        synchronized (f16040e) {
            try {
                a(MgtCertRecord.class, (ah) null, (String[]) null);
                for (MgtApkInfo mgtApkInfo : list) {
                    if (mgtApkInfo != null && !de.a(mgtApkInfo.a()) && !br.a(mgtApkInfo.b())) {
                        a(new MgtCertRecord(mgtApkInfo.a(), mgtApkInfo.b()));
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kf
    public List<MgtCertRecord> d() {
        return a(MgtCertRecord.class, null, null, null, null, null);
    }
}
