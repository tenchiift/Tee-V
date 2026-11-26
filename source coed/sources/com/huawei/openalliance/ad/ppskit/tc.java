package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdSlot30;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ApkInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.App;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Device;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Location;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentReq;
import com.huawei.openalliance.ad.ppskit.constant.bj;
import com.huawei.openalliance.ad.ppskit.db.bean.AdSampleRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.handlers.c;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dm;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class tc implements vb {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17763a = "BfeProcessor";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ContentRecord f17764b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private jr f17765c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private jw f17766d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Context f17767e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private jv f17768f;

    public tc(Context context) {
        Context applicationContext = context.getApplicationContext();
        this.f17767e = applicationContext;
        this.f17765c = c.a(applicationContext);
        this.f17766d = ConfigSpHandler.a(this.f17767e);
        this.f17768f = com.huawei.openalliance.ad.ppskit.handlers.l.a(this.f17767e);
    }

    public tc(Context context, ContentRecord contentRecord) {
        this(context);
        this.f17764b = contentRecord;
    }

    private AdSampleRecord a(ContentRecord contentRecord, String str) {
        if (!b(contentRecord, str)) {
            return null;
        }
        AdSampleRecord adSampleRecord = new AdSampleRecord();
        adSampleRecord.a(str);
        adSampleRecord.a(this.f17766d.aL());
        AdSampleRecord.MetaData metaData = new AdSampleRecord.MetaData();
        adSampleRecord.a(metaData);
        if (contentRecord != null) {
            metaData.a(contentRecord.a());
            metaData.a(contentRecord.ak());
            metaData.j(contentRecord.f());
            metaData.c(contentRecord.ac());
            metaData.b(contentRecord.h());
            metaData.b(contentRecord.z());
            MetaData metaDataD = contentRecord.d();
            if (metaDataD != null) {
                metaData.d(metaDataD.c());
                metaData.e(metaDataD.d());
                VideoInfo videoInfoB = metaDataD.b();
                long jC = videoInfoB != null ? videoInfoB.c() : 0L;
                if (jC <= 0) {
                    jC = metaDataD.w();
                }
                metaData.a(Long.valueOf(jC));
                ApkInfo apkInfoP = metaDataD.p();
                if (apkInfoP != null) {
                    metaData.m(apkInfoP.a());
                }
            }
        }
        lw.a(f17763a, "create sample, type is : %s", str);
        return adSampleRecord;
    }

    public static vb a(Context context, ContentRecord contentRecord) {
        return new tc(context, contentRecord);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(Location location, String str) {
        AdSampleRecord adSampleRecordC;
        if (location == null || !location.h()) {
            return;
        }
        try {
            String strA = com.huawei.openalliance.ad.ppskit.utils.aq.a(this.f17767e, str, location);
            if (TextUtils.isEmpty(strA) || (adSampleRecordC = c(bj.aj)) == null) {
                return;
            }
            adSampleRecordC.a().l(strA);
            b(adSampleRecordC);
        } catch (Throwable th2) {
            lw.c(f17763a, "set encryptL ex:%s", th2.getClass().getSimpleName());
        }
    }

    private void a(final AdSampleRecord adSampleRecord) {
        if (adSampleRecord == null) {
            lw.a(f17763a, "sample record is empty");
        } else {
            com.huawei.openalliance.ad.ppskit.utils.r.o(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tc.1
                @Override // java.lang.Runnable
                public void run() {
                    tc.this.b(adSampleRecord);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, Location location, AdContentReq adContentReq) {
        AdSlot30 adSlot30;
        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17767e);
        long jBT = klVarA.bT(str);
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - jBT < 86400000) {
            lw.a(f17763a, "cache ad req - still in interval");
            return;
        }
        klVarA.l(str, jCurrentTimeMillis);
        AdSampleRecord adSampleRecordC = c(bj.f14408b);
        if (adSampleRecordC == null) {
            return;
        }
        AdSampleRecord.MetaData metaDataA = adSampleRecordC.a();
        metaDataA.a(adContentReq.s());
        metaDataA.c(str);
        Integer numU = adContentReq.u();
        if (numU != null) {
            metaDataA.h(numU);
        }
        metaDataA.f(Integer.valueOf(adContentReq.d()));
        Device deviceI = adContentReq.i();
        if (deviceI != null) {
            metaDataA.i(deviceI.y());
            metaDataA.h(String.valueOf(com.huawei.openalliance.ad.ppskit.utils.aw.a(deviceI)));
            Integer numF = de.f(deviceI.r());
            if (numF != null) {
                metaDataA.g(numF);
            }
            metaDataA.c(deviceI.b());
        }
        List<AdSlot30> listK = adContentReq.k();
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listK) && (adSlot30 = listK.get(0)) != null) {
            metaDataA.a(adSlot30.d());
        }
        if (location != null && location.h()) {
            try {
                metaDataA.g(com.huawei.openalliance.ad.ppskit.utils.k.a(com.huawei.openalliance.ad.ppskit.constant.aw.jj, bq.b(location)));
            } catch (Throwable th2) {
                lw.c(f17763a, "set encryptL ex:%s", th2.getClass().getSimpleName());
            }
        }
        adSampleRecordC.a(metaDataA);
        b(adSampleRecordC);
    }

    private boolean a(AdSampleRecord adSampleRecord, String str) {
        if (adSampleRecord != null) {
            return false;
        }
        lw.d(f17763a, "fail to create %s sample record", str);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(AdSampleRecord adSampleRecord) {
        c();
        this.f17765c.a(AdSampleRecord.class, adSampleRecord);
    }

    private void b(String str) {
        AdSampleRecord adSampleRecordC = c(str);
        if (a(adSampleRecordC, str)) {
            return;
        }
        a(adSampleRecordC);
    }

    private boolean b(ContentRecord contentRecord, String str) {
        if (Build.VERSION.SDK_INT < 23) {
            lw.b(f17763a, "android version is too low");
            return false;
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.ay.b(this.f17767e)) {
            lw.b(f17763a, "fail to create %s sample record, not hms.", str);
            return false;
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.ah.j(this.f17767e)) {
            lw.b(f17763a, "sample record is not from pad or phone");
            return false;
        }
        if (TextUtils.isEmpty(str)) {
            lw.b(f17763a, "sample type is null");
            return false;
        }
        if (bj.f14408b.equalsIgnoreCase(str) || bj.aj.equalsIgnoreCase(str) || contentRecord != null) {
            return true;
        }
        lw.b(f17763a, "content empty");
        return false;
    }

    private AdSampleRecord c(String str) {
        return a(this.f17764b, str);
    }

    private void c() {
        char c10;
        AdSampleRecord adSampleRecordG_;
        long jA = this.f17768f.a();
        long jC = dm.c();
        long j = 86400000;
        if (jC - jA < 86400000) {
            return;
        }
        lw.a(f17763a, "deleteExpireSample");
        this.f17765c.a(AdSampleRecord.class, jC - this.f17766d.aK());
        this.f17768f.a(jC);
        try {
            Context contextF = com.huawei.openalliance.ad.ppskit.utils.ah.f(this.f17767e);
            long jG = dh.g(contextF, ii.f16136c);
            long jAQ = this.f17766d.aQ();
            c10 = 0;
            try {
                lw.a(f17763a, "deleteOverLimit limitDbSize:%s", Long.valueOf(jAQ));
                int i10 = 7;
                while (jG > jAQ) {
                    int i11 = i10 - 1;
                    if (i10 > 0 && (adSampleRecordG_ = this.f17765c.g_()) != null && adSampleRecordG_.b() <= jC) {
                        long j10 = j;
                        long jB = dm.b(adSampleRecordG_.b()) + j10;
                        lw.a(f17763a, "deleteOverLimit expireTime:%s", Long.valueOf(jB));
                        this.f17765c.a(AdSampleRecord.class, jB);
                        i10 = i11;
                        jG = dh.g(contextF, ii.f16136c);
                        j = j10;
                    }
                    return;
                }
            } catch (Throwable th2) {
                th = th2;
                Object[] objArr = new Object[1];
                objArr[c10] = th.getClass().getSimpleName();
                lw.b(f17763a, "deleteOverLimit err: %s", objArr);
            }
        } catch (Throwable th3) {
            th = th3;
            c10 = 0;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vb
    public void a() {
        b("install");
    }

    @Override // com.huawei.openalliance.ad.ppskit.vb
    public void a(int i10, int i11, int i12, String str, Integer num) {
        AdSampleRecord adSampleRecordC = c("click");
        if (a(adSampleRecordC, "click")) {
            return;
        }
        adSampleRecordC.a().a(Integer.valueOf(i10));
        adSampleRecordC.a().b(Integer.valueOf(i11));
        adSampleRecordC.a().c(Integer.valueOf(i12));
        adSampleRecordC.a().f(str);
        a(adSampleRecordC);
    }

    @Override // com.huawei.openalliance.ad.ppskit.vb
    public void a(int i10, int i11, List<String> list) {
        ArrayList arrayList;
        AdSampleRecord adSampleRecordC = c(bj.f14415i);
        if (a(adSampleRecordC, bj.f14415i)) {
            return;
        }
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            arrayList = null;
        } else {
            arrayList = new ArrayList();
            Iterator<String> it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(de.d(it.next()));
            }
        }
        adSampleRecordC.a().a(arrayList);
        a(adSampleRecordC);
    }

    public void a(final AdContentReq adContentReq) {
        if (this.f17767e == null || adContentReq == null) {
            lw.b(f17763a, "param error or not hms");
        } else {
            com.huawei.openalliance.ad.ppskit.utils.r.o(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tc.2
                @Override // java.lang.Runnable
                public void run() {
                    App appH = adContentReq.h();
                    String strC = appH != null ? appH.c() : "";
                    if (TextUtils.isEmpty(strC)) {
                        return;
                    }
                    Location locationY = adContentReq.y();
                    tc.this.a(strC, locationY, adContentReq);
                    tc.this.a(locationY, strC);
                }
            });
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vb
    public void a(Long l10, Integer num, Integer num2) {
        AdSampleRecord adSampleRecordC = c("imp");
        if (a(adSampleRecordC, "imp")) {
            return;
        }
        adSampleRecordC.a().d(l10);
        adSampleRecordC.a().i(num);
        adSampleRecordC.a().k(String.valueOf(num2));
        a(adSampleRecordC);
    }

    @Override // com.huawei.openalliance.ad.ppskit.vb
    public void a(String str) {
        b(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.vb
    public void a(String str, long j, long j10, int i10, int i11) {
        AdSampleRecord adSampleRecordC = c(str);
        if (a(adSampleRecordC, str)) {
            return;
        }
        adSampleRecordC.a().b(Long.valueOf(j));
        adSampleRecordC.a().c(Long.valueOf(j10));
        adSampleRecordC.a().d(Integer.valueOf(i10));
        adSampleRecordC.a().e(Integer.valueOf(i11));
        a(adSampleRecordC);
    }

    @Override // com.huawei.openalliance.ad.ppskit.vb
    public void b() {
        b("appOpen");
    }
}
