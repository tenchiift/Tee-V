package c5;

import android.view.Display;
import com.applovin.impl.j5;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAdImpl;
import com.applovin.impl.u4;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d0 implements d7.o.a, q.a, u4.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4959a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f4960b;

    public /* synthetic */ d0(Object obj, int i10) {
        this.f4959a = i10;
        this.f4960b = obj;
    }

    @Override // com.applovin.impl.u4.b
    public void a(boolean z10, Object obj, Object obj2) {
        u4.a((u4.a) this.f4960b, z10, obj, obj2);
    }

    @Override // q.a
    public Object apply(Object obj) {
        switch (this.f4959a) {
            case 1:
                return ((com.applovin.impl.sdk.ad.b) this.f4960b).b((j5) obj);
            default:
                return ((AppLovinNativeAdImpl) this.f4960b).lambda$getCustomTabsHeaders$2((j5) obj);
        }
    }

    public void b(Display display) {
        e7.i iVar = (e7.i) this.f4960b;
        iVar.getClass();
        if (display != null) {
            long refreshRate = (long) (1.0E9d / ((double) display.getRefreshRate()));
            iVar.j = refreshRate;
            iVar.f22400k = (refreshRate * 80) / 100;
        } else {
            d7.p.f("VideoFrameReleaseHelper", "Unable to query display refresh rate");
            iVar.j = -9223372036854775807L;
            iVar.f22400k = -9223372036854775807L;
        }
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        switch (this.f4959a) {
            case 0:
                ((g1.b) obj).g(((e1) this.f4960b).f4978m);
                break;
            default:
                ((g1.b) obj).m((f1) this.f4960b);
                break;
        }
    }
}
