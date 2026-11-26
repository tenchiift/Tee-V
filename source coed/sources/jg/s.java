package jg;

import android.app.Activity;
import androidx.fragment.app.FragmentActivity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25769a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ studio.scillarium.ottnavigator.c f25770b;

    public /* synthetic */ s(studio.scillarium.ottnavigator.c cVar, int i10) {
        this.f25769a = i10;
        this.f25770b = cVar;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f25769a;
        studio.scillarium.ottnavigator.c cVar = this.f25770b;
        switch (i10) {
            case 0:
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                boolean z10 = vh.m1.f35931a;
                FragmentActivity fragmentActivityK = cVar.K();
                ag.g0.d(new lh.u(fragmentActivityK, new sh.x(fragmentActivityK), null, 7));
                break;
            default:
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar2 = studio.scillarium.ottnavigator.c.o0;
                cVar.m0(true, false);
                break;
        }
        return cc.r.f5602a;
    }
}
