package com.applovin.impl.mediation.debugger.ui.testmode;

import android.app.Activity;
import android.view.View;
import androidx.fragment.app.FragmentActivity;
import nh.u;
import oh.s2;
import sh.e0;
import sh.q1;
import sh.w4;
import studio.scillarium.ottnavigator.PlayerActivity;
import vh.m1;
import xa.k;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7420a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7421b;

    public /* synthetic */ b(Object obj, int i10) {
        this.f7420a = i10;
        this.f7421b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i10 = this.f7420a;
        Object obj = this.f7421b;
        switch (i10) {
            case 0:
                ((a) obj).a(view);
                break;
            case 1:
                boolean z10 = m1.f35931a;
                FragmentActivity fragmentActivityK = ((s2) obj).K();
                ah.a.f(136051679035392L, k.f36809a);
                m1.A(fragmentActivityK);
                break;
            case 2:
                u uVar = ((PlayerActivity) ((Activity) obj)).f33401o;
                if (uVar == null) {
                    uVar = null;
                }
                new q1(uVar).E(null);
                break;
            default:
                w4 w4Var = ((e0) obj).f32751b;
                (w4Var != null ? w4Var : null).dismiss();
                break;
        }
    }
}
