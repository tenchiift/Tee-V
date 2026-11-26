package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.views.PPSArView;

/* JADX INFO: loaded from: classes3.dex */
public class hr {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16088a = "ArAdPresenter";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private PPSArView f16089b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f16090c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private ContentRecord f16091d;

    public hr(Context context, PPSArView pPSArView) {
        a(pPSArView);
        this.f16090c = context.getApplicationContext();
    }

    private String c() {
        int[] iArrA = dh.a(a());
        String str = iArrA[0] + "," + iArrA[1];
        ContentRecord contentRecord = this.f16091d;
        if (contentRecord != null) {
            lw.a(f16088a, "slotId: %s, contentId: %s, slot pos: %s", contentRecord.g(), this.f16091d.h(), str);
        }
        return str;
    }

    public PPSArView a() {
        return this.f16089b;
    }

    public void a(long j, int i10) {
        th.a(this.f16090c, this.f16091d, Long.valueOf(j), Integer.valueOf(i10));
    }

    public void a(long j, int i10, Integer num) {
        th.a(this.f16090c, this.f16091d, Long.valueOf(j), Integer.valueOf(i10), num, "", c());
    }

    public void a(ContentRecord contentRecord) {
        this.f16091d = contentRecord;
    }

    public final void a(PPSArView pPSArView) {
        this.f16089b = pPSArView;
    }

    public void a(xe xeVar) {
        ul.a aVar = new ul.a();
        aVar.a(xeVar.d()).a((Integer) 7);
        th.a(this.f16090c, this.f16091d, dh.a(a()), aVar.a());
    }

    public void a(String str) {
        ContentRecord contentRecord = this.f16091d;
        if (contentRecord == null) {
            return;
        }
        contentRecord.c(str);
    }

    public void b() {
        th.a(this.f16090c, this.f16091d);
    }
}
