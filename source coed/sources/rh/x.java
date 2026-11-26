package rh;

import og.a0;

/* JADX INFO: loaded from: classes4.dex */
public final class x implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ fg.c f32266a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ng.e f32267b;

    public x(fg.c cVar, ng.e eVar) {
        this.f32266a = cVar;
        this.f32267b = eVar;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0020  */
    @Override // pc.a
    public final Object invoke() {
        String strF;
        ng.e eVar = this.f32267b;
        fg.c cVar = this.f32266a;
        if (cVar != null) {
            a0.a aVarL = a0.l(eVar);
            if (aVarL == null) {
                strF = null;
            } else {
                og.m mVar = aVarL.j;
                if (mVar == null) {
                    mVar = null;
                }
                if (mVar != null) {
                    strF = mVar.m(eVar, new ng.h(cVar), 0);
                } else {
                    strF = null;
                }
            }
        } else {
            a0.a aVarL2 = a0.l(eVar);
            if (aVarL2 == null) {
                strF = null;
            } else {
                og.m mVar2 = aVarL2.j;
                if (mVar2 == null) {
                    mVar2 = null;
                }
                if (mVar2 != null) {
                    strF = mVar2.f(eVar);
                } else {
                    strF = null;
                }
            }
        }
        if (strF == null) {
            return null;
        }
        return new cc.o(strF, eVar, cVar);
    }
}
