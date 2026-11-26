package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;

/* JADX INFO: loaded from: classes3.dex */
public class uv implements com.huawei.openalliance.ad.ppskit.inter.listeners.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18853a = "WebEventReporter";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ContentRecord f18854b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ti f18855c;

    public uv(Context context, ContentRecord contentRecord) {
        this.f18854b = contentRecord;
        ti tiVar = new ti(context, ws.a(context, contentRecord.a()));
        this.f18855c = tiVar;
        tiVar.a(this.f18854b);
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.e
    public void a() {
        lw.b(f18853a, "onWebOpen");
        this.f18855c.j();
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.e
    public void a(int i10) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.e
    public void a(int i10, long j) {
        lw.b(f18853a, "onWebClose");
        this.f18855c.a(i10, j);
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.e
    public void b() {
        lw.b(f18853a, "onWebloadFinish");
        this.f18855c.k();
    }
}
