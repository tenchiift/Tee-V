package c5;

import com.applovin.impl.e6;
import com.applovin.impl.r3;
import com.applovin.impl.y1;
import com.google.android.material.button.MaterialButton;
import com.unity3d.ads.IUnityAdsTokenListener;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class o1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5196a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5197b;

    public /* synthetic */ o1(Object obj, int i10) {
        this.f5196a = i10;
        this.f5197b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f5196a) {
            case 0:
                ((p1) this.f5197b).d();
                break;
            case 1:
                ((e6) this.f5197b).e();
                break;
            case 2:
                ((r3) this.f5197b).d();
                break;
            case 3:
                ((y1) this.f5197b).j();
                break;
            case 4:
                ((IUnityAdsTokenListener) this.f5197b).onUnityAdsTokenReady(null);
                break;
            case 5:
                ((l6.j) this.f5197b).m();
                break;
            default:
                MaterialButton.a((MaterialButton) this.f5197b);
                break;
        }
    }
}
