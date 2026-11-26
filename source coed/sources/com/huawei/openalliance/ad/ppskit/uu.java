package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Monitor;
import com.huawei.openalliance.ad.ppskit.beans.server.ThirdReportRsp;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.EncryptionField;
import com.huawei.openalliance.ad.ppskit.db.bean.ThirdPartyEventRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.unity3d.services.UnityAdsConstants;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Executor;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
public class uu {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18839a = "ThirdMonitorReporter";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Executor f18840b = new ThreadPoolExecutor(0, 1, 60, TimeUnit.SECONDS, new LinkedBlockingQueue(), new xw("ThirdMonitor-Event"));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f18841c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private kb f18842d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private tp f18843e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private kg f18844f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private wz f18845g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private List<a> f18846h;

    public interface a {
        String a(String str);
    }

    public uu(Context context, wz wzVar) {
        this.f18841c = context.getApplicationContext();
        this.f18842d = com.huawei.openalliance.ad.ppskit.handlers.r.a(context);
        this.f18843e = tp.a(context);
        this.f18844f = com.huawei.openalliance.ad.ppskit.handlers.z.a(context);
        this.f18845g = wzVar;
    }

    public static List<Monitor> a(String str, ContentRecord contentRecord, Context context) {
        EncryptionField<List<Monitor>> encryptionFieldG;
        List<Monitor> listA;
        if (contentRecord == null || (encryptionFieldG = contentRecord.G()) == null || (listA = encryptionFieldG.a(context)) == null || listA.size() <= 0) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        for (Monitor monitor : listA) {
            if (str.equals(monitor.a())) {
                arrayList.add(monitor);
            }
        }
        return arrayList;
    }

    private static void a(Context context, String str, String str2, String str3, long j, ContentRecord contentRecord, ThirdReportRsp thirdReportRsp) {
        String str4;
        if (contentRecord == null) {
            return;
        }
        ao aoVar = new ao(context);
        StringBuilder sb2 = new StringBuilder();
        if (thirdReportRsp != null) {
            sb2.append("httpCode:");
            sb2.append(thirdReportRsp.a());
            if (!TextUtils.isEmpty(thirdReportRsp.errorReason)) {
                sb2.append(", errorReason:");
                str4 = thirdReportRsp.errorReason;
            }
            aoVar.a(str, str2, sb2.toString(), str3, j, contentRecord);
        }
        str4 = "httpCode:-1";
        sb2.append(str4);
        aoVar.a(str, str2, sb2.toString(), str3, j, contentRecord);
    }

    private static void a(Context context, String str, String str2, String str3, ContentRecord contentRecord, long j) {
        if (contentRecord == null) {
            return;
        }
        ao aoVar = new ao(context);
        aoVar.b(contentRecord.aj());
        aoVar.a(str, str2, str3, j, contentRecord);
    }

