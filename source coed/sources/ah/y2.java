package ah;

import android.app.Activity;
import java.util.Collection;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class y2 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1120a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f1121b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.a f1122c;

    public /* synthetic */ y2(int i10, Activity activity, pc.a aVar) {
        this.f1120a = i10;
        this.f1121b = activity;
        this.f1122c = aVar;
    }

    @Override // pc.a
    public final Object invoke() throws Throwable {
        int i10 = this.f1120a;
        pc.a aVar = this.f1122c;
        Activity activity = this.f1121b;
        switch (i10) {
            case 0:
                sc.d.a aVar2 = sc.d.f32657a;
                dg.a aVar3 = new dg.a((String) dc.s.n0((Collection) vh.b0.f35783a.getValue(), aVar2), h3.k.c(aVar2, new uc.f(1, 9999, 1)), 28, false);
                CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
                b3.e(aVar3);
                b3.f(activity, aVar3, aVar);
                break;
            default:
                sh.f2.b(12, activity, aVar);
                break;
        }
        return cc.r.f5602a;
    }
}
