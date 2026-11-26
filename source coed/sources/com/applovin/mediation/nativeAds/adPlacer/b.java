package com.applovin.mediation.nativeAds.adPlacer;

import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import java.util.Collection;
import mh.p;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f9329a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f9330b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f9331c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f9332d;

    public /* synthetic */ b(int i10, int i11, Object obj, Object obj2) {
        this.f9329a = i11;
        this.f9331c = obj;
        this.f9330b = i10;
        this.f9332d = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        DpadRecyclerView dpadRecyclerView;
        switch (this.f9329a) {
            case 0:
                ((MaxAdPlacer) this.f9331c).a(this.f9330b, (Collection) this.f9332d);
                break;
            default:
                p pVar = (p) this.f9331c;
                pc.a aVar = (pc.a) this.f9332d;
                if (pVar.f28489k.hasFocus() && (dpadRecyclerView = pVar.j) != null && dpadRecyclerView.getSelectedPosition() == this.f9330b) {
                    aVar.invoke();
                    break;
                }
                break;
        }
    }
}
