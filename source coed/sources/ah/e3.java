package ah;

import android.app.Activity;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class e3 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ dg.a f772a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f773b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Activity f774c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ pc.a<cc.r> f775d;

    public e3(dg.a aVar, String str, Activity activity, pc.a<cc.r> aVar2) {
        this.f772a = aVar;
        this.f773b = str;
        this.f774c = activity;
        this.f775d = aVar2;
    }

    @Override // pc.a
    public final Object invoke() {
        String str = this.f773b;
        dg.a aVar = this.f772a;
        aVar.f21826d = str;
        CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
        b3.e(aVar);
        b3.f(this.f774c, aVar, this.f775d);
        return cc.r.f5602a;
    }
}
