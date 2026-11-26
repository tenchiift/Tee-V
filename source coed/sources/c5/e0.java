package c5;

import android.view.View;
import com.applovin.impl.j5;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAdImpl;
import com.unity3d.services.core.webview.WebView;
import okhttp3.Call;
import okhttp3.EventListener;
import okhttp3.internal.Util;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e0 implements d7.o.a, q.a, t0.t, EventListener.Factory {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4964a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f4965b;

    public /* synthetic */ e0(Object obj, int i10) {
        this.f4964a = i10;
        this.f4965b = obj;
    }

    @Override // t0.t
    public t0.x0 a(View view, t0.x0 x0Var) {
        return WebView.applySafeAreaInsets$lambda$3((WebView) this.f4965b, view, x0Var);
    }

    @Override // q.a
    public Object apply(Object obj) {
        switch (this.f4964a) {
            case 1:
                return ((com.applovin.impl.sdk.ad.b) this.f4965b).c((j5) obj);
            default:
                return ((AppLovinNativeAdImpl) this.f4965b).lambda$getCustomTabsTabShownPostbacks$7((j5) obj);
        }
    }

    @Override // okhttp3.EventListener.Factory
    public EventListener create(Call call) {
        return Util.asFactory$lambda$8((EventListener) this.f4965b, call);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        switch (this.f4964a) {
            case 0:
                ((g1.b) obj).Z(i0.Z((e1) this.f4965b));
                break;
            default:
                ((g1.b) obj).R(((i5.h) this.f4965b).c(), 1);
                break;
        }
    }
}
