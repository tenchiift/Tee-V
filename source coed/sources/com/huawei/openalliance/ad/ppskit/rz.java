package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.b;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class rz extends nx {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17523b = "InterstitialAdPresenter";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private PPSInterstitialView f17524c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Context f17525d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private b f17526e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private ViewGroup f17527f;

    public rz(Context context, PPSInterstitialView pPSInterstitialView) {
        a(pPSInterstitialView);
        this.f17525d = context;
    }

    @Override // com.huawei.openalliance.ad.ppskit.nx, com.huawei.openalliance.ad.ppskit.ny
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public PPSInterstitialView f() {
        return this.f17524c;
    }

    public void a(long j, int i10) {
        th.a(this.f17525d, this.f17192a, Long.valueOf(j), Integer.valueOf(i10));
    }

    public void a(long j, int i10, Integer num) {
        String strG = g();
        b bVar = this.f17526e;
        if (bVar != null) {
            lw.a(f17523b, "slotId: %s, contentId: %s, slot pos: %s", bVar.t(), this.f17526e.d(), strG);
        }
        th.a(this.f17525d, this.f17192a, Long.valueOf(j), Integer.valueOf(i10), num, "", strG);
    }

    public void a(ViewGroup viewGroup) {
        this.f17527f = viewGroup;
    }

    public void a(b bVar, ContentRecord contentRecord) {
        this.f17526e = bVar;
        this.f17192a = contentRecord;
    }

    @Override // com.huawei.openalliance.ad.ppskit.nx, com.huawei.openalliance.ad.ppskit.ny
    public final void a(PPSInterstitialView pPSInterstitialView) {
        this.f17524c = pPSInterstitialView;
    }

    public void a(xe xeVar, Integer num, MaterialClickInfo materialClickInfo) {
        if (num == null) {
            num = 7;
        }
        ul.a aVar = new ul.a();
        aVar.a(xeVar.d()).a(num).a(materialClickInfo);
        Context context = this.f17525d;
        ContentRecord contentRecord = this.f17192a;
        View viewF = this.f17527f;
        if (viewF == null) {
            viewF = f();
        }
        th.a(context, contentRecord, dh.a(viewF), aVar.a());
    }

    public void a(String str) {
        ContentRecord contentRecord = this.f17192a;
        if (contentRecord == null) {
            return;
        }
        contentRecord.c(str);
    }

    public void a(List<String> list) {
    }

    public void a(boolean z10) {
        th.a(this.f17525d, this.f17192a, 0, 0, (List<String>) null, Boolean.valueOf(z10));
    }

    public void b() {
    }

    public void b(boolean z10) {
        th.a(this.f17525d, this.f17192a, z10);
    }

    public void c() {
        th.a(this.f17525d, this.f17192a);
    }
}
