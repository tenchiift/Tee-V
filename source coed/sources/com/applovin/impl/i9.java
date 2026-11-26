package com.applovin.impl;

import android.app.Activity;
import android.net.Uri;
import com.applovin.impl.sdk.EventServiceImpl;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAdImpl;
import java.io.File;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class i9 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6904a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6905b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f6906c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f6907d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f6908e;

    public /* synthetic */ i9(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f6904a = i10;
        this.f6905b = obj;
        this.f6906c = obj2;
        this.f6907d = obj3;
        this.f6908e = obj4;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f6904a) {
            case 0:
                ((g1) this.f6905b).a((AppLovinNativeAdImpl) this.f6906c, (Activity) this.f6907d, (Uri) this.f6908e);
                break;
            case 1:
                ((EventServiceImpl) this.f6905b).b((String) this.f6906c, (Map) this.f6907d, (Map) this.f6908e);
                break;
            default:
                ((com.applovin.impl.sdk.d) this.f6905b).a((File) this.f6906c, (com.applovin.impl.sdk.d.c) this.f6907d, (com.applovin.impl.sdk.d.a) this.f6908e);
                break;
        }
    }
}
