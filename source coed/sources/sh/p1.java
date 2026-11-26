package sh;

import android.app.Activity;
import android.os.Handler;
import java.util.ArrayList;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes4.dex */
public final class p1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Activity f33080a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ fg.c f33081b;

    public p1(Activity activity, fg.c cVar) {
        this.f33080a = activity;
        this.f33081b = cVar;
    }

    @Override // pc.a
    public final Object invoke() {
        Activity activity = this.f33080a;
        fg.c cVar = this.f33081b;
        n1 n1Var = new n1(activity, cVar);
        o1 o1Var = new o1(activity);
        AtomicInteger atomicInteger = vh.e1.f35834a;
        ArrayList arrayList = new ArrayList(vh.e1.d(cVar.f22868a, true));
        cc.n nVar = ag.g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        p pVar = new p(arrayList, activity, n1Var, cVar, o1Var);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(pVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(pVar, jLongValue);
        }
        return cc.r.f5602a;
    }
}
