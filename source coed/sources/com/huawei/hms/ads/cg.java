package com.huawei.hms.ads;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import com.huawei.hms.ads.uiengine.ISplashApi;
import com.huawei.openalliance.ad.beans.inner.AdEventReport;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes3.dex */
public class cg extends ISplashApi.b {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private fs f12705m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private AdContentData f12706n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private WeakReference<Context> f12707o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private Context f12708p;

    public cg(Context context, fs fsVar, AdContentData adContentData) {
        this.f12708p = context.getApplicationContext();
        this.f12707o = new WeakReference<>(context);
        this.f12705m = fsVar;
        this.f12706n = adContentData;
    }

    private int Code(int i10) {
        Integer numA = com.huawei.openalliance.ad.utils.w.a(this.f12708p);
        if (com.huawei.openalliance.ad.utils.w.I()) {
            return i10;
        }
        if (numA != null && numA.intValue() >= 30454100) {
            return i10;
        }
        ex.V("SplashProxy", "HMS version is low, interactMode is %s", Integer.valueOf(i10));
        if (i10 == 4) {
            i10 = 1;
        }
        if (i10 == 3) {
            return 2;
        }
        return i10;
    }

    private void Code(Bundle bundle) {
        boolean z10 = bundle.getBoolean(com.huawei.openalliance.ad.constant.bk.f.f13264l);
        AdEventReport adEventReportCode = jh.Code(this.f12706n);
        adEventReportCode.I(z10);
        com.huawei.openalliance.ad.ipc.g.V(this.f12708p).Code("rptSoundBtnEvent", com.huawei.openalliance.ad.utils.aa.V(adEventReportCode), null, null);
    }

    private void I(Bundle bundle) {
        jh.Code(this.f12708p, this.f12706n, "playEnd", Long.valueOf(bundle.getLong("startTime")), Long.valueOf(bundle.getLong("endTime")), Integer.valueOf((int) bundle.getLong(com.huawei.openalliance.ad.constant.bk.f.f13262i)), Integer.valueOf((int) bundle.getLong(com.huawei.openalliance.ad.constant.bk.f.j)));
    }

    private void V(Bundle bundle) {
        jh.Code(this.f12708p, this.f12706n, "playStart", (Long) null, (Long) null, (Integer) null, (Integer) null);
    }

    private void Z(Bundle bundle) {
        cz.Code(this.f12708p, bundle.getInt(com.huawei.openalliance.ad.constant.bk.f.f13265m), bundle.getString("reason"), this.f12706n);
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public boolean isDestroyed() {
        Context context = this.f12707o.get();
        if (context == null || !(context instanceof Activity)) {
            return false;
        }
        return ((Activity) context).isDestroyed();
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public boolean isFinishing() {
        Context context = this.f12707o.get();
        if (context == null || !(context instanceof Activity)) {
            return false;
        }
        return ((Activity) context).isFinishing();
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public void notifyAdDismissed() {
        fs fsVar = this.f12705m;
        if (fsVar != null) {
            fsVar.a();
        }
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public void notifyAdFailedToLoad(int i10) {
        fs fsVar = this.f12705m;
        if (fsVar != null) {
            fsVar.I(i10);
        }
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public String notifyAdLoaded() {
        fs fsVar = this.f12705m;
        if (fsVar == null) {
            return null;
        }
        fsVar.Code(this.f12706n);
        return null;
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public void onAdFailToDisplay() {
        fs fsVar = this.f12705m;
        if (fsVar != null) {
            fsVar.m();
        }
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public void onAdShowEnd(long j, int i10) {
        fs fsVar = this.f12705m;
        if (fsVar != null) {
            fsVar.Code(this.f12706n, j, i10);
        }
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public void onDisplayTimeUp() {
        fs fsVar = this.f12705m;
        if (fsVar != null) {
            fsVar.j();
        }
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public void onEasterEggPrepare() {
        jk.Code(this.f12708p).Code(this.f12706n);
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public void onFeedback(int i10) {
        ex.V("SplashProxy", "onFeedback");
        dj.Code(this.f12708p).Code();
        cz.Code(this.f12708p);
        Intent intent = new Intent();
        intent.setAction("com.huawei.hms.pps.action.PPS_SPLASH_FEEDBACK");
        intent.setPackage(com.huawei.openalliance.ad.utils.w.Z(this.f12708p));
        intent.putExtra("splash_clickable_type", Code(i10));
        if (!(this.f12708p instanceof Activity)) {
            intent.addFlags(268435456);
        }
        com.huawei.openalliance.ad.utils.bb.Code(this.f12708p, intent);
        fs fsVar = this.f12705m;
        if (fsVar != null) {
            fsVar.C();
        }
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public void onMaterialLoadFailed() {
        fs fsVar = this.f12705m;
        if (fsVar != null) {
            fsVar.Z(this.f12706n);
        }
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public void onMaterialLoaded() {
        fs fsVar = this.f12705m;
        if (fsVar != null) {
            fsVar.F();
        }
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public void onSkipAd(int i10, int i11) {
        fs fsVar = this.f12705m;
        if (fsVar != null) {
            fsVar.Code(i10, i11);
        }
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public void onStartEasterEggFailed(Bundle bundle) {
        jk.Code(this.f12708p).I(this.f12706n, bundle);
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public boolean onTouch(int i10, int i11, long j, String str, int i12) {
        ex.V("SplashProxy", "onTouch");
        fs fsVar = this.f12705m;
        if (fsVar != null) {
            return fsVar.Code(i10, i11, this.f12706n, Long.valueOf(j), (MaterialClickInfo) com.huawei.openalliance.ad.utils.aa.V(str, MaterialClickInfo.class, new Class[0]), i12);
        }
        return false;
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public boolean processWhyEventUnified() {
        return com.huawei.openalliance.ad.utils.w.Code(this.f12708p, this.f12706n);
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public void removeExSplashBlock() {
        com.huawei.openalliance.ad.utils.ba.V(this.f12708p);
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public void reportEvents(String str, Bundle bundle) {
        if (com.huawei.openalliance.ad.utils.ax.Code(str)) {
            return;
        }
        str.getClass();
        switch (str) {
            case "playStart":
                V(bundle);
                break;
            case "rptImageLoadFailedEvent":
                Z(bundle);
                break;
            case "playEnd":
                I(bundle);
                break;
            case "rptSoundBtnEvent":
                Code(bundle);
                break;
        }
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public void reportShowStartEvent() {
        fs fsVar = this.f12705m;
        if (fsVar != null) {
            fsVar.L();
        }
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public void toShowSpare(int i10) {
        fs fsVar = this.f12705m;
        if (fsVar != null) {
            fsVar.V(i10);
        }
    }

    @Override // com.huawei.hms.ads.uiengine.ISplashApi
    public void updatePhyShowStart(long j) {
        fs fsVar = this.f12705m;
        if (fsVar != null) {
            fsVar.Code(j);
        }
    }
}
