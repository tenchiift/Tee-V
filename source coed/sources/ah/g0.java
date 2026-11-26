package ah;

import java.util.Set;
import java.util.concurrent.CopyOnWriteArraySet;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class g0 implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f798a;

    public /* synthetic */ g0(int i10) {
        this.f798a = i10;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int iA;
        gc.c cVar;
        switch (this.f798a) {
            case 0:
                Set set = (Set) obj2;
                return set instanceof CopyOnWriteArraySet ? set : new CopyOnWriteArraySet(set);
            case 1:
                String str = (String) obj2;
                if (str != null) {
                    fh.i0.f22972e.getClass();
                    iA = fh.i0.a.a(str);
                } else {
                    iA = 0;
                }
                cc.n nVar = ag.g0.f588c;
                return String.valueOf(((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000))) + iA);
            case 2:
                gc.f.b bVar = (gc.f.b) obj2;
                gc.f fVarMinusKey = ((gc.f) obj).minusKey(bVar.getKey());
                gc.g gVar = gc.g.f23466a;
                if (fVarMinusKey == gVar) {
                    return bVar;
                }
                gc.e.a aVar = gc.e.a.f23465a;
                gc.e eVar = (gc.e) fVarMinusKey.get(aVar);
                if (eVar == null) {
                    cVar = new gc.c(fVarMinusKey, bVar);
                } else {
                    gc.f fVarMinusKey2 = fVarMinusKey.minusKey(aVar);
                    if (fVarMinusKey2 == gVar) {
                        return new gc.c(bVar, eVar);
                    }
                    cVar = new gc.c(new gc.c(fVarMinusKey2, bVar), eVar);
                }
                return cVar;
            default:
                ((studio.scillarium.ottnavigator.c) obj2).Z();
                return cc.r.f5602a;
        }
    }
}
