package com.applovin.impl.mediation.debugger.ui.testmode;

import android.app.Dialog;
import android.view.View;
import java.util.ArrayList;
import kg.v0;
import nh.u;
import sh.k3;
import sh.n2;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7426a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7427b;

    public /* synthetic */ e(Object obj, int i10) {
        this.f7426a = i10;
        this.f7427b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.f7426a) {
            case 0:
                ((a) this.f7427b).d(view);
                break;
            case 1:
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) this.f7427b;
                if (cVar.f33471a0 != null) {
                    v0.h(cVar.K());
                }
                break;
            case 2:
                u uVar = ((PlayerLayerOverlayView) this.f7427b).j;
                PlayerActivity playerActivity = (uVar == null ? null : uVar).f29189a;
                if (uVar == null) {
                    uVar = null;
                }
                playerActivity.w(!uVar.f29205r);
                break;
            case 3:
                ((Dialog) this.f7427b).dismiss();
                break;
            case 4:
                n2 n2Var = (n2) this.f7427b;
                int i10 = n2Var.f33049h;
                ArrayList<Object> arrayList = n2Var.f33046e;
                if (i10 < arrayList.size()) {
                    n2Var.f33049h = arrayList.size();
                    n2Var.o();
                }
                break;
            default:
                ((k3) this.f7427b).b(false);
                break;
        }
    }
}
