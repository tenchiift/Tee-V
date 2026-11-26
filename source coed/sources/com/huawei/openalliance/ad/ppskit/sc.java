package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.content.Intent;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.app.b;
import com.huawei.openalliance.ad.ppskit.download.app.d;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.msgnotify.PersistentMessageCenter;
import com.huawei.openalliance.ad.ppskit.utils.de;

/* JADX INFO: loaded from: classes3.dex */
public class sc {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17540a = "PPSAppActivatePresenter";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f17541b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ContentRecord f17542c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private AppInfo f17543d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private ys f17544e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f17545f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f17546g;

    public sc(Context context, ContentRecord contentRecord, int i10) {
        this.f17541b = context;
        this.f17542c = contentRecord;
        this.f17546g = i10;
        b();
    }

    private void b() {
        this.f17543d = this.f17542c.P();
    }

    public void a() {
        ys ysVar = this.f17544e;
        if (ysVar != null) {
            ysVar.c();
        }
    }

    public void a(int i10) {
        if (this.f17542c == null) {
            return;
        }
        AppInfo appInfo = this.f17543d;
        if ((com.huawei.openalliance.ad.ppskit.utils.aw.c(this.f17541b, appInfo != null ? appInfo.getPackageName() : null) ? new com.huawei.openalliance.ad.ppskit.download.app.n() : new b()).a(this.f17541b, this.f17543d, this.f17542c, 1)) {
            if (!this.f17545f) {
                if (this.f17544e != null) {
                    ax axVar = new ax();
                    axVar.d(de.a(Integer.valueOf(this.f17546g)));
                    axVar.e(de.a(Integer.valueOf(i10)));
                    this.f17544e.a("1", axVar);
                }
                this.f17545f = true;
            }
            PersistentMessageCenter.getInstance().notifyMessage(this.f17541b.getPackageName(), d.f15301h, new Intent(d.f15301h));
        }
    }

    public void a(ys ysVar) {
        this.f17544e = ysVar;
    }

    public void a(String str, ax axVar) {
        ys ysVar = this.f17544e;
        if (ysVar != null) {
            ysVar.a(str, axVar);
            this.f17544e.c();
        }
    }
}
