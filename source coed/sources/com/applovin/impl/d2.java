package com.applovin.impl;

import android.app.Activity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.ProgressBar;
import com.applovin.adview.AppLovinAdView;
import com.applovin.sdk.AppLovinSdkUtils;

/* JADX INFO: loaded from: classes.dex */
public class d2 extends x1 {
    public d2(com.applovin.impl.sdk.ad.b bVar, Activity activity, com.applovin.impl.sdk.l lVar) {
        super(bVar, activity, lVar);
    }

    @Override // com.applovin.impl.x1
    public /* bridge */ /* synthetic */ void a(View view) {
        super.a(view);
    }

    public void a(ImageView imageView, com.applovin.impl.adview.g gVar, a aVar, ProgressBar progressBar, k0 k0Var, View view, View view2, AppLovinAdView appLovinAdView, com.applovin.impl.adview.k kVar, ImageView imageView2, ViewGroup viewGroup) {
        int i10;
        FrameLayout.LayoutParams layoutParams;
        if (this.f8867c.k0() == com.applovin.impl.sdk.ad.b.e.TOP) {
            layoutParams = new FrameLayout.LayoutParams(-1, -2, 48);
            i10 = 5;
        } else {
            if (this.f8867c.k0() == com.applovin.impl.sdk.ad.b.e.BOTTOM) {
                layoutParams = new FrameLayout.LayoutParams(-1, -2, 80);
            } else if (this.f8867c.k0() == com.applovin.impl.sdk.ad.b.e.LEFT) {
                layoutParams = new FrameLayout.LayoutParams(-2, -1, 3);
            } else if (this.f8867c.k0() == com.applovin.impl.sdk.ad.b.e.RIGHT) {
                i10 = 5;
                layoutParams = new FrameLayout.LayoutParams(-2, -1, 5);
            } else {
                i10 = 5;
                layoutParams = this.f8869e;
            }
            i10 = 5;
        }
        appLovinAdView.setLayoutParams(this.f8869e);
        this.f8868d.addView(appLovinAdView);
        view2.setLayoutParams(this.f8869e);
        this.f8868d.addView(view2);
        view.setLayoutParams(layoutParams);
        this.f8868d.addView(view);
        if (gVar != null) {
            if (this.f8867c.B0()) {
                i10 = 3;
            }
            a(this.f8867c.o(), i10 | 48, gVar);
        }
        if (imageView != null) {
            int iDpToPx = AppLovinSdkUtils.dpToPx(this.f8866b, ((Integer) this.f8865a.a(z4.f9059i2)).intValue());
            FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(iDpToPx, iDpToPx, ((Integer) this.f8865a.a(z4.f9076k2)).intValue());
            int iDpToPx2 = AppLovinSdkUtils.dpToPx(this.f8866b, ((Integer) this.f8865a.a(z4.f9067j2)).intValue());
            layoutParams2.setMargins(iDpToPx2, iDpToPx2, iDpToPx2, iDpToPx2);
            this.f8868d.addView(imageView, layoutParams2);
        }
        if (aVar != null) {
            this.f8868d.addView(aVar, this.f8869e);
        }
        if (k0Var != null) {
            int iDpToPx3 = AppLovinSdkUtils.dpToPx(this.f8866b, ((Integer) this.f8865a.a(z4.V1)).intValue());
            FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(iDpToPx3, iDpToPx3, ((Integer) this.f8865a.a(z4.U1)).intValue());
            int iDpToPx4 = AppLovinSdkUtils.dpToPx(this.f8866b, ((Integer) this.f8865a.a(z4.T1)).intValue());
            layoutParams3.setMargins(iDpToPx4, iDpToPx4, iDpToPx4, iDpToPx4);
            this.f8868d.addView(k0Var, layoutParams3);
        }
        if (progressBar != null) {
            FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams(-1, 20, 80);
            layoutParams4.setMargins(0, 0, 0, ((Integer) this.f8865a.a(z4.f9103n2)).intValue());
            this.f8868d.addView(progressBar, layoutParams4);
        }
        if (imageView2 != null) {
            r7 r7Var = (r7) this.f8867c;
            if (r7Var.r1()) {
                int iDpToPx5 = AppLovinSdkUtils.dpToPx(this.f8866b, r7Var.l1().g());
                int iDpToPx6 = AppLovinSdkUtils.dpToPx(this.f8866b, r7Var.l1().d());
                int iDpToPx7 = AppLovinSdkUtils.dpToPx(this.f8866b, ((Integer) this.f8865a.a(z4.f9008c5)).intValue());
                FrameLayout.LayoutParams layoutParams5 = new FrameLayout.LayoutParams(iDpToPx5, iDpToPx6, 83);
                layoutParams5.setMargins(iDpToPx7, iDpToPx7, iDpToPx7, iDpToPx7);
                this.f8868d.addView(imageView2, layoutParams5);
            }
        }
        if (kVar != null) {
            this.f8868d.addView(kVar, this.f8869e);
        }
        if (viewGroup != null) {
            viewGroup.addView(this.f8868d);
        } else {
            this.f8866b.setContentView(this.f8868d);
        }
    }

    @Override // com.applovin.impl.x1
    public /* bridge */ /* synthetic */ void a(com.applovin.impl.adview.g gVar) {
        super.a(gVar);
    }

    public void a(com.applovin.impl.adview.g gVar, com.applovin.impl.adview.k kVar, View view, ProgressBar progressBar) {
        if (view != null) {
            view.setVisibility(0);
        }
        if (((Boolean) this.f8865a.a(z4.Z6)).booleanValue()) {
            s.b(this.f8868d, view);
        } else {
            s.a(this.f8868d, view);
        }
        if (gVar != null) {
            a(this.f8867c.o(), (this.f8867c.v0() ? 3 : 5) | 48, gVar);
        }
        if (progressBar != null) {
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, 20, ((Boolean) this.f8865a.a(z4.f9163u2)).booleanValue() ? 80 : 48);
            layoutParams.setMargins(0, 0, 0, ((Integer) this.f8865a.a(z4.f9172v2)).intValue());
            this.f8868d.addView(progressBar, layoutParams);
        }
        if (kVar != null) {
            this.f8868d.addView(kVar, this.f8869e);
        }
    }
}
