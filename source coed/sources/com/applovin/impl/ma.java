package com.applovin.impl;

import android.webkit.WebView;
import com.applovin.sdk.AppLovinAd;
import com.applovin.sdk.AppLovinAdClickListener;
import com.applovin.sdk.AppLovinSdk;
import com.unity3d.services.store.core.api.Store;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class ma implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7155a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7156b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7157c;

    public /* synthetic */ ma(int i10, Object obj, Object obj2) {
        this.f7155a = i10;
        this.f7156b = obj;
        this.f7157c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7155a) {
            case 0:
                ((n8) this.f7156b).b((WebView) this.f7157c);
                break;
            case 1:
                ((com.applovin.impl.sdk.l) this.f7156b).b((AppLovinSdk.SdkInitializationListener) this.f7157c);
                break;
            case 2:
                v2.b((AppLovinAdClickListener) this.f7156b, (AppLovinAd) this.f7157c);
                break;
            case 3:
                mf.e eVar = (mf.e) this.f7156b;
                mf.c cVar = (mf.c) this.f7157c;
                androidx.lifecycle.s sVar = eVar.f28299f;
                androidx.lifecycle.s.v(Collections.singletonList(cVar));
                break;
            default:
                Store.lambda$isFeatureSupported$0((Integer) this.f7156b, (String) this.f7157c);
                break;
        }
    }
}
