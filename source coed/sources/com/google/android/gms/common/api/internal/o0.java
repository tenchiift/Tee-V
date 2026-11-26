package com.google.android.gms.common.api.internal;

import com.google.android.gms.common.ConnectionResult;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.opendevice.open.PpsAdActivity;

/* JADX INFO: loaded from: classes.dex */
public final class o0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f10769a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f10770b;

    public /* synthetic */ o0(Object obj, int i10) {
        this.f10769a = i10;
        this.f10770b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f10769a) {
            case 0:
                ((q0) this.f10770b).f10784g.b(new ConnectionResult(4));
                break;
            default:
                PpsAdActivity ppsAdActivity = (PpsAdActivity) this.f10770b;
                lw.b("InjectableBaseWebActivity", "inject portraitInfo.");
                ppsAdActivity.Z.loadUrl("javascript:var __injectJs;if(window.ContentInjectJs){__injectJs = window.ContentInjectJs;} else {var iframe = document.getElementById(\"policyFrame\");if(iframe && iframe.contentWindow.ContentInjectJs){__injectJs = iframe.contentWindow.ContentInjectJs;}}if(__injectJs) {__injectJs.injectContent(JSON.stringify(" + ((String) null) + "));}");
                break;
        }
    }
}
