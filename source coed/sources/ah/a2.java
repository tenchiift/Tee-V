package ah;

import com.applovin.impl.v8;
import com.applovin.sdk.AppLovinBidTokenCollectionListener;
import com.unity3d.ads.UnityAds;
import com.unity3d.services.ads.operation.show.ShowOperationState;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class a2 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f639a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f640b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f641c;

    public /* synthetic */ a2(int i10, Object obj, Object obj2) {
        this.f639a = i10;
        this.f640b = obj;
        this.f641c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f639a;
        Object obj = this.f641c;
        Object obj2 = this.f640b;
        switch (i10) {
            case 0:
                ((g) obj2).invoke(obj);
                break;
            case 1:
                com.applovin.impl.v2.d((AppLovinBidTokenCollectionListener) obj2, (String) obj);
                break;
            case 2:
                ShowOperationState.d((ShowOperationState) obj2, (UnityAds.UnityAdsShowCompletionState) obj);
                break;
            default:
                c5.n1.b bVar = ((e7.p) obj2).f22431b;
                int i11 = d7.j0.f21513a;
                d5.a aVar = c5.n1.this.f5157l;
                d5.b.a aVarE0 = aVar.e0();
                aVar.f0(aVarE0, 1024, new v8(aVarE0, (String) obj));
                break;
        }
    }
}
