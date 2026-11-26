package com.applovin.mediation.nativeAds.adPlacer;

import ah.c2;
import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import com.applovin.impl.f3;
import com.applovin.impl.sdk.l;
import com.applovin.impl.sdk.p;
import com.applovin.impl.y2;
import com.applovin.impl.z2;
import com.applovin.mediation.MaxAd;
import com.applovin.mediation.MaxError;
import com.applovin.mediation.nativeAds.MaxNativeAdView;
import com.applovin.mediation.nativeAds.MaxNativeAdViewBinder;
import com.applovin.sdk.AppLovinSdk;
import com.applovin.sdk.AppLovinSdkUtils;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class MaxAdPlacer implements z2.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private AppLovinSdkUtils.Size f9304a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private MaxNativeAdViewBinder f9305b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final y2 f9306c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final z2 f9307d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Listener f9308e;
    protected final p logger;
    protected final l sdk;

    public interface Listener {
        void onAdClicked(MaxAd maxAd);

        void onAdLoaded(int i10);

        void onAdRemoved(int i10);

        void onAdRevenuePaid(MaxAd maxAd);
    }

    public MaxAdPlacer(MaxAdPlacerSettings maxAdPlacerSettings) {
        this(maxAdPlacerSettings, l.p());
    }

    @Deprecated
    public MaxAdPlacer(MaxAdPlacerSettings maxAdPlacerSettings, Context context) {
        this(maxAdPlacerSettings, AppLovinSdk.getInstance(context), context);
    }

    @Deprecated
    public MaxAdPlacer(MaxAdPlacerSettings maxAdPlacerSettings, AppLovinSdk appLovinSdk, Context context) {
        this.f9304a = AppLovinSdkUtils.Size.ZERO;
        l lVarA = appLovinSdk.a();
        this.sdk = lVarA;
        p pVarQ = lVarA.Q();
        this.logger = pVarQ;
        this.f9306c = new y2(maxAdPlacerSettings);
        this.f9307d = new z2(maxAdPlacerSettings, context, this);
        if (p.a()) {
            pVarQ.a("MaxAdPlacer", "Initializing ad placer with settings: " + maxAdPlacerSettings);
        }
    }

    /* JADX WARN: Code duplicated, block: B:4:0x0008  */
    /* JADX WARN: Code duplicated, block: B:8:0x0017  */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:4:0x0008
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    private void a() {
        /*
            r4 = this;
        L0:
            com.applovin.impl.z2 r0 = r4.f9307d
            boolean r0 = r0.d()
            if (r0 == 0) goto L3d
            com.applovin.impl.y2 r0 = r4.f9306c
            int r0 = r0.c()
            r1 = -1
            if (r0 == r1) goto L3d
            boolean r1 = com.applovin.impl.sdk.p.a()
            if (r1 == 0) goto L2c
            com.applovin.impl.sdk.p r1 = r4.logger
            java.lang.StringBuilder r2 = new java.lang.StringBuilder
            java.lang.String r3 = "Placing ad at position: "
            r2.<init>(r3)
            r2.append(r0)
            java.lang.String r2 = r2.toString()
            java.lang.String r3 = "MaxAdPlacer"
            r1.a(r3, r2)
        L2c:
            com.applovin.impl.z2 r1 = r4.f9307d
            com.applovin.mediation.MaxAd r1 = r1.b()
            com.applovin.impl.y2 r2 = r4.f9306c
            r2.a(r1, r0)
            com.applovin.mediation.nativeAds.adPlacer.MaxAdPlacer$Listener r1 = r4.f9308e
            if (r1 == 0) goto L0
        L3c:
            goto L0
        L3d:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.applovin.mediation.nativeAds.adPlacer.MaxAdPlacer.a():void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(int i10) {
        if (p.a()) {
            this.logger.a("MaxAdPlacer", "Removing item at position: " + i10);
        }
        this.f9306c.i(i10);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(int i10, Collection collection) {
        if (p.a()) {
            this.logger.a("MaxAdPlacer", "Clearing trailing ads after position " + i10);
        }
        this.f9306c.a(collection);
    }

    private void a(Collection collection, Runnable runnable) {
        Iterator it = collection.iterator();
        while (it.hasNext()) {
            this.f9307d.a(this.f9306c.a(((Integer) it.next()).intValue()));
        }
        runnable.run();
        if (collection.isEmpty()) {
            return;
        }
        if (p.a()) {
            this.logger.a("MaxAdPlacer", "Removed " + collection.size() + " ads from stream: " + collection);
        }
        if (this.f9308e != null) {
            Iterator it2 = collection.iterator();
            while (it2.hasNext()) {
                this.f9308e.onAdRemoved(((Integer) it2.next()).intValue());
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b() {
        if (p.a()) {
            this.logger.a("MaxAdPlacer", "Clearing all cached ads");
        }
        this.f9306c.a();
        this.f9307d.a();
    }

    public void clearAds() {
        a(this.f9306c.b(), new c2(this, 3));
    }

    public Collection<Integer> clearTrailingAds(int i10) {
        Collection<Integer> collectionE = this.f9306c.e(i10);
        if (!collectionE.isEmpty()) {
            a(collectionE, new b(i10, 0, this, collectionE));
        }
        return collectionE;
    }

    public void destroy() {
        if (p.a()) {
            this.logger.a("MaxAdPlacer", "Destroying ad placer");
        }
        clearAds();
        this.f9307d.c();
    }

    public long getAdItemId(int i10) {
        if (isFilledPosition(i10)) {
            return -System.identityHashCode(this.f9306c.a(i10));
        }
        return 0L;
    }

    public AppLovinSdkUtils.Size getAdSize(int i10) {
        if (isFilledPosition(i10)) {
            boolean z10 = this.f9304a != AppLovinSdkUtils.Size.ZERO;
            f3 f3Var = (f3) this.f9306c.a(i10);
            if (z10) {
                return this.f9304a;
            }
            if (f3Var.v0() != null) {
                View mainView = f3Var.v0().getMainView();
                return new AppLovinSdkUtils.Size(mainView.getMeasuredWidth(), mainView.getMeasuredHeight());
            }
        }
        return AppLovinSdkUtils.Size.ZERO;
    }

    public int getAdjustedCount(int i10) {
        return this.f9306c.b(i10);
    }

    public int getAdjustedPosition(int i10) {
        return this.f9306c.c(i10);
    }

    public int getOriginalPosition(int i10) {
        return this.f9306c.d(i10);
    }

    public void insertItem(int i10) {
        if (p.a()) {
            this.logger.a("MaxAdPlacer", "Inserting item at position: " + i10);
        }
        this.f9306c.f(i10);
    }

    public boolean isAdPosition(int i10) {
        return this.f9306c.g(i10);
    }

    public boolean isFilledPosition(int i10) {
        return this.f9306c.h(i10);
    }

    public void loadAds() {
        if (p.a()) {
            this.logger.a("MaxAdPlacer", "Loading ads");
        }
        this.f9307d.e();
    }

    public void moveItem(int i10, int i11) {
        this.f9306c.b(i10, i11);
    }

    @Override // com.applovin.impl.z2.a
    public void onAdRevenuePaid(MaxAd maxAd) {
        if (this.f9308e != null) {
        }
    }

    @Override // com.applovin.impl.z2.a
    public void onNativeAdClicked(MaxAd maxAd) {
        if (this.f9308e != null) {
        }
    }

    @Override // com.applovin.impl.z2.a
    public void onNativeAdLoadFailed(String str, MaxError maxError) {
        if (p.a()) {
            this.logger.b("MaxAdPlacer", "Native ad failed to load: " + maxError);
        }
    }

    @Override // com.applovin.impl.z2.a
    public void onNativeAdLoaded() {
        if (p.a()) {
            this.logger.a("MaxAdPlacer", "Native ad enqueued");
        }
        a();
    }

    public void removeItem(final int i10) {
        a(isFilledPosition(i10) ? Collections.singletonList(Integer.valueOf(i10)) : Collections.EMPTY_LIST, new Runnable() { // from class: com.applovin.mediation.nativeAds.adPlacer.a
            @Override // java.lang.Runnable
            public final void run() {
                this.f9327a.a(i10);
            }
        });
    }

    public void renderAd(int i10, ViewGroup viewGroup) {
        MaxAd maxAdA = this.f9306c.a(i10);
        if (maxAdA == null) {
            if (p.a()) {
                this.logger.a("MaxAdPlacer", "An ad is not available for position: " + i10);
                return;
            }
            return;
        }
        MaxNativeAdView maxNativeAdViewV0 = ((f3) maxAdA).v0();
        if (maxNativeAdViewV0 == null) {
            if (this.f9305b == null) {
                if (p.a()) {
                    this.logger.b("MaxAdPlacer", "Unable to render ad at position: " + i10 + ". If you're using a custom ad template, check that nativeAdViewBinder is set.");
                    return;
                }
                return;
            }
            maxNativeAdViewV0 = new MaxNativeAdView(this.f9305b, viewGroup.getContext());
            if (this.f9307d.a(maxNativeAdViewV0, maxAdA)) {
                if (p.a()) {
                    this.logger.a("MaxAdPlacer", "Rendered ad at position: " + i10);
                }
            } else if (p.a()) {
                this.logger.b("MaxAdPlacer", "Unable to render ad at position: " + i10);
            }
        } else if (p.a()) {
            this.logger.a("MaxAdPlacer", "Using pre-rendered ad at position: " + i10);
        }
        for (int childCount = viewGroup.getChildCount(); childCount >= 0; childCount--) {
            if (viewGroup.getChildAt(childCount) instanceof MaxNativeAdView) {
                viewGroup.removeViewAt(childCount);
            }
        }
        if (maxNativeAdViewV0.getParent() != null) {
            ((ViewGroup) maxNativeAdViewV0.getParent()).removeView(maxNativeAdViewV0);
        }
        viewGroup.addView(maxNativeAdViewV0, -1, -1);
    }

    public void setAdSize(int i10, int i11) {
        this.f9304a = new AppLovinSdkUtils.Size(i10, i11);
    }

    public void setListener(Listener listener) {
        this.f9308e = listener;
    }

    public void setNativeAdViewBinder(MaxNativeAdViewBinder maxNativeAdViewBinder) {
        this.f9305b = maxNativeAdViewBinder;
    }

    public void updateFillablePositions(int i10, int i11) {
        this.f9306c.c(i10, i11);
        if (i10 == -1 || i11 == -1) {
            return;
        }
        a();
    }
}
