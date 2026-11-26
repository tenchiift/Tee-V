package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentTemplateRecord;
import com.huawei.openalliance.ad.ppskit.jz;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class p extends d implements jz {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f16005c = "ContentTemplateRecordDao";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final byte[] f16006d = new byte[0];

    public p(Context context) {
        super(context);
    }

    public static p a(Context context) {
        return new p(context);
    }

    private void b(ContentTemplateRecord contentTemplateRecord) {
        a(ContentTemplateRecord.class, contentTemplateRecord.a(this.f15957b));
    }

    @Override // com.huawei.openalliance.ad.ppskit.jz
    public ContentTemplateRecord a(String str, String str2, String str3) {
        List listA = a(ContentTemplateRecord.class, null, ah.CONTENT_TEMPLATE_RECORD_BY_PKG_AND_IDS, new String[]{str, str2, str3}, null, null);
        if (listA.isEmpty()) {
            return null;
        }
        return (ContentTemplateRecord) listA.get(0);
    }

    @Override // com.huawei.openalliance.ad.ppskit.jz
    public void a(ContentTemplateRecord contentTemplateRecord) {
        if (contentTemplateRecord == null) {
            return;
        }
        synchronized (f16006d) {
            try {
                if (a(contentTemplateRecord.a(), contentTemplateRecord.b(), contentTemplateRecord.c()) != null) {
                    a(ContentTemplateRecord.class, contentTemplateRecord.a(this.f15957b), ah.CONTENT_TEMPLATE_RECORD_BY_PKG_AND_IDS, new String[]{contentTemplateRecord.a(), contentTemplateRecord.b(), contentTemplateRecord.c()});
                } else {
                    b(contentTemplateRecord);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jz
    public void a(String str, String str2) {
        lw.b(f16005c, "deleteContentById id: %s reason: %s", str, str2);
        a(ContentTemplateRecord.class, ah.CONTENT_TEMPLATE_BY_ID_WHERE, new String[]{str});
    }

    @Override // com.huawei.openalliance.ad.ppskit.jz
    public void a(String str, String str2, String str3, String str4) {
        lw.b(f16005c, "deleteContentByIds ids: %s %s, reason: %s", str2, str3, str4);
        a(ContentTemplateRecord.class, ah.CONTENT_TEMPLATE_RECORD_BY_PKG_AND_IDS, new String[]{str, str2, str3});
    }
}
