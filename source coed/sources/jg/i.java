package jg;

import android.app.Activity;
import android.os.Handler;
import java.lang.ref.WeakReference;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class i implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25691a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ studio.scillarium.ottnavigator.c f25692b;

    public /* synthetic */ i(studio.scillarium.ottnavigator.c cVar, int i10) {
        this.f25691a = i10;
        this.f25692b = cVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f25691a;
        studio.scillarium.ottnavigator.c cVar = this.f25692b;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.c.b0(cVar, 1);
                break;
            default:
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                cc.n nVar = ag.g0.f588c;
                Integer num = 100;
                long jLongValue = num.longValue();
                d0 d0Var = new d0(new WeakReference(cVar.n()), cVar, (List) obj);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(d0Var);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(d0Var, jLongValue);
                }
                break;
        }
        return cc.r.f5602a;
    }
}
