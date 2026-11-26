package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class fz extends gi {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15719a = "ApiDownloadCheckerWithAction";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f15720b;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final int f15721a = 500;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static Map<String, Long> f15722b = new HashMap();

        private static void a(long j) {
            Iterator<Map.Entry<String, Long>> it = f15722b.entrySet().iterator();
            while (it.hasNext()) {
                Long value = it.next().getValue();
                if (value == null || j - value.longValue() > 500) {
                    it.remove();
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static boolean b(String str) {
            if (str == null) {
                return false;
            }
            long jD = com.huawei.openalliance.ad.ppskit.utils.ay.d();
            a(jD);
            Long l10 = f15722b.get(str);
            if (l10 == null) {
                f15722b.put(str, Long.valueOf(jD));
                return true;
            }
            lw.b(fz.f15719a, "frequency control current:%s, last:%s, caller:%s", Long.valueOf(jD), l10, str);
            return false;
        }
    }

    public fz(String str) {
        this.f15720b = str;
    }

    private void b(Context context, ContentRecord contentRecord) {
        if (contentRecord == null) {
            return;
        }
        if (!a.b(this.f15720b)) {
            lw.b(f15719a, "frequency control return");
            return;
        }
        MetaData metaDataD = contentRecord.d();
        HashMap map = new HashMap();
        if (metaDataD != null) {
            map.put("appId", metaDataD.k());
            map.put("thirdId", metaDataD.j());
        }
        com.huawei.openalliance.ad.ppskit.uriaction.p.a(context, contentRecord, (Map<String, String>) map, true).a();
    }

    @Override // com.huawei.openalliance.ad.ppskit.gi
    public void a(Context context, ContentRecord contentRecord) {
        b(context, contentRecord);
    }
}
