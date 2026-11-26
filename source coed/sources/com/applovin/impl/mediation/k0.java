package com.applovin.impl.mediation;

import android.app.Activity;
import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class k0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7544a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7545b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7546c;

    public /* synthetic */ k0(int i10, Object obj, Object obj2) {
        this.f7544a = i10;
        this.f7545b = obj;
        this.f7546c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7544a) {
            case 0:
                ((h.b) this.f7545b).g((Bundle) this.f7546c);
                break;
            default:
                ((h) this.f7545b).a((Activity) this.f7546c);
                break;
        }
    }
}
