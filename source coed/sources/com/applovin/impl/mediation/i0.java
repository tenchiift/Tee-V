package com.applovin.impl.mediation;

import android.app.Activity;
import android.os.Bundle;
import com.applovin.impl.e3;
import com.applovin.mediation.MaxReward;
import com.applovin.mediation.adapter.MaxAdapter;
import com.applovin.mediation.adapter.parameters.MaxAdapterInitializationParameters;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class i0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7522a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7523b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7524c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f7525d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f7526e;

    public /* synthetic */ i0(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f7522a = i10;
        this.f7523b = obj;
        this.f7524c = obj2;
        this.f7525d = obj3;
        this.f7526e = obj4;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7522a) {
            case 0:
                ((h.b) this.f7523b).a((e3) this.f7524c, (MaxReward) this.f7525d, (Bundle) this.f7526e);
                break;
            default:
                ((h) this.f7523b).a((MaxAdapter.OnCompletionListener) this.f7524c, (MaxAdapterInitializationParameters) this.f7525d, (Activity) this.f7526e);
                break;
        }
    }
}
