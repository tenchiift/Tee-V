package hh;

import java.io.Serializable;
import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.List;
import sh.g4;
import sh.w4;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q implements pc.q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24116a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Serializable f24117b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f24118c;

    public /* synthetic */ q(int i10, Serializable serializable, Object obj) {
        this.f24116a = i10;
        this.f24117b = serializable;
        this.f24118c = obj;
    }

    @Override // pc.q
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        switch (this.f24116a) {
            case 0:
                LinkedHashMap linkedHashMap = (LinkedHashMap) this.f24117b;
                v vVar = (v) this.f24118c;
                String str = (String) obj;
                List list = (List) obj2;
                Object aVar = linkedHashMap.get(str);
                if (aVar == null) {
                    aVar = new v.a(vVar, str, dc.u.f21755a, null);
                    linkedHashMap.put(str, aVar);
                }
                v.a aVar2 = (v.a) aVar;
                aVar2.f24132b = dc.s.l0(list, (Collection) aVar2.f24132b);
                break;
            default:
                kotlin.jvm.internal.w wVar = (kotlin.jvm.internal.w) this.f24117b;
                g4 g4Var = (g4) this.f24118c;
                ng.h hVar = (ng.h) obj;
                ng.e eVar = (ng.e) obj2;
                ng.c cVar = (ng.c) obj3;
                wVar.f27027a = true;
                if (g4Var.f32797e) {
                    w4 w4Var = g4Var.f32751b;
                    if (w4Var == null) {
                        w4Var = null;
                    }
                    w4Var.dismiss();
                }
                g4Var.f32801i.invoke(hVar, eVar, cVar);
                break;
        }
        return cc.r.f5602a;
    }
}
