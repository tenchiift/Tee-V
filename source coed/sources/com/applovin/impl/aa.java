package com.applovin.impl;

import android.webkit.WebView;
import com.applovin.sdk.AppLovinAd;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class aa implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6098a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6099b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f6100c;

    public /* synthetic */ aa(int i10, Object obj, Object obj2) {
        this.f6098a = i10;
        this.f6099b = obj;
        this.f6100c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f6098a) {
            case 0:
                ((k2.b) this.f6099b).a((AppLovinAd) this.f6100c);
                break;
            case 1:
                ((n8) this.f6099b).c((String) this.f6100c);
                break;
            default:
                ((WebView) this.f6099b).evaluateJavascript((String) this.f6100c, null);
                break;
        }
    }
}
