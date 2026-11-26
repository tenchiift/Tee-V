package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.Asset;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.MotionData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.TemplateData;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentTemplateRecord;
import com.huawei.openalliance.ad.ppskit.ip;
import com.huawei.openalliance.ad.ppskit.jx;
import com.huawei.openalliance.ad.ppskit.jz;
import com.huawei.openalliance.ad.ppskit.ko;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ai {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15860a = "TContentRecordManager";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private jx f15861b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private jz f15862c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private ko f15863d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Context f15864e;

    public ai(Context context) {
        this.f15864e = context.getApplicationContext();
        this.f15861b = n.b(context);
        this.f15862c = p.a(context);
        this.f15863d = ak.a(context);
    }

    private void a(String str, String str2, String str3, String str4) {
        lw.a(f15860a, "deleteTptRecordByIds");
        ContentTemplateRecord contentTemplateRecordA = this.f15862c.a(str, str2, str3);
        if (contentTemplateRecordA == null) {
            lw.b(f15860a, "templateRecord is null");
            return;
        }
        List<Asset> listD = contentTemplateRecordA.d();
        if (!br.a(listD)) {
            for (Asset asset : listD) {
                if (asset != null) {
                    String strG = asset.g();
                    if (!de.a(strG)) {
                        com.huawei.openalliance.ad.ppskit.utils.ao.a(this.f15864e, com.huawei.openalliance.ad.ppskit.utils.ao.b(strG), aw.ht);
                    }
                }
            }
        }
        List<MotionData> listG = contentTemplateRecordA.g();
        if (!br.a(listG)) {
            for (MotionData motionData : listG) {
                if (motionData != null) {
                    com.huawei.openalliance.ad.ppskit.utils.ao.a(this.f15864e, ip.b(motionData.g()), aw.ht);
                }
            }
        }
        this.f15862c.a(str, str2, str3, str4);
    }

    public ContentRecord a(ContentRecord contentRecord, int i10, long j) {
        String str;
        if (contentRecord == null) {
            return null;
        }
        ContentRecord contentRecordA = this.f15861b.a(contentRecord.ac(), contentRecord.h(), contentRecord.aU(), contentRecord.g(), i10, j);
        if (contentRecordA == null) {
            str = "showContent is null";
        } else {
            ContentTemplateRecord contentTemplateRecordA = this.f15862c.a(contentRecord.ac(), contentRecord.h(), contentRecord.aU());
            if (contentTemplateRecordA != null && !br.a(contentTemplateRecordA.d())) {
                contentRecordA.l(contentTemplateRecordA.d());
                contentRecordA.a(new TemplateData(contentTemplateRecordA.e(), contentTemplateRecordA.f(), contentTemplateRecordA.g()));
                contentRecordA.Q(a(contentRecord.g(), contentRecord.aU()));
                return contentRecordA;
            }
            str = "template is null";
        }
        lw.b(f15860a, str);
        return null;
    }

    public ContentTemplateRecord a(ContentRecord contentRecord) {
        return this.f15862c.a(contentRecord.ac(), contentRecord.h(), contentRecord.aU());
    }

    public String a(String str, String str2) {
        return this.f15863d.a(str, str2);
    }

    public List<ContentRecord> a() {
        return this.f15861b.a(1);
    }

    public List<ContentRecord> a(long j) {
        return this.f15861b.a(j);
    }

    public List<ContentRecord> a(String str) {
        return this.f15861b.a(str);
    }

    public void a(ContentRecord contentRecord, String str) {
        if (contentRecord == null) {
            lw.c(f15860a, "deleteContent, record is null");
            return;
        }
        lw.b(f15860a, "deleteContent: %s %s", contentRecord.h(), contentRecord.aU());
        a(contentRecord.ac(), contentRecord.h(), contentRecord.aU(), str);
        this.f15861b.b(contentRecord.ac(), contentRecord.h(), contentRecord.g(), str);
    }

    public void a(ContentRecord contentRecord, List<Asset> list, TemplateData templateData) {
        if (contentRecord == null) {
            return;
        }
        this.f15861b.b(contentRecord);
        if (TextUtils.isEmpty(contentRecord.aU()) || br.a(list)) {
            return;
        }
        ContentTemplateRecord contentTemplateRecord = new ContentTemplateRecord(contentRecord.ac(), contentRecord.h(), contentRecord.aU(), list, templateData);
        if (!TextUtils.isEmpty(contentRecord.bj())) {
            contentTemplateRecord.f(contentRecord.bj());
        }
        this.f15862c.a(contentTemplateRecord);
    }

    public void b(ContentRecord contentRecord, String str) {
        if (contentRecord == null) {
            lw.c(f15860a, "deleteContentByIds, record is null");
            return;
        }
        lw.b(f15860a, "deleteContentByIds %s %s because %s", contentRecord.h(), contentRecord.aU(), str);
        a(contentRecord.ac(), contentRecord.h(), contentRecord.aU(), str);
        this.f15861b.a(contentRecord.ac(), contentRecord.h(), contentRecord.aU(), contentRecord.g(), str);
    }
}
