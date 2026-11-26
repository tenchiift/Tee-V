package com.huawei.openalliance.ad.uriaction;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.text.TextUtils;
import androidx.appcompat.widget.x;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jh;
import com.huawei.openalliance.ad.beans.metadata.ApkInfo;
import com.huawei.openalliance.ad.beans.metadata.MetaData;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.AppInfo;

/* JADX INFO: loaded from: classes3.dex */
public class a extends q {
    private static final String Code = "AppAction";

    public a(Context context, AdContentData adContentData) {
        super(context, adContentData);
    }

    private void Code(Intent intent) {
        String strI = com.huawei.openalliance.ad.inter.b.Code().I();
        ex.V(Code, "at is null ? " + TextUtils.isEmpty(strI));
        if (TextUtils.isEmpty(strI)) {
            return;
        }
        if (!V(intent.getDataString())) {
            ex.V(Code, "isHwPPSUri false.");
        } else if (com.huawei.openalliance.ad.utils.f.Code(this.I)) {
            intent.putExtra("accessToken", strI);
        } else {
            ex.V(Code, "isHMSInstalled false.");
        }
    }

    private void Code(Intent intent, String str) {
        if (intent == null || TextUtils.isEmpty(str) || str.indexOf("hwpps") <= 0) {
            return;
        }
        intent.addFlags(268435456);
    }

    private static void Code(final AppInfo appInfo) {
        if (appInfo == null) {
            ex.V(Code, "appInfo is empty.");
        } else {
            com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.openalliance.ad.uriaction.a.1
                @Override // java.lang.Runnable
                public void run() {
                    com.huawei.openalliance.ad.download.a aVarCode = com.huawei.openalliance.ad.download.a.Code();
                    if (aVarCode != null) {
                        aVarCode.Code(appInfo.Code());
                    }
                }
            });
            com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.openalliance.ad.uriaction.a.2
                @Override // java.lang.Runnable
                public void run() {
                    com.huawei.openalliance.ad.download.a aVarCode = com.huawei.openalliance.ad.download.a.Code();
                    if (aVarCode != null) {
                        aVarCode.Code(appInfo);
                    }
                }
            });
        }
    }

    private boolean V(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        try {
            Uri uri = Uri.parse(str);
            return TextUtils.equals("hwpps", uri.getScheme()) && TextUtils.equals(w.cU, uri.getHost());
        } catch (Throwable th2) {
            x.g("isHwPPSUri exception.", Code, th2);
            return false;
        }
    }

    private void Z() {
        String strConcat;
        ApkInfo apkInfoD;
        try {
            MetaData metaDataS = this.Z.S();
            jh.Code(this.I, this.Z, "intentFail", (Integer) 1, Integer.valueOf((metaDataS == null || (apkInfoD = metaDataS.d()) == null || com.huawei.openalliance.ad.utils.f.V(this.I, apkInfoD.Code()) == null) ? 1 : 2));
        } catch (IllegalStateException unused) {
            strConcat = "recordOpenFailEvent IllegalStateException";
            ex.I(Code, strConcat);
        } catch (Exception e10) {
            strConcat = "recordOpenFailEvent ".concat(e10.getClass().getSimpleName());
            ex.I(Code, strConcat);
        }
    }

    @Override // com.huawei.openalliance.ad.uriaction.q
    public boolean Code() {
        String str;
        ex.V(Code, "handle app action");
        try {
            AppInfo appInfoX = this.Z.x();
            String strCode = appInfoX == null ? null : appInfoX.Code();
            String strL = this.Z.l();
            Intent intentV = com.huawei.openalliance.ad.utils.f.V(this.I, strL, strCode);
            if (intentV == null) {
                ex.I(Code, "cannot find target activity");
                Z();
                return V();
            }
            if (!(this.I instanceof Activity)) {
                intentV.addFlags(268435456);
            }
            Code(intentV, strL);
            intentV.setClipData(w.cH);
            Code(intentV);
            this.I.startActivity(intentV);
            Code("app");
            Code(this.Z.x());
            jh.Code(this.I, this.Z, "intentSuccess", (Integer) 1, (Integer) null);
            return true;
        } catch (ActivityNotFoundException unused) {
            str = "activity not exist";
            ex.I(Code, str);
        } catch (Exception unused2) {
            str = "handle intent url fail";
            ex.I(Code, str);
        }
    }
}
