package com.applovin.impl.mediation.debugger.ui.testmode;

import android.app.Activity;
import android.view.View;
import nh.u;
import sh.c4;
import sh.n2;
import sh.q1;
import sh.r2;
import sh.w4;
import studio.scillarium.ottnavigator.PlayerActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7422a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7423b;

    public /* synthetic */ c(Object obj, int i10) {
        this.f7422a = i10;
        this.f7423b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.f7422a) {
            case 0:
                ((a) this.f7423b).b(view);
                break;
            case 1:
                u uVar = ((PlayerActivity) ((Activity) this.f7423b)).f33401o;
                if (uVar == null) {
                    uVar = null;
                }
                new q1(uVar).D(null);
                break;
            case 2:
                w4 w4Var = ((q1) this.f7423b).f32751b;
                if (w4Var == null) {
                    w4Var = null;
                }
                w4Var.dismiss();
                break;
            case 3:
                n2 n2Var = (n2) this.f7423b;
                int i10 = n2Var.f33049h;
                if (i10 > 0) {
                    n2Var.f33049h = i10 - 1;
                    n2Var.o();
                }
                break;
            case 4:
                ((r2) this.f7423b).f33221g.dismiss();
                break;
            default:
                w4 w4Var2 = ((c4) this.f7423b).f32751b;
                if (w4Var2 == null) {
                    w4Var2 = null;
                }
                w4Var2.dismiss();
                break;
        }
    }
}
