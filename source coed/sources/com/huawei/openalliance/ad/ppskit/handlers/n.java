package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.ContentValues;
import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.Asset;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.TemplateData;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecordV3;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentTemplateRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class n extends m {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f15998d = "ContentRecordV3Dao";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static n f15999e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final byte[] f16000f = new byte[0];

    public n(Context context) {
        super(context);
    }

    private ContentRecord a(ah ahVar, String[] strArr) {
        List listA = a(d(), (String[]) null, ahVar, strArr, "priority asc, displayCount asc, updateTime desc", String.valueOf(4));
        if (br.a(listA)) {
            return null;
        }
        return (ContentRecord) listA.get(0);
    }

    private String a(Asset asset) {
        if (asset.d() != null) {
            return asset.d().a();
        }
        if (asset.e() != null) {
            return asset.e().a();
        }
        return null;
    }

    public static n b(Context context) {
        n nVar;
        synchronized (f16000f) {
            try {
                if (f15999e == null) {
                    f15999e = new n(context);
                }
                nVar = f15999e;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return nVar;
    }

    private void b(String str, String str2, String str3, String str4, String str5) {
        lw.a(f15998d, "deleteContentByIds, pkgName = %s, contentId= %s, templateId= %s, slotId= %s, reason: %s", str, str2, str3, str4, str5);
        a(d(), ah.CONTENT_RECORD_BY_PKG_AND_IDS, new String[]{str, str2, str3, str4});
        p.a(this.f15957b).a(str, str2, str3, str5);
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.m, com.huawei.openalliance.ad.ppskit.jx
    public ContentRecord a(String str, String str2, String str3, String str4, int i10, long j) {
        return a(ah.CONTENT_V3_REAL_SHOW_WHERE, new String[]{str, str2, str3, str4, String.valueOf(j), String.valueOf(j)});
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.m, com.huawei.openalliance.ad.ppskit.jx
    public List<ContentRecord> a(int i10) {
        return a(ContentRecord.class, androidx.appcompat.widget.q.d(i10, "SELECT ContentRecordV3.*,ContentTemplateRecord.assets From ContentRecordV3 INNER JOIN ContentTemplateRecord ON ContentRecordV3.adType = ", " AND ContentTemplateRecord.contentId = ContentRecordV3.contentId AND ContentTemplateRecord.templateId = ContentRecordV3.templateId;"), (String[]) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.m
    public List<ContentRecord> a(long j, int i10) {
        return a(d(), new String[]{"appPkgName", "contentId", "slotId", "templateId"}, ah.CONTENT_EXPIRE_WHERE, new String[]{String.valueOf(ay.d() - j), String.valueOf(i10)}, (String) null, (String) null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.m, com.huawei.openalliance.ad.ppskit.jx
    public void a(String str, String str2, String str3, String str4, String str5) {
        b(str, str2, str3, str4, str5);
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.m, com.huawei.openalliance.ad.ppskit.jx
    public List<ContentRecord> b(String str, String str2, int i10, long j, int i11) {
        ArrayList arrayList = new ArrayList();
        ah ahVar = 1 == i10 ? ah.CONTENT_V3_PORTRAIT_CACHE_SHOW_WHERE : ah.CONTENT_V3_LANDSCAPE_CACHE_SHOW_WHERE;
        long jD = ay.d();
        for (ContentRecord contentRecord : a(d(), (String[]) null, ahVar, new String[]{str, String.valueOf(jD), String.valueOf(jD), str2, String.valueOf(jD - j), ay.b("yyyy-MM-dd")}, "priority asc, displayCount asc, updateTime desc", String.valueOf(4))) {
            if (contentRecord != null) {
                ContentTemplateRecord contentTemplateRecordA = p.a(this.f15957b).a(str, contentRecord.h(), contentRecord.aU());
                if (contentTemplateRecordA != null && !br.a(contentTemplateRecordA.d())) {
                    boolean z10 = true;
                    for (Asset asset : contentTemplateRecordA.d()) {
                        if (asset != null && !de.a(asset.g()) && !com.huawei.openalliance.ad.ppskit.utils.ao.c(this.f15957b, asset.g(), aw.ht)) {
                            z10 = false;
                        }
                    }
                    if (z10) {
                        contentRecord.l(contentTemplateRecordA.d());
                        contentRecord.a(new TemplateData(contentTemplateRecordA.e(), contentTemplateRecordA.f(), contentTemplateRecordA.g()));
                        contentRecord.Q(ak.a(this.f15957b).a(contentRecord.g(), contentRecord.aU()));
                        arrayList.add(contentRecord);
                    }
                }
                b(str, contentRecord.h(), contentRecord.aU(), contentRecord.g(), "delete not exists");
            }
        }
        return arrayList;
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.m, com.huawei.openalliance.ad.ppskit.jx
    public void b(ContentRecord contentRecord, List<String> list) {
        if (contentRecord == null) {
            return;
        }
        ContentValues contentValuesA = contentRecord.a(this.f15957b);
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            contentValuesA.remove(it.next());
        }
        a(d(), contentValuesA, ah.CONTENT_RECORD_BY_PKG_AND_IDS, new String[]{contentRecord.ac(), contentRecord.h(), contentRecord.aU(), contentRecord.g()});
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.m
    public Class<? extends com.huawei.openalliance.ad.ppskit.db.bean.a> d() {
        return ContentRecordV3.class;
    }
}
