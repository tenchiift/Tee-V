package androidx.appcompat.app;

import com.applovin.impl.mediation.ads.MaxFullscreenAdImpl;
import com.applovin.impl.p2;
import com.unity3d.ads.IUnityAdsLoadListener;
import com.unity3d.services.ads.UnityAdsImplementation;
import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class l implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1436a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1437b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f1438c;

    public /* synthetic */ l(int i10, Object obj, Object obj2) {
        this.f1436a = i10;
        this.f1437b = obj;
        this.f1438c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f1436a;
        Object obj = this.f1438c;
        Object obj2 = this.f1437b;
        switch (i10) {
            case 0:
                k.c cVar = (k.c) obj2;
                Runnable runnable = (Runnable) obj;
                cVar.getClass();
                try {
                    runnable.run();
                    return;
                } finally {
                    cVar.a();
                }
            case 1:
                ((MaxFullscreenAdImpl) obj2).a((Long) obj);
                return;
            case 2:
                ((p2) obj2).b((com.applovin.impl.sdk.ad.b) obj);
                return;
            case 3:
                UnityAdsImplementation.c((IUnityAdsLoadListener) obj2, (String) obj);
                return;
            case 4:
                e5.l lVar = ((e5.l.a) obj2).f22215b;
                int i11 = j0.f21513a;
                lVar.z((f5.e) obj);
                return;
            default:
                androidx.fragment.app.h hVar = (androidx.fragment.app.h) obj2;
                androidx.fragment.app.h.b bVar = (androidx.fragment.app.h.b) obj;
                if (hVar.f2880b.contains(bVar)) {
                    bVar.f2887a.a(hVar.f2879a, bVar.f2889c.G);
                    return;
                }
                return;
        }
    }
}
