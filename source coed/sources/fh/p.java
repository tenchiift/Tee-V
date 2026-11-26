package fh;

import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final class p implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23023a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f23024b;

    public /* synthetic */ p(Object obj, int i10) {
        this.f23023a = i10;
        this.f23024b = obj;
    }

    @Override // pc.a
    public final Object invoke() {
        Map map;
        int i10 = this.f23023a;
        Object obj = this.f23024b;
        switch (i10) {
            case 0:
                cg.l lVar = cg.l.f5882s;
                lVar.getClass();
                cg.w wVarB = cg.k.b(lVar, null);
                if (wVarB == null || (map = wVarB.f5919c) == null) {
                    map = dc.v.f21756a;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(map);
                cc.n nVar = ag.g0.f588c;
                linkedHashMap.put((String) obj, String.valueOf(((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000))) - 1625769738));
                lVar.a(new cg.w((fg.c) null, linkedHashMap, (cg.r) null, 11));
                break;
            default:
                ((wh.e) obj).b();
                break;
        }
        return cc.r.f5602a;
    }
}
