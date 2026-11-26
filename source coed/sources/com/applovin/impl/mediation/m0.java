package com.applovin.impl.mediation;

import android.app.Activity;
import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class m0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7564a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7565b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7566c;

    public /* synthetic */ m0(int i10, Object obj, Object obj2) {
        this.f7564a = i10;
        this.f7565b = obj;
        this.f7566c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7564a) {
            case 0:
                ((h.b) this.f7565b).d((Bundle) this.f7566c);
                break;
            default:
                ((h) this.f7565b).c((Activity) this.f7566c);
                break;
        }
    }
}
