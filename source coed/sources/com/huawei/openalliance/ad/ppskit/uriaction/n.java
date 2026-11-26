package com.huawei.openalliance.ad.ppskit.uriaction;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.tf;
import com.huawei.openalliance.ad.ppskit.utils.cf;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.xe;

/* JADX INFO: loaded from: classes3.dex */
public class n extends xe {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18116a = "OuterWebAction";

    public n(Context context, ContentRecord contentRecord) {
        super(context, contentRecord);
    }

    private String e() {
        for (String str : af.a(this.f20140c).J(this.f20141d.ac())) {
            if (com.huawei.openalliance.ad.ppskit.utils.n.a(this.f20140c, str)) {
                return str;
            }
        }
        return "";
    }

    @Override // com.huawei.openalliance.ad.ppskit.xe
    public boolean a() {
        ContentRecord contentRecord = this.f20141d;
        if (contentRecord == null || !(tf.f(contentRecord.T()) || cf.e(this.f20140c))) {
            return c();
        }
        lw.b(f18116a, "handle outer browser action");
        Intent intent = new Intent();
        intent.setAction("android.intent.action.VIEW");
        String strW = this.f20141d.w();
        if (!de.a(strW)) {
            intent.setData(Uri.parse(strW));
            if (!(this.f20140c instanceof Activity)) {
                intent.addFlags(268435456);
            }
            try {
                if (tf.i(this.f20141d.T())) {
                    lw.a(f18116a, "handleUri, use default browser");
                    String strE = e();
                    if (TextUtils.isEmpty(strE)) {
                        lw.c(f18116a, "can not find default browser");
                    } else {
                        intent.setPackage(strE);
                    }
                }
                PackageManager packageManager = this.f20140c.getPackageManager();
                if (packageManager != null && !packageManager.queryIntentActivities(intent, 65536).isEmpty()) {
                    intent.setClipData(aw.ko);
                    this.f20140c.startActivity(intent);
                    b("web");
                    return true;
                }
            } catch (ActivityNotFoundException unused) {
                lw.d(f18116a, "fail to open uri");
            } catch (Throwable th2) {
                lw.d(f18116a, "handle uri exception: %s", th2.getClass().getSimpleName());
            }
        }
        return c();
    }
}
