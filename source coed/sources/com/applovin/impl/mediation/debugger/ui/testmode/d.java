package com.applovin.impl.mediation.debugger.ui.testmode;

import android.app.Activity;
import android.view.View;
import androidx.fragment.app.FragmentActivity;
import com.applovin.mediation.nativeAds.MaxNativeAd;
import nh.u;
import oh.s2;
import sh.k3;
import sh.n2;
import sh.q1;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.StudioActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7424a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7425b;

    public /* synthetic */ d(Object obj, int i10) {
        this.f7424a = i10;
        this.f7425b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i10 = this.f7424a;
        Object obj = this.f7425b;
        switch (i10) {
            case 0:
                ((a) obj).c(view);
                break;
            case 1:
                ((MaxNativeAd) obj).performClick();
                break;
            case 2:
                int i11 = StudioActivity.u;
                ((StudioActivity) obj).x();
                break;
            case 3:
                s2 s2Var = (s2) obj;
                FragmentActivity fragmentActivityD = s2Var.d();
                if (fragmentActivityD != null) {
                    fragmentActivityD.setResult(-1);
                }
                FragmentActivity fragmentActivityD2 = s2Var.d();
                if (fragmentActivityD2 != null) {
                    fragmentActivityD2.finish();
                }
                break;
            case 4:
                u uVar = ((PlayerActivity) ((Activity) obj)).f33401o;
                if (uVar == null) {
                    uVar = null;
                }
                new q1(uVar).u(null);
                break;
            case 5:
                n2 n2Var = (n2) obj;
                if (n2Var.f33049h > 0) {
                    n2Var.f33049h = 0;
                    n2Var.o();
                }
                break;
            default:
                ((k3) obj).b(true);
                break;
        }
    }
}
