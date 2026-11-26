package yf;

import android.app.Activity;
import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import c4.a0;
import com.TryRoom;
import com.huawei.hms.ads.AdListener;
import com.huawei.hms.ads.AdParam;
import com.huawei.hms.ads.BannerAdSize;
import com.huawei.hms.ads.HwAds;
import com.huawei.hms.ads.InterstitialAd;
import com.huawei.hms.ads.banner.BannerView;
import java.lang.ref.WeakReference;
import kotlin.jvm.internal.l;
import wf.c;
import xa.e;

/* JADX INFO: loaded from: classes.dex */
public final class a extends c {

    /* JADX INFO: renamed from: yf.a$a, reason: collision with other inner class name */
    public static final class C0398a extends AdListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ BannerView f37202b;

        public C0398a(BannerView bannerView) {
            this.f37202b = bannerView;
        }

        @Override // com.huawei.hms.ads.AdListener
        public final void onAdFailed(int i10) {
            wf.b bVar = a.this.f36402a;
            if (bVar != null) {
                bVar.c();
            }
        }

        @Override // com.huawei.hms.ads.AdListener
        public final void onAdLoaded() {
            a aVar = a.this;
            wf.b bVar = aVar.f36402a;
            if (bVar == null || !bVar.a()) {
                return;
            }
            wf.b bVar2 = aVar.f36402a;
            if (bVar2 != null) {
                bVar2.b();
            }
            this.f37202b.setVisibility(0);
        }
    }

    public static final class b extends AdListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ InterstitialAd f37204b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Activity f37205c;

        public b(InterstitialAd interstitialAd, Activity activity) {
            this.f37204b = interstitialAd;
            this.f37205c = activity;
        }

        @Override // com.huawei.hms.ads.AdListener
        public final void onAdFailed(int i10) {
            a0 a0Var = a.this.f36403b;
            if (a0Var != null) {
                a0Var.d();
            }
        }

        @Override // com.huawei.hms.ads.AdListener
        public final void onAdLoaded() {
            a0 a0Var = a.this.f36403b;
            if (a0Var == null || !a0Var.c()) {
                return;
            }
            InterstitialAd interstitialAd = this.f37204b;
            Activity activity = this.f37205c;
            TryRoom.DianePie();
        }
    }

    @Override // wf.c
    public final void a(ViewGroup viewGroup) {
        String[] strArr = e.f36803a;
        ah.a.f(17179869184L, strArr);
        ah.a.f(47244640256L, strArr);
        try {
            BannerView bannerView = new BannerView(viewGroup.getContext());
            BannerAdSize bannerAdSize = BannerAdSize.BANNER_SIZE_320_50;
            bannerView.setAdId(ah.a.f(85899345920L, strArr));
            bannerView.setVisibility(8);
            viewGroup.addView(bannerView);
            bannerView.setTag(ah.a.f(133143986176L, strArr));
        } catch (NoClassDefFoundError unused) {
        }
    }

    @Override // wf.c
    public final void b(Context context) {
        ah.a.f(0L, e.f36803a);
        HwAds.init(context);
    }

    @Override // wf.c
    public final void c() {
        View childAt;
        ViewGroup viewGroup;
        wf.b bVar = this.f36402a;
        if (bVar != null && (viewGroup = bVar.f36394a.get()) != null) {
            int i10 = 0;
            while (true) {
                if (!(i10 < viewGroup.getChildCount())) {
                    childAt = null;
                    break;
                }
                int i11 = i10 + 1;
                childAt = viewGroup.getChildAt(i10);
                if (childAt == null) {
                    throw new IndexOutOfBoundsException();
                }
                if (l.a(childAt.getTag(), ah.a.f(163208757248L, e.f36803a))) {
                    break;
                } else {
                    i10 = i11;
                }
            }
        } else {
            childAt = null;
            break;
        }
        BannerView bannerView = childAt instanceof BannerView ? (BannerView) childAt : null;
        if (bannerView != null) {
            bannerView.setAdListener(new C0398a(bannerView));
            new AdParam.Builder().build();
            TryRoom.DianePie();
        } else {
            wf.b bVar2 = this.f36402a;
            if (bVar2 != null) {
                bVar2.c();
            }
        }
    }

    @Override // wf.c
    public final void d() {
        Activity activity;
        a0 a0Var = this.f36403b;
        if (a0Var == null || (activity = (Activity) ((WeakReference) a0Var.f4745a).get()) == null) {
            return;
        }
        try {
            InterstitialAd interstitialAd = new InterstitialAd(activity);
            interstitialAd.setAdId(ah.a.f(193273528320L, e.f36803a));
            interstitialAd.setAdListener(new b(interstitialAd, activity));
            new AdParam.Builder().build();
            TryRoom.DianePie();
        } catch (NoClassDefFoundError unused) {
            a0 a0Var2 = this.f36403b;
            if (a0Var2 != null) {
                a0Var2.d();
            }
        }
    }
}
