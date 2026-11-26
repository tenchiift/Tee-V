package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.metadata.SpareCheckResult;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.a;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class tx implements vj {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f17964f = "ResponseProcessor";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected List<ContentRecord> f17965a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected int f17966b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected jx f17967c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected jx f17968d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected Context f17969e;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private List<String> f17970g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private List<String> f17971h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private vd f17972i;
    private vd j;

    public tx(Context context, List<ContentRecord> list, boolean z10, int i10) {
        lw.b(f17964f, "ResponseProcessor - content records size: %d isPreContent: %s", Integer.valueOf(list != null ? list.size() : 0), Boolean.valueOf(z10));
        this.f17969e = context.getApplicationContext();
        this.f17965a = list;
        this.f17967c = com.huawei.openalliance.ad.ppskit.handlers.m.a(context);
        this.f17968d = com.huawei.openalliance.ad.ppskit.handlers.n.b(context);
        this.f17966b = i10;
        this.f17972i = new te(context, z10, i10);
        this.j = new tz(context, z10);
    }

    private void b(ContentRecord contentRecord, String str) {
        String strAr;
        String str2;
        ArrayList arrayList = new ArrayList();
        arrayList.add(a.ID);
        arrayList.add(ContentRecord.DISPLAY_COUNT);
        arrayList.add(ContentRecord.DISPLAY_DATE);
        arrayList.add(ContentRecord.SPLASH_MEDIA_PATH);
        arrayList.add(ContentRecord.LAST_SHOW_TIME);
        arrayList.add(ContentRecord.FC_CTRL_DATE);
        arrayList.add("contentDownMethod");
        com.huawei.openalliance.ad.ppskit.utils.f.b(this.f17969e, contentRecord.ax());
        if (contentRecord.aV() != -1 && 2 != contentRecord.aV()) {
            if (3 == contentRecord.aV()) {
                this.f17968d.b(contentRecord, arrayList);
                strAr = contentRecord.ar();
                str2 = com.huawei.openalliance.ad.ppskit.constant.aw.ht;
            }
            a(str, contentRecord.ar(), com.huawei.openalliance.ad.ppskit.constant.aw.hq);
        }
        this.f17967c.b(contentRecord, arrayList);
        strAr = contentRecord.ar();
        str2 = com.huawei.openalliance.ad.ppskit.constant.aw.hr;
        a(str, strAr, str2);
        a(str, contentRecord.ar(), com.huawei.openalliance.ad.ppskit.constant.aw.hq);
    }

    @Override // com.huawei.openalliance.ad.ppskit.vj
    public SpareCheckResult a(ContentRecord contentRecord) {
        return (contentRecord.aV() == 3 ? this.j : this.f17972i).a(contentRecord);
    }

    @Override // com.huawei.openalliance.ad.ppskit.vj
    public ContentRecord a(long j, int i10, int i11) {
        lw.b(f17964f, "download contents start, preload source: %s", Integer.valueOf(i11));
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(this.f17965a)) {
            lw.c(f17964f, "download contents, content records is empty");
            return null;
        }
        byte[] bArrC = com.huawei.openalliance.ad.ppskit.utils.cw.c(this.f17969e);
        ContentRecord contentRecordA = null;
        for (ContentRecord contentRecord : this.f17965a) {
            if (contentRecord != null) {
                vd vdVar = (contentRecord.aV() == -1 || 2 == contentRecord.aV()) ? this.f17972i : 3 == contentRecord.aV() ? this.j : null;
                if (vdVar != null) {
                    contentRecordA = vdVar.a(contentRecord, i10, j, bArrC, i11);
                }
            }
        }
        StringBuilder sb2 = new StringBuilder("download contents end, showContentId:");
        sb2.append(contentRecordA != null ? contentRecordA.h() : null);
        lw.b(f17964f, sb2.toString());
        return contentRecordA;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0025 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:18:0x0026  */
    /* JADX WARN: Code duplicated, block: B:21:0x0032  */
    @Override // com.huawei.openalliance.ad.ppskit.vj
    public ContentRecord a(ContentRecord contentRecord, int i10, long j, byte[] bArr, int i11) {
        vd vdVar;
        vd vdVar2;
        if (contentRecord == null) {
            return null;
        }
        if (contentRecord.aV() != -1 && 2 != contentRecord.aV()) {
            if (3 == contentRecord.aV()) {
                vdVar = this.j;
            } else {
                vdVar2 = null;
            }
            if (vdVar2 == null) {
                return null;
            }
            ContentRecord contentRecordA = vdVar2.a(contentRecord, i10, j, bArr, i11);
            lw.b(f17964f, "downloadOneContent, showContentId:%s", contentRecordA != null ? contentRecordA.h() : null);
            return contentRecordA;
        }
        vdVar = this.f17972i;
        vdVar2 = vdVar;
        if (vdVar2 == null) {
            return null;
        }
        ContentRecord contentRecordA2 = vdVar2.a(contentRecord, i10, j, bArr, i11);
        lw.b(f17964f, "downloadOneContent, showContentId:%s", contentRecordA2 != null ? contentRecordA2.h() : null);
        return contentRecordA2;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vj
    public ContentRecord a(String str, ContentRecord contentRecord, int i10, long j) {
        return (contentRecord.aV() == -1 || 2 == contentRecord.aV()) ? com.huawei.openalliance.ad.ppskit.handlers.m.a(this.f17969e).a(str, contentRecord.h(), contentRecord.g(), i10, j) : this.j.a(contentRecord, i10, j);
    }

    @Override // com.huawei.openalliance.ad.ppskit.vj
    public void a() {
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(this.f17970g)) {
            lw.b(f17964f, "invalidContentIds is empty");
            return;
        }
        for (String str : this.f17970g) {
            this.f17972i.a(str, "deleteInvalidContents");
            this.j.a(str, "deleteInvalidContents");
        }
    }

    public void a(int i10) {
        this.f17966b = i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vj
    public void a(long j) {
        this.f17972i.a(j);
        this.j.a(j);
    }

    @Override // com.huawei.openalliance.ad.ppskit.vj
    public void a(long j, int i10) {
        lw.b(f17964f, "download Ar contents start");
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(this.f17965a)) {
            lw.c(f17964f, "download Ar contents, content records is empty");
            return;
        }
        byte[] bArrC = com.huawei.openalliance.ad.ppskit.utils.cw.c(this.f17969e);
        Iterator<ContentRecord> it = this.f17965a.iterator();
        while (it.hasNext()) {
            this.f17972i.a(it.next(), j, bArrC, i10);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vj
    public void a(ContentRecord contentRecord, String str) {
        b(contentRecord, str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.vj
    public void a(String str) {
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(this.f17971h)) {
            lw.b(f17964f, "todayNoShowContentIds is empty");
            return;
        }
        ContentRecord contentRecord = new ContentRecord();
        contentRecord.g(com.huawei.openalliance.ad.ppskit.utils.ay.b("yyyy-MM-dd"));
        contentRecord.x(str);
        ArrayList arrayList = new ArrayList();
        arrayList.add(ContentRecord.FC_CTRL_DATE);
        for (String str2 : this.f17971h) {
            this.f17967c.a(contentRecord, arrayList, str2);
            this.f17968d.a(contentRecord, arrayList, str2);
        }
    }

    public void a(final String str, String str2, final String str3) {
        final Integer numF;
        if (de.a(str) || de.a(str2) || (numF = de.f(str2)) == null) {
            return;
        }
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tx.1
            @Override // java.lang.Runnable
            public void run() {
                com.huawei.openalliance.ad.ppskit.handlers.o.a(tx.this.f17969e).a(str, numF.intValue(), str3);
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.vj
    public void a(List<String> list) {
        this.f17970g = list;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vj
    public void a(boolean z10) {
        this.f17972i.a(z10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.vj
    public void b() {
        this.f17972i.a();
        this.j.a();
    }

    @Override // com.huawei.openalliance.ad.ppskit.vj
    public void b(List<String> list) {
        this.f17971h = list;
    }
}
