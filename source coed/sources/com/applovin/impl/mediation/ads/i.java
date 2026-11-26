package com.applovin.impl.mediation.ads;

import android.webkit.WebView;
import com.applovin.impl.e3;
import com.applovin.impl.e5;
import com.applovin.impl.f5;
import com.applovin.impl.p8;
import com.applovin.impl.r5;
import com.applovin.impl.u4;
import com.applovin.mediation.MaxAd;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class i implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7320a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7321b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7322c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f7323d;

    public /* synthetic */ i(Object obj, Object obj2, Object obj3, int i10) {
        this.f7320a = i10;
        this.f7321b = obj;
        this.f7322c = obj2;
        this.f7323d = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7320a) {
            case 0:
                ((MaxFullscreenAdImpl.b) this.f7321b).a((e3) this.f7322c, (MaxAd) this.f7323d);
                break;
            case 1:
                p8.a((WebView) this.f7321b, (String) this.f7322c, (u4) this.f7323d);
                break;
            default:
                ((r5) this.f7321b).b((f5) this.f7322c, (e5.a) this.f7323d);
                break;
        }
    }
}
