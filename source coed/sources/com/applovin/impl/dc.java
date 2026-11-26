package com.applovin.impl;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class dc implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6488a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6489b;

    public /* synthetic */ dc(Object obj, int i10) {
        this.f6488a = i10;
        this.f6489b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.f6488a) {
            case 0:
                ((y1) this.f6489b).a(view);
                break;
            default:
                sh.b0 b0Var = (sh.b0) this.f6489b;
                b0Var.f32703b -= b0Var.f32705d;
                b0Var.d();
                break;
        }
    }
}
