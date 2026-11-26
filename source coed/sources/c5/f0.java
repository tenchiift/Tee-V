package c5;

import com.applovin.impl.j5;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAdImpl;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f0 implements d7.o.a, q.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4990a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f4991b;

    public /* synthetic */ f0(Object obj, int i10) {
        this.f4990a = i10;
        this.f4991b = obj;
    }

    @Override // q.a
    public Object apply(Object obj) {
        switch (this.f4990a) {
            case 1:
                return ((com.applovin.impl.sdk.ad.b) this.f4991b).a((j5) obj);
            default:
                return ((AppLovinNativeAdImpl) this.f4991b).lambda$getCustomTabsTabHiddenPostbacks$8((j5) obj);
        }
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        switch (this.f4990a) {
            case 0:
                ((g1.b) obj).m(((e1) this.f4991b).f4979n);
                break;
            default:
                i5.h hVar = (i5.h) this.f4991b;
                ((g1.b) obj).C(hVar.f24312p, hVar.f24313q);
                break;
        }
    }
}