    private void a(Runnable runnable) {
        f18840b.execute(new com.huawei.openalliance.ad.ppskit.utils.dj(runnable));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(List<Monitor> list, String str, ContentRecord contentRecord) {
        if (list == null || list.isEmpty()) {
            lw.c(f18839a, "fail to report to thirdParty event, thirdParty  is empty");
            return;
        }
        byte[] bArrC = com.huawei.openalliance.ad.ppskit.utils.cw.c(this.f18841c);
        for (Monitor monitor : list) {
            List<String> listB = monitor.b();
            if (listB == null || listB.isEmpty()) {
                lw.c(f18839a, "thirdParty monitor urls is empty ");
            } else {
                int iC = monitor.c();
                for (String str2 : listB) {
                    if (!de.a(str2)) {
                        lw.b(f18839a, "report third party event，excute origin url, eventType:%s, originUrl:%s", str, com.huawei.openalliance.ad.ppskit.utils.dp.a(str2));
                        String strC = c(str2);
                        tp.a aVarA = this.f18843e.a(contentRecord.ac(), strC, contentRecord.aR());
                        if (aVarA != null) {
                            String strA = aVarA.a();
                            if (TextUtils.isEmpty(strA)) {
                                lw.c(f18839a, "url is empty when format third party url ");
                            } else {
                                lw.b(f18839a, "report third party event, eventType:%s, url:%s", str, com.huawei.openalliance.ad.ppskit.utils.dp.a(strA));
                                long jD = com.huawei.openalliance.ad.ppskit.utils.ay.d();
                                ThirdReportRsp thirdReportRspA = this.f18844f.a(contentRecord.ac(), strA);
                                long jD2 = com.huawei.openalliance.ad.ppskit.utils.ay.d() - jD;
                                if (a(thirdReportRspA)) {
                                    if (lw.a()) {
                                        lw.a(f18839a, "reportThird success");
                                    }
                                    a(this.f18841c, str, strA, aVarA.b(), contentRecord, jD2);
                                } else if (iC == 1) {
                                    if (lw.a()) {
                                        lw.a(f18839a, "reportThird failed, add event");
                                    }
                                    ThirdPartyEventRecord thirdPartyEventRecord = new ThirdPartyEventRecord(this.f18845g.a(), strC, aVarA.b());
                                    thirdPartyEventRecord.f(contentRecord.ac());
                                    thirdPartyEventRecord.e(contentRecord.h());
                                    thirdPartyEventRecord.d(contentRecord.g());
                                    thirdPartyEventRecord.a(contentRecord.a());
                                    thirdPartyEventRecord.b(contentRecord.aq());
                                    thirdPartyEventRecord.a(bArrC);
                                    thirdPartyEventRecord.g(str);
                                    thirdPartyEventRecord.b(System.currentTimeMillis());
                                    thirdPartyEventRecord.d(contentRecord.aR());
                                    this.f18842d.a(thirdPartyEventRecord);
                                    a(this.f18841c, str, strA, aVarA.b(), jD2, contentRecord, thirdReportRspA);
                                }
                            }
                        }
                    }
                    str = str;
                }
            }
        }
    }

    private static boolean a(ThirdReportRsp thirdReportRsp) {
        return thirdReportRsp != null && thirdReportRsp.responseCode == 0;
    }

    private static List<String> b(List<ThirdPartyEventRecord> list) {
        ArrayList arrayList = new ArrayList();
        Iterator<ThirdPartyEventRecord> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().a());
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(String str) {
        String str2;
        List<ThirdPartyEventRecord> listB = this.f18842d.b(UnityAdsConstants.Timeout.INIT_TIMEOUT_MS, 30);
        lw.b(f18839a, "uploadThirdPartyCacheEvents size: " + listB.size());
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listB)) {
            return;
        }
        this.f18842d.a(com.huawei.openalliance.ad.ppskit.utils.ay.d(), b(listB));
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        byte[] bArrC = com.huawei.openalliance.ad.ppskit.utils.cw.c(this.f18841c);
        Iterator<ThirdPartyEventRecord> it = listB.iterator();
        while (it.hasNext()) {
            ThirdPartyEventRecord next = it.next();
            EncryptionField<String> encryptionFieldB = next.b();
            if (encryptionFieldB == null) {
                str2 = "urlField is empty";
            } else {
                tp.a aVarA = this.f18843e.a(str, encryptionFieldB.a(bArrC), next.f(), next.m());
                if (aVarA == null) {
                    str2 = "monitorUrl is empty";
                } else {
                    String strA = aVarA.a();
                    if (TextUtils.isEmpty(strA)) {
                        lw.c(f18839a, "formatThirdPartyUrl is empty when format third party cache url ");
                        arrayList.add(next.a());
                    } else {
                        ContentRecord contentRecord = new ContentRecord();
                        contentRecord.a(next.d());
                        contentRecord.d(next.g());
                        contentRecord.e(next.h());
                        contentRecord.q(next.l());
                        contentRecord.g(next.m());
                        long jD = com.huawei.openalliance.ad.ppskit.utils.ay.d();
                        ThirdReportRsp thirdReportRspA = this.f18844f.a(str, strA);
                        long jD2 = com.huawei.openalliance.ad.ppskit.utils.ay.d() - jD;
                        if (a(thirdReportRspA)) {
                            arrayList.add(next.a());
                            a(this.f18841c, next.k(), strA, aVarA.b(), contentRecord, jD2);
                        } else {
                            arrayList2.add(next.a());
                            this.f18842d.a(next.a(), aVarA.b());
                            a(this.f18841c, next.k(), strA, aVarA.b(), jD2, contentRecord, thirdReportRspA);
                        }
                        it = it;
                    }
                }
            }
            lw.b(f18839a, str2);
            arrayList.add(next.a());
        }
        this.f18842d.b(com.huawei.openalliance.ad.ppskit.utils.ay.d(), arrayList2);
        this.f18842d.c(arrayList);
    }

    private String c(String str) {
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(this.f18846h) && !TextUtils.isEmpty(str)) {
            for (a aVar : this.f18846h) {
                if (aVar != null) {
                    str = aVar.a(str);
                }
            }
        }
        return str;
    }

    public void a(final String str) {
        a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.uu.2
            @Override // java.lang.Runnable
            public void run() {
                uu.this.b(str);
            }
        });
    }

    public void a(final String str, final ContentRecord contentRecord) {
        final List<Monitor> listA = a(str, contentRecord, this.f18841c);
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listA)) {
            return;
        }
        if (lw.a()) {
            lw.a(f18839a, "reportThirdMonitor, eventType: %s, monitors: %s", str, com.huawei.openalliance.ad.ppskit.utils.dp.a(bq.b(listA)));
        }
        com.huawei.openalliance.ad.ppskit.utils.r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.uu.1
            @Override // java.lang.Runnable
            public void run() {
                uu.this.a((List<Monitor>) listA, str, contentRecord);
            }
        });
    }

    public void a(List<a> list) {
        this.f18846h = new ArrayList(list);
    }
}
