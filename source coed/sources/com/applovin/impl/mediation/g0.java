package com.applovin.impl.mediation;

import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7483a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7484b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7485c;

    public /* synthetic */ g0(int i10, Object obj, Object obj2) {
        this.f7483a = i10;
        this.f7484b = obj;
        this.f7485c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7483a) {
            case 0:
                ((h.b) this.f7484b).i((Bundle) this.f7485c);
                break;
            default:
                ((h) this.f7484b).a((Runnable) this.f7485c);
                break;
        }
    }
}
