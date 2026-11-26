package c5;

import com.applovin.impl.j5;
import com.applovin.impl.u4;
import com.applovin.mediation.adapter.MaxAdapter;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class s implements d7.o.a, MaxAdapter.OnCompletionListener, q.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f5240a;

    public /* synthetic */ s(Object obj) {
        this.f5240a = obj;
    }

    @Override // q.a
    public Object apply(Object obj) {
        return ((com.applovin.impl.sdk.ad.b) this.f5240a).k((j5) obj);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        ((g1.b) obj).k((u0) this.f5240a);
    }

    @Override // com.applovin.mediation.adapter.MaxAdapter.OnCompletionListener
    public void onCompletion(MaxAdapter.InitializationStatus initializationStatus, String str) {
        com.applovin.impl.mediation.f.a((u4) this.f5240a, initializationStatus, str);
    }
}
