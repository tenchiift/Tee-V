package kg;

import ah.s4;
import android.app.Activity;
import android.os.Handler;
import java.util.ArrayList;
import java.util.List;
import sh.k3;
import sh.k3.g;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26904a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26905b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26906c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26907d;

    public /* synthetic */ s0(Object obj, Object obj2, Object obj3, int i10) {
        this.f26904a = i10;
        this.f26905b = obj;
        this.f26906c = obj2;
        this.f26907d = obj3;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f26904a;
        int i11 = 4;
        int i12 = 3;
        Object obj = this.f26907d;
        Object obj2 = this.f26906c;
        Object obj3 = this.f26905b;
        switch (i10) {
            case 0:
                v0.f((k) obj3, (z0) obj2, (z0) obj, null, 8);
                break;
            case 1:
                oh.u.e((ng.c) obj3, (Activity) obj2, (pc.a) obj);
                break;
            case 2:
                og.a0.a aVar = (og.a0.a) obj3;
                ArrayList arrayList = new ArrayList();
                ah.e2.f761a.getClass();
                ah.e2.f765e.i(Integer.valueOf(aVar.f29886a), new s4(arrayList, i11));
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                ((oh.b0) obj2).p((Activity) obj, a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_channels), "/", aVar.f29889d), dc.s.r0(arrayList, new gh.m(1)));
                break;
            case 3:
                pc.a aVar2 = (pc.a) obj3;
                Activity activity = (Activity) obj2;
                pc.a aVar3 = (pc.a) obj;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                new sh.w(new th.p(activity, new k1(i12, activity, aVar3)), new lh.k(activity, 2), null, 4).m(activity);
                break;
            case 4:
                k3 k3Var = (k3) obj3;
                ng.c cVar = (ng.c) obj2;
                ng.e eVar = (ng.e) obj;
                ArrayList arrayListD = k3Var.f32946b.d();
                ah.e2.f761a.getClass();
                List listL = ah.i0.l(ah.e2.f765e, cVar, false, 62);
                cc.n nVar = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                k3.g gVar = k3Var.new g(arrayListD, cVar, listL, eVar);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(gVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(gVar, jLongValue);
                }
                break;
            default:
                cc.n nVar2 = vh.b0.f35783a;
                String strF = vh.k.f();
                String[] strArr = xa.j.f36808a;
                ah.a.f(2619930050560L, strArr);
                wh.a.a(new lh.s((pc.l) obj, 2), new zf.a(ah.a.f(2680059592704L, strArr), ah.a.f(2714419331072L, strArr), dc.b0.g(new cc.j(ah.a.f(2740189134848L, strArr), (String) obj3), new cc.j(ah.a.f(2765958938624L, strArr), (String) obj2), new cc.j(ah.a.f(2787433775104L, strArr), vh.b0.a(strF))), true));
                break;
        }
        return cc.r.f5602a;
    }
}
