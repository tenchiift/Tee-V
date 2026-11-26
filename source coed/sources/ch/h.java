package ch;

import ah.e2;
import android.app.Activity;
import cc.r;
import java.util.ArrayList;
import kg.f3;
import kg.j1;
import sh.b0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class h implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5948a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5949b;

    public /* synthetic */ h(Object obj, int i10) {
        this.f5948a = i10;
        this.f5949b = obj;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f5948a;
        String[] strArr = xa.k.f36809a;
        Object obj2 = this.f5949b;
        switch (i10) {
            case 0:
                j1 j1Var = (j1) obj2;
                o.a aVar = (o.a) obj;
                ah.a.f(145474837282816L, strArr);
                String str = aVar.f5965b;
                if (!aVar.f5964a) {
                    str = null;
                }
                j1Var.invoke(str);
                break;
            case 1:
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, r>> jVar = studio.scillarium.ottnavigator.c.o0;
                ((studio.scillarium.ottnavigator.c) obj2).a0();
                break;
            case 2:
                kg.k kVar = (kg.k) obj2;
                ah.a.f(203418241073152L, strArr);
                new mg.h(kVar.f26826a, (String) obj, kVar.j, 2).f(false);
                break;
            case 3:
                ArrayList arrayList = (ArrayList) obj2;
                ng.e eVar = (ng.e) obj;
                if (kotlin.jvm.internal.l.a(eVar.q().f910s, Boolean.TRUE)) {
                    arrayList.add(eVar);
                }
                break;
            case 4:
                e2.f761a.getClass();
                ((sh.h.c) obj).a(!e2.f768h.z((jh.j) obj2));
                break;
            default:
                b0 b0Var = (b0) obj2;
                b0Var.f32704c = f3.f26615h0.d();
                b0Var.a();
                break;
        }
        return r.f5602a;
    }
}
