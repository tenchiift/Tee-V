package mb;

import android.content.Context;
import com.unity3d.scar.adapter.common.h;
import com.unity3d.services.ads.gmascar.handlers.ScarBannerAdHandler;
import com.unity3d.services.ads.gmascar.handlers.ScarInterstitialAdHandler;
import com.unity3d.services.ads.gmascar.handlers.ScarRewardedAdHandler;
import com.unity3d.services.banners.BannerView;
import kb.c;
import ob.d;
import ob.e;
import ob.f;
import ob.g;

/* JADX INFO: loaded from: classes3.dex */
public final class a extends h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public nb.a f28270e;

    /* JADX INFO: renamed from: mb.a$a, reason: collision with other inner class name */
    public class RunnableC0278a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ d f28271a;

        /* JADX INFO: renamed from: mb.a$a$a, reason: collision with other inner class name */
        public class C0279a implements kb.b {
        }

        public RunnableC0278a(d dVar) {
            this.f28271a = dVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            this.f28271a.a(new C0279a());
        }
    }

    public class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ f f28272a;

        /* JADX INFO: renamed from: mb.a$b$a, reason: collision with other inner class name */
        public class C0280a implements kb.b {
        }

        public b(f fVar) {
            this.f28272a = fVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            this.f28272a.a(new C0280a());
        }
    }

    @Override // com.unity3d.scar.adapter.common.e
    public final void a(Context context, c cVar, ScarInterstitialAdHandler scarInterstitialAdHandler) {
        d dVar = new d(context, cVar, this.f28270e, this.f21206d, 0);
        dVar.f29801f = new e();
        cc.f.j(new RunnableC0278a(dVar));
    }

    @Override // com.unity3d.scar.adapter.common.e
    public final void b(Context context, BannerView bannerView, c cVar, int i10, int i11, ScarBannerAdHandler scarBannerAdHandler) {
        cc.f.j(new mb.b(new ob.b(context, bannerView, this.f28270e, cVar, i10, i11, this.f21206d)));
    }

    @Override // com.unity3d.scar.adapter.common.e
    public final void c(Context context, c cVar, ScarRewardedAdHandler scarRewardedAdHandler) {
        f fVar = new f(context, cVar, this.f28270e, this.f21206d, 0);
        fVar.f29801f = new g();
        cc.f.j(new b(fVar));
    }
}
