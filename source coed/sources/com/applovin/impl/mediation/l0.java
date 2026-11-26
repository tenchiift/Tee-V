package com.applovin.impl.mediation;

import android.app.Activity;
import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class l0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7554a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7555b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7556c;

    public /* synthetic */ l0(int i10, Object obj, Object obj2) {
        this.f7554a = i10;
        this.f7555b = obj;
        this.f7556c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7554a) {
            case 0:
                ((h.b) this.f7555b).h((Bundle) this.f7556c);
                break;
            default:
                ((h) this.f7555b).b((Activity) this.f7556c);
                break;
        }
    }
}
