package com.applovin.impl;

import android.os.HandlerThread;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import com.unity3d.services.banners.view.ScarBannerContainer;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class ia implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6909a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6910b;

    public /* synthetic */ ia(Object obj, int i10) {
        this.f6909a = i10;
        this.f6910b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f6909a) {
            case 0:
                ((n4) this.f6910b).m();
                break;
            case 1:
                ((com.applovin.impl.sdk.e) this.f6910b).d();
                break;
            case 2:
                ((com.applovin.impl.sdk.m) this.f6910b).W();
                break;
            case 3:
                ScarBannerContainer.lambda$destroy$0((ScarBannerContainer) this.f6910b);
                break;
            case 4:
                View view = (View) this.f6910b;
                ((InputMethodManager) j0.a.e(view.getContext(), InputMethodManager.class)).showSoftInput(view, 1);
                break;
            case 5:
                com.google.android.exoplayer2.drm.b.d dVar = (com.google.android.exoplayer2.drm.b.d) this.f6910b;
                if (!dVar.f9522c) {
                    com.google.android.exoplayer2.drm.c cVar = dVar.f9521b;
                    if (cVar != null) {
                        cVar.b(dVar.f9520a);
                    }
                    com.google.android.exoplayer2.drm.b.this.f9510n.remove(dVar);
                    dVar.f9522c = true;
                    break;
                }
                break;
            default:
                ((HandlerThread) this.f6910b).quit();
                break;
        }
    }
}
