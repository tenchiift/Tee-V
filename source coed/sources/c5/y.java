package c5;

import android.util.SparseArray;
import android.util.SparseBooleanArray;
import com.applovin.impl.j5;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAdImpl;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class y implements d7.o.a, q.a, d7.o.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5339a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5340b;

    public /* synthetic */ y(d5.a aVar, e eVar) {
        this.f5339a = 3;
        this.f5340b = aVar;
    }

    public /* synthetic */ y(Object obj, int i10) {
        this.f5339a = i10;
        this.f5340b = obj;
    }

    @Override // d7.o.b
    public void a(Object obj, d7.i iVar) {
        d5.b bVar = (d5.b) obj;
        SparseArray<d5.b.a> sparseArray = ((d5.a) this.f5340b).f21430d;
        SparseBooleanArray sparseBooleanArray = iVar.f21505a;
        SparseArray sparseArray2 = new SparseArray(sparseBooleanArray.size());
        for (int i10 = 0; i10 < sparseBooleanArray.size(); i10++) {
            int iA = iVar.a(i10);
            d5.b.a aVar = sparseArray.get(iA);
            aVar.getClass();
            sparseArray2.append(iA, aVar);
        }
        bVar.w();
    }

    @Override // q.a
    public Object apply(Object obj) {
        switch (this.f5339a) {
            case 1:
                return ((com.applovin.impl.sdk.ad.b) this.f5340b).j((j5) obj);
            default:
                return ((AppLovinNativeAdImpl) this.f5340b).lambda$getOpenMeasurementVerificationScriptResources$10((JSONArray) obj);
        }
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        ((g1.b) obj).k(((i0) this.f5340b).D);
    }
}
