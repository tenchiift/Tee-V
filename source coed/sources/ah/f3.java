package ah;

import android.app.Activity;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class f3 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Activity f789a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ dg.a f790b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.a<cc.r> f791c;

    public f3(Activity activity, dg.a aVar, pc.a<cc.r> aVar2) {
        this.f789a = activity;
        this.f790b = aVar;
        this.f791c = aVar2;
    }

    @Override // pc.a
    public final Object invoke() {
        CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
        b3.f(this.f789a, this.f790b, this.f791c);
        return cc.r.f5602a;
    }
}
