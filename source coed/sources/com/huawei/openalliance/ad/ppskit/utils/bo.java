package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.te;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class bo {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18447a = "InvalidContentsUtil";

    public static void a(final Context context, final int i10, final List<String> list, final String str) {
        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.bo.1
            @Override // java.lang.Runnable
            public void run() {
                te teVar = new te(context);
                teVar.a(i10);
                teVar.a(list);
                teVar.b();
                teVar.a(com.huawei.openalliance.ad.ppskit.handlers.af.a(context).k(str));
            }
        });
    }

    public static void a(final Context context, final int i10, final List<String> list, final String str, final long j) {
        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.bo.2
            @Override // java.lang.Runnable
            public void run() {
                te teVar = new te(context);
                teVar.a(i10);
                teVar.a(list);
                teVar.a(str, j);
                teVar.c(com.huawei.openalliance.ad.ppskit.handlers.af.a(context).k(str));
                bo.b(context, i10, str, j);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(Context context, int i10, String str, long j) {
        com.huawei.openalliance.ad.ppskit.handlers.m mVarA = com.huawei.openalliance.ad.ppskit.handlers.m.a(context);
        long jAy = com.huawei.openalliance.ad.ppskit.handlers.af.a(context).ay(str);
        List<ContentRecord> listA = mVarA.a(str, i10, jAy);
        ArrayList arrayList = new ArrayList();
        arrayList.add(ContentRecord.INVALID_TIME);
        if (br.a(listA)) {
            return;
        }
        for (ContentRecord contentRecord : listA) {
            if (contentRecord != null) {
                lw.b(f18447a, "set invalidTime to overdue content: %s, period: %s", contentRecord.h(), Long.valueOf(jAy));
                contentRecord.d(j);
                mVarA.a(contentRecord, arrayList);
            }
        }
    }
}
