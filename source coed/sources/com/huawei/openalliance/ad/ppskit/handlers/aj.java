package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.ContentValues;
import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.TemplateRecord;
import com.huawei.openalliance.ad.ppskit.kn;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class aj extends d implements kn {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final byte[] f15865c = new byte[0];

    public aj(Context context) {
        super(context);
    }

    public static aj a(Context context) {
        return new aj(context);
    }

    private List<String> c(List<TemplateRecord> list) {
        if (list.isEmpty()) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        Iterator<TemplateRecord> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().b());
        }
        return arrayList;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kn
    public TemplateRecord a(String str) {
        List listA = a(TemplateRecord.class, null, ah.TEMPLATE_BY_ID_WHERE, new String[]{str}, null, null);
        if (listA.isEmpty()) {
            return null;
        }
        return (TemplateRecord) listA.get(0);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kn
    public void a(TemplateRecord templateRecord) {
        synchronized (f15865c) {
            try {
                String strB = templateRecord.b();
                if (a(strB) == null) {
                    a(TemplateRecord.class, templateRecord.a(this.f15957b));
                } else {
                    a(TemplateRecord.class, templateRecord.a(this.f15957b), ah.TEMPLATE_BY_ID_WHERE, new String[]{strB});
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kn
    public void a(TemplateRecord templateRecord, List<String> list, String str) {
        ContentValues contentValuesA = templateRecord.a(this.f15957b);
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            contentValuesA.remove(it.next());
        }
        a(TemplateRecord.class, contentValuesA, ah.TEMPLATE_BY_ID_WHERE, new String[]{str});
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.i, com.huawei.openalliance.ad.ppskit.ka
    public void b(String str) {
        super.b(str);
        a(TemplateRecord.class, (ah) null, (String[]) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kn
    public void c(String str) {
        a(TemplateRecord.class, ah.TEMPLATE_BY_ID_WHERE, new String[]{str});
    }

    @Override // com.huawei.openalliance.ad.ppskit.kn
    public List<String> d() {
        return c(a(TemplateRecord.class, new String[]{"templateId"}, null, null, null, null));
    }
}
