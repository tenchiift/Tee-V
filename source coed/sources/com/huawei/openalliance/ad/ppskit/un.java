package com.huawei.openalliance.ad.ppskit;

import a9.b;
import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdEventResult;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdEventResultV2;
import com.huawei.openalliance.ad.ppskit.beans.server.EventReportRsp;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.EventRecord;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes3.dex */
public abstract class un implements uq {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18061a = "BaseEventReporter";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f18062b = 900000;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f18063c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private kb f18064d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private wz f18065e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private kg f18066f;

    public un(Context context, wz wzVar) {
        this.f18063c = context.getApplicationContext();
        this.f18064d = com.huawei.openalliance.ad.ppskit.handlers.r.a(context);
        this.f18065e = wzVar;
        this.f18066f = com.huawei.openalliance.ad.ppskit.handlers.z.a(context);
    }

    private void a(EventRecord eventRecord, ContentRecord contentRecord, boolean z10) {
        if (eventRecord == null || !f(eventRecord.i())) {
            return;
        }
        new ao(this.f18063c).a(eventRecord.i(), contentRecord, z10);
    }

    private void a(EventRecord eventRecord, boolean z10) {
        if (eventRecord == null || !f(eventRecord.i())) {
            return;
        }
        new ao(this.f18063c).a(eventRecord.G(), eventRecord.i(), eventRecord.l(), eventRecord.V(), eventRecord.k(), eventRecord.U(), z10);
    }

    private void a(Runnable runnable) {
        b().execute(new com.huawei.openalliance.ad.ppskit.utils.dj(runnable));
    }

