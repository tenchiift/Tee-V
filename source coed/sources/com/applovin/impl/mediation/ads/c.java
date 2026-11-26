package com.applovin.impl.mediation.ads;

import com.applovin.impl.d3;
import com.applovin.impl.e3;
import com.applovin.impl.v2;
import com.applovin.sdk.AppLovinAd;
import com.applovin.sdk.AppLovinAdDisplayListener;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7299a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7300b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7301c;

    public /* synthetic */ c(int i10, Object obj, Object obj2) {
        this.f7299a = i10;
        this.f7300b = obj;
        this.f7301c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7299a) {
            case 0:
                ((MaxAdViewImpl) this.f7300b).a((d3) this.f7301c);
                break;
            case 1:
                ((com.applovin.impl.mediation.b) this.f7300b).c((e3) this.f7301c);
                break;
            case 2:
                v2.c((AppLovinAdDisplayListener) this.f7300b, (AppLovinAd) this.f7301c);
                break;
            default:
                hb.a aVar = (hb.a) this.f7300b;
                DpadRecyclerView dpadRecyclerView = (DpadRecyclerView) this.f7301c;
                if (aVar.f23940q.f21667e) {
                    dpadRecyclerView.requestLayout();
                }
                dpadRecyclerView.v0();
                break;
        }
    }
}
