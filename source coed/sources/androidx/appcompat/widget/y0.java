package androidx.appcompat.widget;

import android.os.Process;
import com.applovin.impl.c2;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAdImpl;
import com.applovin.impl.u2;
import com.applovin.impl.z1;
import com.unity3d.services.ads.operation.load.LoadModuleDecoratorTimeout;
import com.unity3d.services.ads.operation.load.LoadOperationState;
import java.util.concurrent.CopyOnWriteArraySet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class y0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2177a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f2178b;

    public /* synthetic */ y0(Object obj, int i10) {
        this.f2177a = i10;
        this.f2178b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f2177a;
        Object obj = this.f2178b;
        switch (i10) {
            case 0:
                ((z0) obj).a();
                return;
            case 1:
                ((com.applovin.impl.adview.a) obj).s();
                return;
            case 2:
                ((c2) obj).H();
                return;
            case 3:
                ((AppLovinNativeAdImpl) obj).lambda$unregisterViewsForInteraction$0();
                return;
            case 4:
                ((u2) obj).notifyDataSetChanged();
                return;
            case 5:
                ((z1) obj).I();
                return;
            case 6:
                LoadModuleDecoratorTimeout.lambda$onOperationTimeout$0((LoadOperationState) obj);
                return;
            case 7:
                d7.o<d5.b> oVar = ((d5.a) obj).f21431e;
                CopyOnWriteArraySet<d7.o.c<d5.b>> copyOnWriteArraySet = oVar.f21536d;
                for (d7.o.c<d5.b> cVar : copyOnWriteArraySet) {
                    d7.o.b<d5.b> bVar = oVar.f21535c;
                    cVar.f21543d = true;
                    if (cVar.f21542c) {
                        bVar.a(cVar.f21540a, cVar.f21541b.b());
                    }
                }
                copyOnWriteArraySet.clear();
                oVar.f21539g = true;
                return;
            default:
                ExecutorService executorService = (ExecutorService) obj;
                if (executorService != null) {
                    executorService.shutdown();
                    try {
                        if (!executorService.awaitTermination(2L, TimeUnit.SECONDS)) {
                            cc.n nVar = ag.g0.f588c;
                            executorService.shutdownNow();
                        }
                        cc.r rVar = cc.r.f5602a;
                    } catch (InterruptedException unused) {
                        executorService.shutdownNow();
                    }
                    break;
                }
                try {
                    Thread.sleep(500L);
                    break;
                } catch (InterruptedException unused2) {
                }
                cc.n nVar2 = ag.g0.f588c;
                Process.killProcess(Process.myPid());
                System.exit(0);
                throw new RuntimeException(ah.a.f(20216411062272L, xa.k.f36809a));
        }
    }
}
