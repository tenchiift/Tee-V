package com.applovin.impl.adview;

import android.webkit.WebView;
import androidx.activity.ComponentActivity;
import com.applovin.impl.j0;
import com.applovin.impl.mediation.ads.MaxFullscreenAdImpl;
import com.google.android.material.sidesheet.SideSheetBehavior;
import com.unity3d.ads.core.domain.InternalLoadListener;
import com.unity3d.services.ads.UnityAdsImplementation;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class n implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6213a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6214b;

    public /* synthetic */ n(Object obj, int i10) {
        this.f6213a = i10;
        this.f6214b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f6213a) {
            case 0:
                ((WebView) this.f6214b).setVisibility(0);
                break;
            case 1:
                ((j0) this.f6214b).e();
                break;
            case 2:
                ((MaxFullscreenAdImpl) this.f6214b).d();
                break;
            case 3:
                ((com.applovin.impl.mediation.h) this.f6214b).l();
                break;
            case 4:
                UnityAdsImplementation.b((InternalLoadListener) this.f6214b);
                break;
            case 5:
                ((ComponentActivity) this.f6214b).invalidateMenu();
                break;
            default:
                SideSheetBehavior.b bVar = (SideSheetBehavior.b) this.f6214b;
                bVar.f11958b = false;
                SideSheetBehavior sideSheetBehavior = bVar.f11960d;
                z0.c cVar = sideSheetBehavior.f11943i;
                if (cVar != null && cVar.g()) {
                    bVar.a(bVar.f11957a);
                } else if (sideSheetBehavior.f11942h == 2) {
                    sideSheetBehavior.s(bVar.f11957a);
                }
                break;
        }
    }
}
