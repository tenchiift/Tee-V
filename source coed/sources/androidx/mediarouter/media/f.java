package androidx.mediarouter.media;

import android.content.Context;
import com.applovin.impl.r3;
import com.unity3d.ads.IUnityAdsTokenListener;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3422a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f3423b;

    public /* synthetic */ f(Object obj, int i10) {
        this.f3422a = i10;
        this.f3423b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f3422a) {
            case 0:
                ((e.c) this.f3423b).f3415n = -1;
                break;
            case 1:
                ((com.applovin.impl.j0) this.f3423b).f();
                break;
            case 2:
                ((r3) this.f3423b).h();
                break;
            case 3:
                com.google.android.material.textfield.p pVar = (com.google.android.material.textfield.p) this.f3423b;
                boolean zIsPopupShowing = pVar.f12222h.isPopupShowing();
                pVar.s(zIsPopupShowing);
                pVar.f12226m = zIsPopupShowing;
                break;
            case 4:
                ((IUnityAdsTokenListener) this.f3423b).onUnityAdsTokenReady(null);
                break;
            default:
                new ThreadPoolExecutor(0, 1, 0L, TimeUnit.MILLISECONDS, new LinkedBlockingQueue()).execute(new com.applovin.impl.adview.p((Context) this.f3423b, 5));
                break;
        }
    }
}
