package com.applovin.impl.mediation;

import android.app.Activity;
import com.applovin.mediation.adapter.MaxAdapter;
import com.applovin.mediation.adapter.parameters.MaxAdapterResponseParameters;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class q0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7594a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7595b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7596c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f7597d;

    public /* synthetic */ q0(Object obj, Object obj2, Object obj3, int i10) {
        this.f7594a = i10;
        this.f7595b = obj;
        this.f7596c = obj2;
        this.f7597d = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7594a) {
            case 0:
                ((h.c) this.f7595b).a((MaxAdapter.InitializationStatus) this.f7596c, (String) this.f7597d);
                break;
            default:
                ((h) this.f7595b).b((MaxAdapterResponseParameters) this.f7596c, (Activity) this.f7597d);
                break;
        }
    }
}
