package com.applovin.impl;

import android.view.View;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class za implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f9236a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f9237b;

    public /* synthetic */ za(Object obj, int i10) {
        this.f9236a = i10;
        this.f9237b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i10 = this.f9236a;
        Object obj = this.f9237b;
        switch (i10) {
            case 0:
                ((r) obj).b(view);
                break;
            case 1:
                ((com.google.android.material.textfield.p) obj).t();
                break;
            case 2:
                nh.l lVar = ((sh.i0) obj).f32898a.f29189a.H;
                if (lVar == null) {
                    lVar = null;
                }
                lVar.e(kg.e3.C, null);
                break;
            case 3:
                ((sh.r2) obj).c("all", false);
                break;
            default:
                th.m mVar = (th.m) obj;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                    boolean z10 = vh.m1.f35931a;
                    a3.c.e(R.string.feature_requires_premium, mVar.f34517a, null);
                } else {
                    mVar.a();
                }
                break;
        }
    }
}
