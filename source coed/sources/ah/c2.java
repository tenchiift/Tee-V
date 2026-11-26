package ah;

import androidx.fragment.app.FragmentManager;
import com.applovin.impl.mediation.ads.MaxFullscreenAdImpl;
import com.applovin.mediation.nativeAds.adPlacer.MaxAdPlacer;
import com.google.android.exoplayer2.source.dash.DashMediaSource;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c2 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f721a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f722b;

    public /* synthetic */ c2(Object obj, int i10) {
        this.f721a = i10;
        this.f722b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f721a) {
            case 0:
                ((l5) this.f722b).invoke();
                break;
            case 1:
                ((MaxFullscreenAdImpl) this.f722b).c();
                break;
            case 2:
                ((com.applovin.impl.sdk.m) this.f722b).U();
                break;
            case 3:
                ((MaxAdPlacer) this.f722b).b();
                break;
            case 4:
                ArrayList<FragmentManager.k> arrayList = ((FragmentManager) this.f722b).f2733m;
                int size = arrayList.size();
                int i10 = 0;
                while (i10 < size) {
                    FragmentManager.k kVar = arrayList.get(i10);
                    i10++;
                    kVar.d();
                }
                break;
            default:
                ((DashMediaSource) this.f722b).y(false);
                break;
        }
    }
}
