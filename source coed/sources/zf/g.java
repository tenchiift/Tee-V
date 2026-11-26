package zf;

import ag.g0;
import cc.n;
import cc.r;
import pc.l;
import pc.p;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g implements l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ h.a f37649a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ e f37650b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ a f37651c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ p f37652d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ l f37653e;

    public /* synthetic */ g(h.a aVar, e eVar, a aVar2, p pVar, l lVar) {
        this.f37649a = aVar;
        this.f37650b = eVar;
        this.f37651c = aVar2;
        this.f37652d = pVar;
        this.f37653e = lVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        h.a aVar = this.f37649a;
        e eVar = this.f37650b;
        a aVar2 = this.f37651c;
        p pVar = this.f37652d;
        l lVar = this.f37653e;
        int iIntValue = ((Integer) obj).intValue();
        n nVar = g0.f588c;
        xa.f.a(253403070464L);
        if (iIntValue == 0) {
            aVar.f37655a = eVar;
            aVar.f37659e.set(false);
            xa.f.a(296352743424L);
            g0.d(new jh.h(eVar, aVar2, pVar, lVar, 5));
        } else {
            if (iIntValue == 429 && aVar.f37657c.add(eVar)) {
                xa.f.a(339302416384L);
                aVar.f37656b.add(eVar);
            }
            g0.d(new wg.c(aVar, aVar2, pVar, lVar, 1));
        }
        return r.f5602a;
    }
}
