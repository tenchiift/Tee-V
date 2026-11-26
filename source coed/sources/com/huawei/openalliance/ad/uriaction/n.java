package com.huawei.openalliance.ad.uriaction;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.text.TextUtils;
import com.huawei.hms.ads.ec;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jf;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.utils.al;
import com.huawei.openalliance.ad.utils.ax;

/* JADX INFO: loaded from: classes3.dex */
public class n extends q {
    private static final String Code = "OuterWebAction";

    public n(Context context, AdContentData adContentData) {
        super(context, adContentData);
    }

    private String Z() {
        for (String str : ec.Code(this.I).l()) {
            if (com.huawei.openalliance.ad.utils.f.Code(this.I, str)) {
                return str;
            }
        }
        return "";
    }

    @Override // com.huawei.openalliance.ad.uriaction.q
    public boolean Code() {
        AdContentData adContentData = this.Z;
        if (adContentData == null || !(jf.Code(adContentData.u()) || al.Z(this.I))) {
            return V();
        }
        ex.V(Code, "handle outer browser action");
        Intent intent = new Intent();
        intent.setAction("android.intent.action.VIEW");
        String strH = this.Z.h();
        if (!ax.Code(strH)) {
            intent.setData(Uri.parse(strH));
            if (!(this.I instanceof Activity)) {
                intent.addFlags(268435456);
            }
            try {
                if (jf.V(this.Z.u())) {
                    ex.Code(Code, "handleUri, use default browser");
                    String strZ = Z();
                    if (TextUtils.isEmpty(strZ)) {
                        ex.I(Code, "can not find default browser");
                    } else {
                        intent.setPackage(strZ);
                    }
                }
                PackageManager packageManager = this.I.getPackageManager();
                if (packageManager != null && !packageManager.queryIntentActivities(intent, 65536).isEmpty()) {
                    intent.setClipData(w.cH);
                    this.I.startActivity(intent);
                    Code("web");
                    return true;
                }
            } catch (ActivityNotFoundException unused) {
                ex.Z(Code, "fail to open uri");
            } catch (Throwable th2) {
                ex.Z(Code, "handle uri exception: %s", th2.getClass().getSimpleName());
            }
        }
        return V();
    }
}
