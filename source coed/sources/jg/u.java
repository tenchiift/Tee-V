package jg;

import android.app.Activity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class u implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25779a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ studio.scillarium.ottnavigator.c f25780b;

    public /* synthetic */ u(studio.scillarium.ottnavigator.c cVar, int i10) {
        this.f25779a = i10;
        this.f25780b = cVar;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f25779a;
        studio.scillarium.ottnavigator.c cVar = this.f25780b;
        switch (i10) {
            case 0:
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                cVar.m0(false, true);
                break;
            default:
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar2 = studio.scillarium.ottnavigator.c.o0;
                cVar.m0(true, false);
                break;
        }
        return cc.r.f5602a;
    }
}
