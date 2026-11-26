package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;

/* JADX INFO: loaded from: classes3.dex */
public abstract class it {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Context f16283a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private a f16284b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private it f16285c;

    public interface a {
        void a(AppInfo appInfo);

        void b(AppInfo appInfo);
    }

    public it(Context context) {
        this.f16283a = context;
    }

    public Context a() {
        return this.f16283a;
    }

    public void a(AppInfo appInfo) {
        a aVar = this.f16284b;
        if (aVar != null) {
            aVar.a(appInfo);
        }
    }

    public abstract void a(AppInfo appInfo, ContentRecord contentRecord, long j);

    public void a(a aVar) {
        this.f16284b = aVar;
    }

    public void a(it itVar) {
        this.f16285c = itVar;
    }

    public void b(AppInfo appInfo) {
        a aVar = this.f16284b;
        if (aVar != null) {
            aVar.b(appInfo);
        }
    }

    public void b(AppInfo appInfo, ContentRecord contentRecord, long j) {
        it itVar = this.f16285c;
        if (itVar == null) {
            b(appInfo);
        } else {
            itVar.a(this.f16284b);
            this.f16285c.a(appInfo, contentRecord, j);
        }
    }
}
