package com.applovin.impl;

import android.app.Activity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;

/* JADX INFO: loaded from: classes.dex */
abstract class x1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final com.applovin.impl.sdk.l f8865a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final Activity f8866b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final com.applovin.impl.sdk.ad.b f8867c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final ViewGroup f8868d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    final FrameLayout.LayoutParams f8869e;

    public x1(com.applovin.impl.sdk.ad.b bVar, Activity activity, com.applovin.impl.sdk.l lVar) {
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1, 17);
        this.f8869e = layoutParams;
        this.f8867c = bVar;
        this.f8865a = lVar;
        this.f8866b = activity;
        FrameLayout frameLayout = new FrameLayout(activity);
        this.f8868d = frameLayout;
        frameLayout.setBackgroundColor(-16777216);
        frameLayout.setLayoutParams(layoutParams);
    }

    public void a(View view) {
        this.f8868d.removeView(view);
    }

    public void a(com.applovin.impl.adview.g gVar) {
        if (gVar == null || gVar.getParent() != null) {
            return;
        }
        a(this.f8867c.o(), (this.f8867c.v0() ? 3 : 5) | 48, gVar);
    }

    public void a(com.applovin.impl.sdk.ad.b.d dVar, int i10, com.applovin.impl.adview.g gVar) {
        gVar.a(dVar.f8229a, dVar.f8233e, dVar.f8232d, i10);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(gVar.getLayoutParams());
        int i11 = dVar.f8231c;
        layoutParams.setMargins(i11, dVar.f8230b, i11, 0);
        layoutParams.gravity = i10;
        this.f8868d.addView(gVar, layoutParams);
    }
}
