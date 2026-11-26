package ah;

import android.app.Activity;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class d3 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Activity f737a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ dg.a f738b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.a<cc.r> f739c;

    public d3(Activity activity, dg.a aVar, pc.a<cc.r> aVar2) {
        this.f737a = activity;
        this.f738b = aVar;
        this.f739c = aVar2;
    }

    @Override // pc.a
    public final Object invoke() {
        CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
        b3.f(this.f737a, this.f738b, this.f739c);
        return cc.r.f5602a;
    }
}