    private void a(String str, String str2, Collection<EventRecord> collection) {
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(collection)) {
            return;
        }
        for (EventRecord eventRecord : collection) {
            ArrayList arrayList = new ArrayList();
            arrayList.add(eventRecord.h());
            String str3 = str;
            this.f18064d.a(a(), str3, str2 == null ? eventRecord.u() : str2, eventRecord.v() + 1, arrayList);
            a(eventRecord, false);
            str = str3;
        }
    }

    private void a(List<String> list) {
        if (list == null || list.size() <= 0) {
            return;
        }
        this.f18064d.a(a(), list);
    }

    private void a(List<String> list, ArrayList<String> arrayList, List<AdEventResultV2> list2) {
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            return;
        }
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list2)) {
            arrayList.addAll(list);
            return;
        }
        ArrayList arrayList2 = new ArrayList(list);
        for (AdEventResultV2 adEventResultV2 : list2) {
            if (adEventResultV2 != null) {
                arrayList2.remove(adEventResultV2.a());
            }
        }
        arrayList.addAll(arrayList2);
    }

    private void a(Map<String, EventRecord> map, String str, ArrayList<String> arrayList, ArrayList<EventRecord> arrayList2, String str2, int i10) {
        EventRecord eventRecord = map.get(str2);
        if (!a(i10)) {
            arrayList.add(str2);
            a(eventRecord, true);
        } else if (eventRecord != null) {
            eventRecord.e(eventRecord.v() + 1);
            eventRecord.h(String.valueOf(i10));
            eventRecord.g(str);
            arrayList2.add(eventRecord);
        }
    }

    private static boolean a(int i10) {
        return (200 == i10 || 601 == i10 || 611 == i10) ? false : true;
    }

    private static boolean a(EventReportRsp eventReportRsp) {
        return eventReportRsp != null && eventReportRsp.responseCode == 0;
    }

    private boolean a(String str, ContentRecord contentRecord) {
        String strC;
        String simpleName;
        String str2;
        boolean z10 = false;
        if (contentRecord != null) {
            try {
                List<String> listV = contentRecord.V();
                if (listV != null && listV.size() > 0) {
                    for (String str3 : listV) {
                        if (str != null && str.equalsIgnoreCase(str3)) {
                            z10 = true;
                            break;
                        }
                    }
                }
            } catch (RuntimeException e10) {
                strC = c();
                simpleName = e10.getClass().getSimpleName();
                str2 = "isDiscard, RuntimeException:";
                lw.d(strC, str2.concat(simpleName));
            } catch (Exception e11) {
                strC = c();
                simpleName = e11.getClass().getSimpleName();
                str2 = "isDiscard, Exception:";
                lw.d(strC, str2.concat(simpleName));
            }
        }
        String strC2 = c();
        StringBuilder sb2 = new StringBuilder("isDiscard:");
        sb2.append(z10);
        sb2.append(", eventType:");
        sb2.append(str);
        sb2.append(", contentId:");
        sb2.append(contentRecord == null ? null : contentRecord.h());
        lw.b(strC2, sb2.toString());
        return z10;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0034 A[Catch: all -> 0x0074, TRY_ENTER, TRY_LEAVE, TryCatch #1 {all -> 0x0074, blocks: (B:3:0x0002, B:11:0x0034, B:17:0x004a, B:19:0x0050, B:20:0x0054, B:22:0x005a, B:24:0x0062), top: B:46:0x0002 }] */
    /* JADX WARN: Code duplicated, block: B:19:0x0050 A[Catch: all -> 0x0074, TryCatch #1 {all -> 0x0074, blocks: (B:3:0x0002, B:11:0x0034, B:17:0x004a, B:19:0x0050, B:20:0x0054, B:22:0x005a, B:24:0x0062), top: B:46:0x0002 }] */
    /* JADX WARN: Code duplicated, block: B:22:0x005a A[Catch: all -> 0x0074, TryCatch #1 {all -> 0x0074, blocks: (B:3:0x0002, B:11:0x0034, B:17:0x004a, B:19:0x0050, B:20:0x0054, B:22:0x005a, B:24:0x0062), top: B:46:0x0002 }] */
    /* JADX WARN: Code duplicated, block: B:24:0x0062 A[Catch: all -> 0x0074, TRY_LEAVE, TryCatch #1 {all -> 0x0074, blocks: (B:3:0x0002, B:11:0x0034, B:17:0x004a, B:19:0x0050, B:20:0x0054, B:22:0x005a, B:24:0x0062), top: B:46:0x0002 }] */
    /* JADX WARN: Code duplicated, block: B:31:0x0077  */
    /* JADX WARN: Code duplicated, block: B:34:0x008d A[Catch: all -> 0x0071, TryCatch #0 {all -> 0x0071, blocks: (B:40:0x00ae, B:26:0x006d, B:33:0x007d, B:34:0x008d, B:35:0x0094, B:37:0x009a, B:39:0x00a2), top: B:44:0x0018 }] */
    /* JADX WARN: Code duplicated, block: B:37:0x009a A[Catch: all -> 0x0071, TryCatch #0 {all -> 0x0071, blocks: (B:40:0x00ae, B:26:0x006d, B:33:0x007d, B:34:0x008d, B:35:0x0094, B:37:0x009a, B:39:0x00a2), top: B:44:0x0018 }] */
    /* JADX WARN: Code duplicated, block: B:53:0x00a2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:55:0x0094 A[SYNTHETIC] */
    private boolean a(Map<String, EventRecord> map, String str, EventReportRsp eventReportRsp) {
        Object obj;
        String str2;
        Map<String, EventRecord> map2;
        String str3;
        try {
            List<AdEventResult> listA = eventReportRsp.a();
            List<AdEventResultV2> listC = eventReportRsp.c();
            ArrayList<String> arrayList = new ArrayList<>();
            ArrayList<EventRecord> arrayList2 = new ArrayList<>();
            try {
                if (eventReportRsp.b() != null) {
                    try {
                        if (eventReportRsp.b().intValue() != 0) {
                            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listA) && com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
                                a(str, "no result", map.values());
                                return false;
                            }
                            if (com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
                                str2 = str;
                                for (AdEventResult adEventResult : listA) {
                                    if (adEventResult != null) {
                                        a(map, str2, arrayList, arrayList2, adEventResult.a(), adEventResult.b());
                                    }
                                }
                            } else {
                                for (AdEventResultV2 adEventResultV2 : listC) {
                                    if (adEventResultV2 != null) {
                                        map2 = map;
                                        str3 = str;
                                        a(map2, str3, arrayList, arrayList2, adEventResultV2.a(), adEventResultV2.b());
                                    } else {
                                        map2 = map;
                                        str3 = str;
                                    }
                                    map = map2;
                                    str = str3;
                                }
                                str2 = str;
                                a(new ArrayList<>(map.keySet()), arrayList, listC);
                            }
                            obj = th;
                            lw.c(f18061a, "dealEventRsp err, %s", obj.getClass().getSimpleName());
                            return true;
                        }
                        arrayList.addAll(map.keySet());
                        str2 = str;
                    } catch (Throwable th2) {
                        obj = th2;
                    }
                } else {
                    if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listA)) {
                    }
                    if (com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
                        while (r14.hasNext()) {
                            if (adEventResultV2 != null) {
                                map2 = map;
                                str3 = str;
                                a(map2, str3, arrayList, arrayList2, adEventResultV2.a(), adEventResultV2.b());
                            } else {
                                map2 = map;
                                str3 = str;
                            }
                            map = map2;
                            str = str3;
                        }
                        str2 = str;
                        a(new ArrayList<>(map.keySet()), arrayList, listC);
                    } else {
                        str2 = str;
                        while (r12.hasNext()) {
                            if (adEventResult != null) {
                                a(map, str2, arrayList, arrayList2, adEventResult.a(), adEventResult.b());
                            }
                        }
                    }
                }
                a(arrayList);
                a(str2, (String) null, arrayList2);
                return true;
            } catch (Throwable th3) {
                th = th3;
                obj = th;
            }
        } catch (Throwable th4) {
            th = th4;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static List<uu.a> b(EventRecord eventRecord) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(new wp(eventRecord));
        arrayList.add(new wr(eventRecord));
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(EventRecord eventRecord, ContentRecord contentRecord) {
        if (eventRecord == null) {
            lw.d(c(), "fail to add event to cache");
            return;
        }
        String strC = c();
        StringBuilder sb2 = new StringBuilder("addEventToCache, event:");
        sb2.append(eventRecord.i());
        sb2.append(" showId:");
        sb2.append(eventRecord.k());
        sb2.append(" reqId:");
        sb2.append(eventRecord.V());
        sb2.append(", contentId:");
        sb2.append(contentRecord == null ? null : contentRecord.h());
        lw.b(strC, sb2.toString());
        ws.a(eventRecord.G(), this.f18063c);
        a(eventRecord, contentRecord, this.f18064d.a(a(), eventRecord) > 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(String str) {
        a(str, true);
    }

    private boolean c(String str) {
        boolean z10;
        String strD = d(str);
        if (de.a(strD)) {
            return false;
        }
        try {
            HashSet<String> hashSetBh = ConfigSpHandler.a(this.f18063c).bh();
            if (com.huawei.openalliance.ad.ppskit.utils.br.a(hashSetBh)) {
                z10 = false;
            } else {
                Iterator<String> it = hashSetBh.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        break;
                    }
                    if (strD.equals(it.next())) {
                        z10 = true;
                    }
                }
                z10 = false;
            }
        } catch (Throwable th2) {
            b.f("isInBlackList, Exception:", c(), th2);
        }
        lw.a(c(), "isInBlackList, result: %s, eventType: %s", Boolean.valueOf(z10), str);
        return z10;
    }

    private String d(String str) {
        if (de.a(str)) {
            return "";
        }
        String strA = com.huawei.openalliance.ad.ppskit.constant.bk.a(str);
        return de.a(strA) ? str.substring(str.indexOf("_") + 1) : strA;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e(String str) {
        Map<String, EventRecord> mapA = this.f18064d.a(a(), 50);
        String strValueOf = String.valueOf(System.currentTimeMillis());
        EventReportRsp eventReportRspA = this.f18066f.a(str, tr.a(mapA.values(), this.f18063c));
        if (eventReportRspA == null) {
            return;
        }
        if (a(eventReportRspA)) {
            a(mapA, strValueOf, eventReportRspA);
            return;
        }
        String strValueOf2 = eventReportRspA.errorReason;
        if (strValueOf2 == null) {
            strValueOf2 = String.valueOf(eventReportRspA.responseCode);
        }
        a(strValueOf, strValueOf2, mapA.values());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean f() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - d() <= 900000) {
            return false;
        }
        a(jCurrentTimeMillis);
        return true;
    }

    private boolean f(String str) {
        return "imp".equals(str) || "click".equals(str);
    }

    public abstract Class<? extends EventRecord> a();

    public abstract void a(long j);

    @Override // com.huawei.openalliance.ad.ppskit.uq
    public void a(final EventRecord eventRecord, final ContentRecord contentRecord) {
        a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.un.5
            @Override // java.lang.Runnable
            public void run() {
                uu uuVar = new uu(un.this.f18063c, un.this.f18065e);
                uuVar.a(un.b(eventRecord));
                uuVar.a(eventRecord.i(), contentRecord);
            }
        });
    }

    public void a(final String str) {
        a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.un.2
            @Override // java.lang.Runnable
            public void run() {
                un.this.e(str);
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.uq
    public void a(String str, EventRecord eventRecord, ContentRecord contentRecord) {
        a(str, eventRecord, true, contentRecord);
    }

    @Override // com.huawei.openalliance.ad.ppskit.uq
    public void a(String str, final EventRecord eventRecord, boolean z10, final ContentRecord contentRecord) {
        if (eventRecord != null) {
            if ((z10 && a(str, contentRecord)) || c(str)) {
                return;
            }
            com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.un.3
                @Override // java.lang.Runnable
                public void run() {
                    un.this.b(eventRecord, contentRecord);
                    if (un.this.f()) {
                        un.this.b(contentRecord.ac());
                    }
                }
            });
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.uq
    public void a(final String str, final boolean z10) {
        a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.un.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    if (un.this.e()) {
                        us.a(un.this.f18063c, str, un.this.f18065e, z10);
                        return;
                    }
                    if (z10) {
                        new uu(un.this.f18063c, un.this.f18065e).a(str);
                    }
                    un.this.e(str);
                } catch (Throwable th2) {
                    lw.d(un.this.c(), "onAnalysis.reportCachedEvents exception");
                    lw.a(5, th2);
                }
            }
        });
    }

    public abstract Executor b();

    @Override // com.huawei.openalliance.ad.ppskit.uq
    public void b(String str, EventRecord eventRecord, ContentRecord contentRecord) {
        b(str, eventRecord, true, contentRecord);
    }

    @Override // com.huawei.openalliance.ad.ppskit.uq
    public void b(String str, final EventRecord eventRecord, boolean z10, final ContentRecord contentRecord) {
        if (eventRecord != null) {
            if ((z10 && a(str, contentRecord)) || c(str)) {
                return;
            }
            com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.un.4
                @Override // java.lang.Runnable
                public void run() {
                    un.this.b(eventRecord, contentRecord);
                    un.this.a(System.currentTimeMillis());
                    un.this.b(contentRecord.ac());
                }
            });
            a(eventRecord, contentRecord);
        }
    }

    public abstract String c();

    @Override // com.huawei.openalliance.ad.ppskit.uq
    public void c(String str, EventRecord eventRecord, boolean z10, ContentRecord contentRecord) {
        if (eventRecord != null) {
            if ((z10 && a(str, contentRecord)) || c(str)) {
                return;
            }
            b(eventRecord, contentRecord);
        }
    }

    public abstract long d();

    public boolean e() {
        return com.huawei.openalliance.ad.ppskit.utils.ah.z(this.f18063c);
    }
}
