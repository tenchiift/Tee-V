package com.huawei.openalliance.ad.ppskit.uriaction;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ApkInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.th;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.xe;

/* JADX INFO: loaded from: classes3.dex */
public class a extends xe {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18088a = "AppAction";

    public a(Context context, ContentRecord contentRecord) {
        super(context, contentRecord);
    }

    private void a(Intent intent, String str) {
        if (intent == null || TextUtils.isEmpty(str) || str.indexOf("hwpps") <= 0) {
            return;
        }
        intent.addFlags(268435456);
    }

    private void a(ContentRecord contentRecord) {
        if (contentRecord.aE() && com.huawei.openalliance.ad.ppskit.download.local.f.a(this.f20140c) != null && ay.b(this.f20140c)) {
            AppInfo appInfoP = contentRecord.P();
            String strAc = contentRecord.ac();
            if (appInfoP == null || TextUtils.isEmpty(appInfoP.L()) || TextUtils.isEmpty(strAc)) {
                return;
            }
            com.huawei.openalliance.ad.ppskit.download.local.f.a(this.f20140c).a(strAc);
        }
    }

    private void e() {
        ApkInfo apkInfoP;
        try {
            MetaData metaDataD = this.f20141d.d();
            th.a(this.f20140c, this.f20141d, "intentFail", (Integer) 1, Integer.valueOf((metaDataD == null || (apkInfoP = metaDataD.p()) == null || com.huawei.openalliance.ad.ppskit.utils.n.b(this.f20140c, apkInfoP.a()) == null) ? 1 : 2));
        } catch (IllegalStateException unused) {
            lw.c(f18088a, "recordOpenFailEvent IllegalStateException");
        } catch (Exception e10) {
            com.applovin.impl.mediation.ads.d.e(e10, "recordOpenFailEvent ", f18088a);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.xe
    public boolean a() {
        String str;
        lw.b(f18088a, "handle app action");
        try {
            AppInfo appInfoP = this.f20141d.P();
            Intent intentA = com.huawei.openalliance.ad.ppskit.utils.n.a(this.f20140c, this.f20141d.C(), appInfoP == null ? null : appInfoP.getPackageName());
            if (intentA == null) {
                lw.c(f18088a, "cannot find target activity");
                if (this.f20142e) {
                    e();
                }
                return c();
            }
            if (!(this.f20140c instanceof Activity)) {
                intentA.addFlags(268435456);
            }
            a(this.f20141d);
            a(intentA, this.f20141d.C());
            intentA.setClipData(aw.ko);
            this.f20140c.startActivity(intentA);
            b("app");
            com.huawei.openalliance.ad.ppskit.download.app.i.a(this.f20140c, appInfoP, this.f20141d);
            if (this.f20142e) {
                th.a(this.f20140c, this.f20141d, "intentSuccess", (Integer) 1, (Integer) null);
            }
            return true;
        } catch (ActivityNotFoundException unused) {
            str = "activity not exist";
            lw.c(f18088a, str);
        } catch (Exception unused2) {
            str = "handle intent url fail";
            lw.c(f18088a, str);
        }
    }
}
