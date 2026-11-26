package com.huawei.openalliance.ad.ppskit.uriaction;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.th;
import com.huawei.openalliance.ad.ppskit.utils.aw;
import com.huawei.openalliance.ad.ppskit.xe;

/* JADX INFO: loaded from: classes3.dex */
public class g extends xe {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18094a = "HarmonyAppAction";

    public g(Context context, ContentRecord contentRecord) {
        super(context, contentRecord);
    }

    @Override // com.huawei.openalliance.ad.ppskit.xe
    public boolean a() {
        try {
            lw.b(f18094a, "handle harmony app action");
            AppInfo appInfoP = this.f20141d.P();
            if (appInfoP == null || TextUtils.isEmpty(appInfoP.getPackageName())) {
                lw.b(f18094a, "parameters occur error");
            } else {
                String packageName = appInfoP.getPackageName();
                if (aw.a(this.f20140c, appInfoP, packageName)) {
                    if (this.f20142e) {
                        th.a(this.f20140c, this.f20141d, "intentSuccess", (Integer) 1, (Integer) null);
                    }
                    b("harmonyApp");
                    return true;
                }
                if (this.f20142e) {
                    th.a(this.f20140c, this.f20141d, "intentFail", (Integer) 1, Integer.valueOf(aw.a(this.f20140c, packageName) ? 2 : 1));
                }
                if (aw.b(this.f20140c, packageName)) {
                    if (this.f20142e) {
                        th.a(this.f20140c, this.f20141d, (Integer) 1);
                    }
                    b("harmonyApp");
                    return true;
                }
            }
        } catch (Throwable th2) {
            lw.c(f18094a, "handle uri exception: %s", th2.getClass().getSimpleName());
        }
        return c();
    }
}
