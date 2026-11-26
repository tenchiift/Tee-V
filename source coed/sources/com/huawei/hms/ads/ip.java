package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.hms.ads.splash.SplashView;
import com.huawei.openalliance.ad.utils.d;
import java.util.concurrent.Callable;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ip extends fz implements jb {
    private Context B;
    private SplashView.SplashAdLoadListener C;
    private ec I;
    private com.huawei.openalliance.ad.inter.listeners.b Z;

    public ip(Context context, ka kaVar) {
        Code(kaVar);
        this.B = context.getApplicationContext();
        this.I = ec.Code(context);
    }

    private void F() {
        ex.I("SplashPresenter", "notifyNotSupport");
        com.huawei.openalliance.ad.inter.listeners.b bVar = this.Z;
        if (bVar != null) {
            bVar.Code(1001);
        }
        SplashView.SplashAdLoadListener splashAdLoadListener = this.C;
        if (splashAdLoadListener != null) {
            splashAdLoadListener.onAdFailedToLoad(ci.Code(1001));
        }
    }

    @Override // com.huawei.hms.ads.jb
    public boolean C() {
        return d.L(this.B);
    }

    @Override // com.huawei.hms.ads.jb
    public void Code() {
        ((ka) I()).Code(((Integer) com.huawei.openalliance.ad.utils.az.Code(new Callable<Integer>() { // from class: com.huawei.hms.ads.ip.1
            @Override // java.util.concurrent.Callable
            /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
            public Integer call() {
                return Integer.valueOf(ip.this.I.I());
            }
        }, 1)).intValue());
    }

    @Override // com.huawei.hms.ads.jb
    public void Code(SplashView.SplashAdLoadListener splashAdLoadListener) {
        this.C = splashAdLoadListener;
    }

    @Override // com.huawei.hms.ads.jb
    public void Code(com.huawei.openalliance.ad.inter.listeners.b bVar) {
        this.Z = bVar;
    }

    @Override // com.huawei.hms.ads.jb
    public void Code(String str, int i10) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("slotid", str);
            jSONObject.put("adType", i10);
            com.huawei.openalliance.ad.ipc.g.V(this.B).Code(com.huawei.openalliance.ad.ppskit.ez.aj, jSONObject.toString(), null, null);
        } catch (JSONException unused) {
            ex.I("SplashPresenter", "onSplashDismissForExsplash JSONException");
        }
    }

    @Override // com.huawei.hms.ads.jb
    public void S() {
        ex.Code("SplashPresenter", "notifyAdDismissed");
        com.huawei.openalliance.ad.inter.listeners.b bVar = this.Z;
        if (bVar != null) {
            bVar.V();
        }
        SplashView.SplashAdLoadListener splashAdLoadListener = this.C;
        if (splashAdLoadListener != null) {
            splashAdLoadListener.onAdDismissed();
        }
        com.huawei.openalliance.ad.utils.ba.V(this.B);
    }

    @Override // com.huawei.hms.ads.jb
    public boolean V() {
        if (com.huawei.openalliance.ad.utils.w.Code(this.B)) {
            return true;
        }
        F();
        S();
        return false;
    }
}
