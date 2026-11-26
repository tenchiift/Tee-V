package fh;

import android.app.Activity;
import android.content.Context;
import sh.g4;
import sh.q1;
import studio.scillarium.ottnavigator.ui.Bread;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class v implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23031a;

    public /* synthetic */ v(int i10) {
        this.f23031a = i10;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        boolean z10 = true;
        z10 = true;
        int i10 = 0;
        switch (this.f23031a) {
            case 0:
                return ((i0.b) obj).f22983a.f29893h;
            case 1:
                return ((i0.b) obj).f22983a.f29892g;
            case 2:
                pc.a aVar = (pc.a) obj2;
                ig.h hVar = new ig.h(((Context) obj).getApplicationContext());
                if (hVar.a() && hg.b.c()) {
                    aVar.invoke();
                } else {
                    ag.g0.d(new ig.a(i10, hVar, aVar));
                }
                return cc.r.f5602a;
            case 3:
                final Activity activity = (Activity) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(113442971189248L, strArr);
                ah.a.f(113460151058432L, strArr);
                studio.scillarium.ottnavigator.c.k0((studio.scillarium.ottnavigator.c) obj2, false, false, 7);
                og.b0.k(ah.a.f(113468740993024L, strArr), ah.a.f(113490215829504L, strArr));
                new g4(null, null, new com.unity3d.services.core.configuration.a(activity, z10 ? 1 : 0), new pc.q() { // from class: lh.n
                    @Override // pc.q
                    public final Object invoke(Object obj3, Object obj4, Object obj5) {
                        String str;
                        ng.h hVar2 = (ng.h) obj3;
                        ng.e eVar = (ng.e) obj4;
                        ng.c cVar = (ng.c) obj5;
                        String[] strArr2 = xa.k.f36809a;
                        ah.a.f(113369956745216L, strArr2);
                        ah.a.f(113391431581696L, strArr2);
                        ah.a.f(113404316483584L, strArr2);
                        if (cVar != null) {
                            str = cVar.f29019c;
                        } else {
                            ng.c cVar2 = eVar.f29048f;
                            str = cVar2 != null ? cVar2.f29019c : null;
                        }
                        nh.u.a.a(activity, 1, eVar, hVar2, new Bread(str, eVar.f29043a), 0L, null, false, false, 0, 992);
                        return cc.r.f5602a;
                    }
                }, 102).m(activity);
                return cc.r.f5602a;
            case 4:
                ag.a0 a0Var = (ag.a0) obj2;
                cc.n nVar = ag.g0.f588c;
                if (androidx.appcompat.app.q.b(365, ((ag.a0) obj).f565a) >= System.currentTimeMillis() + ag.g0.f586a && (a0Var == null || androidx.appcompat.app.q.b(182, a0Var.f565a) >= System.currentTimeMillis() + ag.g0.f586a)) {
                    z10 = false;
                }
                return Boolean.valueOf(z10);
            default:
                ((q1) obj2).y();
                return cc.r.f5602a;
        }
    }
}
