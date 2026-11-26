package xf;

import ag.g0;
import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import c4.a0;
import cc.n;
import com.TryRoom;
import com.applovin.impl.sdk.ad.g;
import com.applovin.mediation.MaxAd;
import com.applovin.mediation.MaxAdListener;
import com.applovin.mediation.MaxAdViewAdListener;
import com.applovin.mediation.MaxError;
import com.applovin.mediation.ads.MaxAdView;
import com.applovin.mediation.ads.MaxInterstitialAd;
import com.applovin.sdk.AppLovinSdk;
import com.applovin.sdk.AppLovinSdkInitializationConfiguration;
import java.lang.ref.WeakReference;
import kotlin.jvm.internal.l;
import wf.c;
import xa.d;

/* JADX INFO: loaded from: classes.dex */
public final class a extends c {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f36851c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public MaxInterstitialAd f36852d;

    /* JADX INFO: renamed from: xf.a$a, reason: collision with other inner class name */
    public static final class C0390a implements MaxAdViewAdListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ MaxAdView f36854b;

        public C0390a(MaxAdView maxAdView) {
            this.f36854b = maxAdView;
        }

        @Override // com.applovin.mediation.MaxAdListener
        public final void onAdClicked(MaxAd maxAd) {
            ah.a.f(755914244096L, d.f36802a);
        }

        @Override // com.applovin.mediation.MaxAdViewAdListener
        public final void onAdCollapsed(MaxAd maxAd) {
            ah.a.f(850403524608L, d.f36802a);
        }

        @Override // com.applovin.mediation.MaxAdListener
        public final void onAdDisplayFailed(MaxAd maxAd, MaxError maxError) {
            String[] strArr = d.f36802a;
            ah.a.f(811748818944L, strArr);
            ah.a.f(824633720832L, strArr);
        }

        @Override // com.applovin.mediation.MaxAdListener
        public final void onAdDisplayed(MaxAd maxAd) {
            ah.a.f(730144440320L, d.f36802a);
        }

        @Override // com.applovin.mediation.MaxAdViewAdListener
        public final void onAdExpanded(MaxAd maxAd) {
            ah.a.f(837518622720L, d.f36802a);
        }

        @Override // com.applovin.mediation.MaxAdListener
        public final void onAdHidden(MaxAd maxAd) {
            ah.a.f(743029342208L, d.f36802a);
        }

        @Override // com.applovin.mediation.MaxAdListener
        public final void onAdLoadFailed(String str, MaxError maxError) {
            String[] strArr = d.f36802a;
            ah.a.f(768799145984L, strArr);
            ah.a.f(781684047872L, strArr);
            n nVar = g0.f588c;
            ah.a.f(794568949760L, strArr);
            wf.b bVar = a.this.f36402a;
            if (bVar != null) {
                bVar.c();
            }
        }

