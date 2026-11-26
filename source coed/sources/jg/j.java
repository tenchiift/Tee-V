package jg;

import ah.l5;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class j implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25698a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ studio.scillarium.ottnavigator.c f25699b;

    public /* synthetic */ j(studio.scillarium.ottnavigator.c cVar, int i10) {
        this.f25698a = i10;
        this.f25699b = cVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f25698a;
        studio.scillarium.ottnavigator.c cVar = this.f25699b;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.c.b0(cVar, 3);
                break;
            default:
                String[] strArr = xa.k.f36809a;
                ah.a.f(112991999623168L, strArr);
                String strF = ah.a.f(113052129165312L, strArr);
                j1 j1Var = new j1();
                j1Var.X = new l5((ng.c) obj, 6);
                cc.r rVar = cc.r.f5602a;
                cVar.l0(strF, j1Var, true, new androidx.lifecycle.s());
                break;
        }
        return cc.r.f5602a;
    }
}
