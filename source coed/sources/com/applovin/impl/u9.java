package com.applovin.impl;

import com.applovin.impl.mediation.MaxErrorImpl;
import com.applovin.impl.mediation.ads.MaxFullscreenAdImpl;
import com.unity3d.services.ads.operation.show.ShowOperationState;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class u9 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8721a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8722b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f8723c;

    public /* synthetic */ u9(int i10, Object obj, Object obj2) {
        this.f8721a = i10;
        this.f8722b = obj;
        this.f8723c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f8721a) {
            case 0:
                ((h6) this.f8722b).b((MaxErrorImpl) this.f8723c);
                break;
            case 1:
                ((MaxFullscreenAdImpl) this.f8722b).a((e3) this.f8723c);
                break;
            case 2:
                ((u4) this.f8722b).a((u4.b) this.f8723c);
                break;
            case 3:
                v2.b((n2) this.f8722b, (String) this.f8723c);
                break;
            default:
                ShowOperationState.b((ShowOperationState) this.f8722b, (String) this.f8723c);
                break;
        }
    }
}
