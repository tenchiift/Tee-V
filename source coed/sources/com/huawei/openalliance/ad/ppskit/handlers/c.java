package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.ContentValues;
import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.AdSampleRecord;
import com.huawei.openalliance.ad.ppskit.ij;
import com.huawei.openalliance.ad.ppskit.jr;
import com.huawei.openalliance.ad.ppskit.utils.br;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class c extends k implements jr {
    public c(Context context) {
        super(context);
    }

    public static c a(Context context) {
        return new c(context);
    }

    @Override // com.huawei.openalliance.ad.ppskit.jr
    public long a(Class<? extends AdSampleRecord> cls, AdSampleRecord adSampleRecord) {
        return a(cls, adSampleRecord.a(this.f15957b));
    }

    @Override // com.huawei.openalliance.ad.ppskit.jr
    public List<AdSampleRecord> a(String str) {
        return a(AdSampleRecord.class, null, ah.SAMPLE_BY_PKG_ID_WHERE, new String[]{str}, null, null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.jr
    public void a(Class<? extends AdSampleRecord> cls, long j) {
        a(cls, ah.SAMPLE_DELETE_EXPIRE_WHERE, new String[]{String.valueOf(j)});
    }

    @Override // com.huawei.openalliance.ad.ppskit.jr
    public void a(Class<? extends AdSampleRecord> cls, List<AdSampleRecord> list) {
        if (br.a(list)) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        Iterator<AdSampleRecord> it = list.iterator();
        while (it.hasNext()) {
            ContentValues contentValuesA = it.next().a(this.f15957b);
            ij ijVar = new ij();
            ijVar.a(contentValuesA);
            ijVar.a(cls.getSimpleName());
            arrayList.add(ijVar);
        }
        b(arrayList);
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.i, com.huawei.openalliance.ad.ppskit.ka
    public void b(String str) {
        super.b(str);
        a(AdSampleRecord.class, (ah) null, (String[]) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.jr
    public AdSampleRecord g_() {
        List listA = a(AdSampleRecord.class, new String[]{"time"}, null, null, "time asc", "1");
        if (br.a(listA)) {
            return null;
        }
        return (AdSampleRecord) listA.get(0);
    }
}
