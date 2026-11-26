package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import com.huawei.openalliance.ad.ppskit.db.bean.AnalysisEventRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ClickEventRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.EventMonitorRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.EventRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ImpEventRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ThirdPartyEventRecord;
import com.huawei.openalliance.ad.ppskit.ih;
import com.huawei.openalliance.ad.ppskit.kb;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.br;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class r extends d implements kb {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f16010c = "EventDao";

    public r(Context context) {
        super(context);
    }

    public static r a(Context context) {
        return new r(context);
    }

    private void a(int i10) {
        List<String> listD = d();
        lw.a(f16010c, "delete over: size:%s, limit:%s", Integer.valueOf(listD.size()), Integer.valueOf(i10));
        int size = listD.size() - i10;
        if (size <= 0) {
            return;
        }
        a(EventMonitorRecord.class, ah.EVENT_MONITOR_RECORD_UPDATE_BY_EVENT_ID_WHERE, listD.subList(0, size));
    }

    private List<String> d() {
        ArrayList arrayList = new ArrayList();
        List listA = a(EventMonitorRecord.class, new String[]{EventMonitorRecord.EVENT_ID}, null, null, "addTime asc", null);
        if (!br.a(listA)) {
            Iterator it = listA.iterator();
            while (it.hasNext()) {
                arrayList.add(((EventMonitorRecord) it.next()).d());
            }
        }
        return arrayList;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kb
    public long a(Class<? extends EventRecord> cls, EventRecord eventRecord) {
        return a(cls, eventRecord.a(this.f15957b));
    }

    @Override // com.huawei.openalliance.ad.ppskit.kb
    public EventMonitorRecord a(String str) {
        List listA = a(EventMonitorRecord.class, null, ah.EVENT_MONITOR_RECORD_BY_EVENT_ID_WHERE, new String[]{str}, null, null);
        if (br.a(listA)) {
            return null;
        }
        return (EventMonitorRecord) listA.get(0);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kb
    public Map<String, EventRecord> a(Class<? extends EventRecord> cls, int i10) {
        return a(cls, (String[]) null, "_id desc", String.valueOf(i10));
    }

    public Map<String, EventRecord> a(Class<? extends EventRecord> cls, String[] strArr, String str, String str2) throws Throwable {
        Throwable th2;
        ih ihVarA;
        HashMap map = new HashMap();
        Cursor cursorA = null;
        try {
            ihVarA = ih.a(this.f15957b);
            try {
                cursorA = ihVarA.a(cls.getSimpleName(), strArr, null, null, str, str2);
                if (cursorA != null) {
                    while (cursorA.moveToNext()) {
                        try {
                            EventRecord eventRecordNewInstance = cls.newInstance();
                            eventRecordNewInstance.a(cursorA);
                            map.put(eventRecordNewInstance.h(), eventRecordNewInstance);
                        } catch (Throwable th3) {
                            lw.d(f16010c, "query:" + th3.getClass().getSimpleName());
                        }
                    }
                }
                a(cursorA);
                a(ihVarA);
                return map;
            } catch (Throwable th4) {
                th2 = th4;
                a(cursorA);
                a(ihVarA);
                throw th2;
            }
        } catch (Throwable th5) {
            th2 = th5;
            ihVarA = null;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kb
    public void a(long j, int i10) {
        ah ahVar = ah.EVENT_DELETE_EXPIRE_WHERE;
        a(EventRecord.class, ahVar, new String[]{String.valueOf(j), String.valueOf(i10)});
        a(ImpEventRecord.class, ahVar, new String[]{String.valueOf(j), String.valueOf(i10)});
        a(ClickEventRecord.class, ahVar, new String[]{String.valueOf(j), String.valueOf(i10)});
        a(AnalysisEventRecord.class, ahVar, new String[]{String.valueOf(j), String.valueOf(i10)});
        a(ThirdPartyEventRecord.class, ah.THIRD_PARTY_EVENT_DELETE_EXPIRE_WHERE, new String[]{String.valueOf(j), String.valueOf(i10)});
        a(EventMonitorRecord.class, ah.EVENT_MONITOR_RECORD_DELETE_EXPIRE_WHERE, new String[]{String.valueOf(j), String.valueOf(i10)});
    }

    @Override // com.huawei.openalliance.ad.ppskit.kb
    public void a(long j, List<String> list) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(ThirdPartyEventRecord.LOCK_TIME, Long.valueOf(j));
        a(ThirdPartyEventRecord.class, contentValues, ah.THIRD_PARTY_EVENT_UPDATE_BY_ID_WHERE, list);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kb
    public void a(EventMonitorRecord eventMonitorRecord, int i10) {
        a(EventMonitorRecord.class, eventMonitorRecord.a(this.f15957b));
        a(i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kb
    public void a(ThirdPartyEventRecord thirdPartyEventRecord) {
        a(ThirdPartyEventRecord.class, thirdPartyEventRecord.a(this.f15957b));
    }

    @Override // com.huawei.openalliance.ad.ppskit.kb
    public void a(Class<? extends EventRecord> cls, String str, String str2, long j, List<String> list) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("lastReportTime", str);
        contentValues.put(EventRecord.LAST_FAIL_REASON, str2);
        contentValues.put(EventRecord.REPEATED_COUNT, Long.valueOf(j));
        a(cls, contentValues, ah.EVENT_REPORT_FAILED_UPDATE_BY_ID_WHERE, list);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kb
    public void a(Class<? extends EventRecord> cls, List<String> list) {
        a(cls, ah.EVENT_DELETE_BY_ID_WHERE, list);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kb
    public void a(String str, long j) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(EventMonitorRecord.ADD_TIME, Long.valueOf(j));
        a(EventMonitorRecord.class, contentValues, ah.EVENT_MONITOR_RECORD_UPDATE_BY_EVENT_ID_WHERE, new String[]{str});
    }

    @Override // com.huawei.openalliance.ad.ppskit.kb
    public void a(String str, String str2) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("requestId", str2);
        a(ThirdPartyEventRecord.class, contentValues, ah.THIRD_PARTY_EVENT_UPDATE_BY_ID_WHERE, new String[]{str});
    }

    @Override // com.huawei.openalliance.ad.ppskit.kb
    public List<ThirdPartyEventRecord> b(long j, int i10) {
        return a(ThirdPartyEventRecord.class, null, ah.THIER_PARTY_EVENT_UPLOAD_ITEMS_WHERE, new String[]{String.valueOf(ay.d() - j)}, "lastReportTime asc", String.valueOf(i10));
    }

    @Override // com.huawei.openalliance.ad.ppskit.kb
    public void b(long j, List<String> list) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("lastReportTime", Long.valueOf(j));
        a(ThirdPartyEventRecord.class, contentValues, ah.THIRD_PARTY_EVENT_UPDATE_BY_ID_WHERE, list);
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.i, com.huawei.openalliance.ad.ppskit.ka
    public void b(String str) {
        super.b(str);
        a(EventRecord.class, (ah) null, (String[]) null);
        a(ImpEventRecord.class, (ah) null, (String[]) null);
        a(ClickEventRecord.class, (ah) null, (String[]) null);
        a(AnalysisEventRecord.class, (ah) null, (String[]) null);
        a(ThirdPartyEventRecord.class, (ah) null, (String[]) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kb
    public void c(List<String> list) {
        a(ThirdPartyEventRecord.class, ah.THIRD_PARTY_EVENT_DELETE_BY_ID_WHERE, list);
    }
}