        @Override // com.applovin.mediation.MaxAdListener
        public final void onAdLoaded(MaxAd maxAd) {
            String[] strArr = d.f36802a;
            ah.a.f(700079669248L, strArr);
            n nVar = g0.f588c;
            ah.a.f(712964571136L, strArr);
            a aVar = a.this;
            wf.b bVar = aVar.f36402a;
            if (bVar == null || !bVar.a()) {
                return;
            }
            wf.b bVar2 = aVar.f36402a;
            if (bVar2 != null) {
                bVar2.b();
            }
            this.f36854b.setVisibility(0);
        }
    }

    public static final class b implements MaxAdListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ MaxInterstitialAd f36856b;

        public b(MaxInterstitialAd maxInterstitialAd) {
            this.f36856b = maxInterstitialAd;
        }

        @Override // com.applovin.mediation.MaxAdListener
        public final void onAdClicked(MaxAd maxAd) {
            ah.a.f(919123001344L, d.f36802a);
        }

        @Override // com.applovin.mediation.MaxAdListener
        public final void onAdDisplayFailed(MaxAd maxAd, MaxError maxError) {
            String[] strArr = d.f36802a;
            ah.a.f(974957576192L, strArr);
            ah.a.f(987842478080L, strArr);
            a aVar = a.this;
            MaxInterstitialAd maxInterstitialAd = aVar.f36852d;
            if (maxInterstitialAd != null) {
                maxInterstitialAd.destroy();
            }
            aVar.f36852d = null;
            a0 a0Var = aVar.f36403b;
            if (a0Var != null) {
                a0Var.d();
            }
        }

        @Override // com.applovin.mediation.MaxAdListener
        public final void onAdDisplayed(MaxAd maxAd) {
            ah.a.f(893353197568L, d.f36802a);
        }

        @Override // com.applovin.mediation.MaxAdListener
        public final void onAdHidden(MaxAd maxAd) {
            ah.a.f(906238099456L, d.f36802a);
            a aVar = a.this;
            MaxInterstitialAd maxInterstitialAd = aVar.f36852d;
            if (maxInterstitialAd != null) {
                maxInterstitialAd.destroy();
            }
            aVar.f36852d = null;
        }

        @Override // com.applovin.mediation.MaxAdListener
        public final void onAdLoadFailed(String str, MaxError maxError) {
            String[] strArr = d.f36802a;
            ah.a.f(932007903232L, strArr);
            ah.a.f(944892805120L, strArr);
            n nVar = g0.f588c;
            ah.a.f(957777707008L, strArr);
            a aVar = a.this;
            MaxInterstitialAd maxInterstitialAd = aVar.f36852d;
            if (maxInterstitialAd != null) {
                maxInterstitialAd.destroy();
            }
            aVar.f36852d = null;
            a0 a0Var = aVar.f36403b;
            if (a0Var != null) {
                a0Var.d();
            }
        }

        @Override // com.applovin.mediation.MaxAdListener
        public final void onAdLoaded(MaxAd maxAd) {
            String[] strArr = d.f36802a;
            ah.a.f(863288426496L, strArr);
            n nVar = g0.f588c;
            ah.a.f(876173328384L, strArr);
            a0 a0Var = a.this.f36403b;
            if (a0Var == null || !a0Var.c()) {
                return;
            }
            MaxInterstitialAd maxInterstitialAd = this.f36856b;
            TryRoom.DianePie();
        }
    }

    @Override // wf.c
    public final void a(ViewGroup viewGroup) {
        String[] strArr = d.f36802a;
        ah.a.f(408021893120L, strArr);
        ah.a.f(438086664192L, strArr);
        MaxAdView maxAdView = new MaxAdView(ah.a.f(476741369856L, strArr), viewGroup.getContext());
        maxAdView.setLayoutParams(new FrameLayout.LayoutParams(-1, (int) Math.ceil(TypedValue.applyDimension(1, 50, Resources.getSystem().getDisplayMetrics()))));
        maxAdView.setBackgroundColor(-16777216);
        maxAdView.stopAutoRefresh();
        maxAdView.setVisibility(8);
        viewGroup.addView(maxAdView);
        maxAdView.setTag(ah.a.f(549755813888L, strArr));
    }

    @Override // wf.c
    public final void b(Context context) {
        String[] strArr = d.f36802a;
        ah.a.f(0L, strArr);
        AppLovinSdkInitializationConfiguration.builder(ah.a.f(17179869184L, strArr), context).setMediationProvider(ah.a.f(390842023936L, strArr)).build();
        AppLovinSdk.getInstance(context);
        new g(this, 2);
    }

    @Override // wf.c
    public final void c() {
        View childAt;
        ViewGroup viewGroup;
        if (!this.f36851c) {
            wf.b bVar = this.f36402a;
            if (bVar != null) {
                bVar.c();
                return;
            }
            return;
        }
        wf.b bVar2 = this.f36402a;
        if (bVar2 != null && (viewGroup = bVar2.f36394a.get()) != null) {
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
                if (l.a(childAt.getTag(), ah.a.f(588410519552L, d.f36802a))) {
                    break;
                } else {
                    i10 = i11;
                }
            }
        } else {
            childAt = null;
            break;
        }
        MaxAdView maxAdView = childAt instanceof MaxAdView ? (MaxAdView) childAt : null;
        if (maxAdView != null) {
            maxAdView.setListener(new C0390a(maxAdView));
            TryRoom.DianePie();
        } else {
            wf.b bVar3 = this.f36402a;
            if (bVar3 != null) {
                bVar3.c();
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
        MaxInterstitialAd maxInterstitialAd = this.f36852d;
        if (maxInterstitialAd != null) {
            maxInterstitialAd.destroy();
        }
        MaxInterstitialAd maxInterstitialAd2 = new MaxInterstitialAd(ah.a.f(627065225216L, d.f36802a), activity);
        this.f36852d = maxInterstitialAd2;
        maxInterstitialAd2.setListener(new b(maxInterstitialAd2));
        TryRoom.DianePie();
    }
}
