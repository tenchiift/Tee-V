package ah;

import android.app.Activity;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class h3 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Activity f814a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ dg.a f815b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.a<cc.r> f816c;

    public h3(Activity activity, dg.a aVar, pc.a<cc.r> aVar2) {
        this.f814a = activity;
        this.f815b = aVar;
        this.f816c = aVar2;
    }

    @Override // pc.a
    public final Object invoke() {
        CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
        b3.f(this.f814a, this.f815b, this.f816c);
        return cc.r.f5602a;
    }
}
