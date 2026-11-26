package ah;

import android.view.View;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAdImpl;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import com.google.android.material.bottomsheet.BottomSheetDragHandleView;
import com.unity3d.ads.adplayer.AndroidWebViewContainer;
import okhttp3.Authenticator;
import okhttp3.Credentials;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.Route;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class o2 implements Authenticator, d7.o.a, q.a, t0.t, u0.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f944a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f945b;

    public /* synthetic */ o2(d5.b.a aVar, Object obj, long j) {
        this.f944a = 5;
        this.f945b = obj;
    }

    public /* synthetic */ o2(Object obj, int i10) {
        this.f944a = i10;
        this.f945b = obj;
    }

    @Override // t0.t
    public t0.x0 a(View view, t0.x0 x0Var) {
        return AndroidWebViewContainer.applySafeAreaInsets$lambda$6((AndroidWebViewContainer) this.f945b, view, x0Var);
    }

    @Override // q.a
    public Object apply(Object obj) {
        switch (this.f944a) {
            case 2:
                return com.applovin.impl.sdk.ad.b.a((com.applovin.impl.sdk.ad.g) this.f945b, (com.applovin.impl.j5) obj);
            default:
                return ((AppLovinNativeAdImpl) this.f945b).lambda$getDirectClickTrackingPostbacks$9((com.applovin.impl.j5) obj);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // okhttp3.Authenticator
    public Request authenticate(Route route, Response response) {
        cc.j jVar = (cc.j) this.f945b;
        return response.request().newBuilder().header("Proxy-Authorization", Credentials.basic$default((String) jVar.f5588a, (String) jVar.f5589b, null, 4, null)).build();
    }

    @Override // u0.d
    public boolean b(View view) {
        BottomSheetDragHandleView bottomSheetDragHandleView = (BottomSheetDragHandleView) this.f945b;
        int i10 = BottomSheetDragHandleView.f11475h;
        BottomSheetBehavior<?> bottomSheetBehavior = bottomSheetDragHandleView.f11476d;
        if (bottomSheetBehavior == null) {
            return false;
        }
        boolean z10 = bottomSheetBehavior.f11431b;
        int i11 = bottomSheetBehavior.N;
        int i12 = 6;
        if (i11 == 4) {
            if (z10) {
                i12 = 3;
            }
        } else if (i11 != 3) {
            i12 = bottomSheetDragHandleView.f11477e ? 3 : 4;
        } else if (z10) {
            i12 = 4;
        }
        bottomSheetBehavior.E(i12);
        return true;
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        switch (this.f944a) {
            case 1:
                ((c5.g1.b) obj).w(((c5.i0) this.f945b).C);
                break;
            default:
                ((d5.b) obj).c();
                break;
        }
    }
}
