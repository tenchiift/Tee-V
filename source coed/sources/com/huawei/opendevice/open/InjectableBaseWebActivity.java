package com.huawei.opendevice.open;

import android.os.Bundle;
import android.webkit.WebView;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public abstract class InjectableBaseWebActivity extends BaseWebActivity implements a.InterfaceC0186a {

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public boolean f20856l0 = false;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public boolean f20857m0 = false;

    @Override // com.huawei.opendevice.open.a.InterfaceC0186a
    public void P() {
        lw.b("InjectableBaseWebActivity", "onScriptLoaded.");
        this.f20856l0 = true;
    }

    public boolean i() {
        return true;
    }

    @Override // com.huawei.opendevice.open.BaseWebActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        WebView webView;
        super.onCreate(bundle);
        if (!i() || (webView = this.Z) == null) {
            return;
        }
        a aVar = new a();
        aVar.f20904a = this;
        webView.addJavascriptInterface(aVar, aw.dk);
    }
}
