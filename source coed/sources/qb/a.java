package qb;

import android.content.Context;
import cc.f;
import com.unity3d.scar.adapter.common.h;
import com.unity3d.services.ads.gmascar.handlers.ScarBannerAdHandler;
import com.unity3d.services.ads.gmascar.handlers.ScarInterstitialAdHandler;
import com.unity3d.services.ads.gmascar.handlers.ScarRewardedAdHandler;
import com.unity3d.services.banners.BannerView;
import e8.g;
import sb.c;
import sb.d;
import sb.e;

/* JADX INFO: loaded from: classes3.dex */
public final class a extends h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public rb.a f31625e;

    /* JADX INFO: renamed from: qb.a$a, reason: collision with other inner class name */
    public class RunnableC0315a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ c f31626a;

        /* JADX INFO: renamed from: qb.a$a$a, reason: collision with other inner class name */
        public class C0316a implements kb.b {
        }

        public RunnableC0315a(c cVar) {
            this.f31626a = cVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            this.f31626a.a(new C0316a());
        }
    }

    public class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ e f31627a;

        /* JADX INFO: renamed from: qb.a$b$a, reason: collision with other inner class name */
        public class C0317a implements kb.b {
        }

        public b(e eVar) {
            this.f31627a = eVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            this.f31627a.a(new C0317a());
        }
    }

    @Override // com.unity3d.scar.adapter.common.e
    public final void a(Context context, kb.c cVar, ScarInterstitialAdHandler scarInterstitialAdHandler) {
        c cVar2 = new c(context, cVar, this.f31625e, this.f21206d, 1);
        cVar2.f29801f = new d();
        f.j(new RunnableC0315a(cVar2));
    }

    @Override // com.unity3d.scar.adapter.common.e
    public final void b(Context context, BannerView bannerView, kb.c cVar, int i10, int i11, ScarBannerAdHandler scarBannerAdHandler) {
        f.j(new g(new sb.a(context, bannerView, this.f31625e, cVar, i10, i11, this.f21206d), 1));
    }

    @Override // com.unity3d.scar.adapter.common.e
    public final void c(Context context, kb.c cVar, ScarRewardedAdHandler scarRewardedAdHandler) {
        e eVar = new e(context, cVar, this.f31625e, this.f21206d, 1);
        eVar.f29801f = new sb.f();
        f.j(new b(eVar));
    }
}
