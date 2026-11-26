package oh;

import ah.z4;
import android.app.Activity;
import com.applovin.impl.v8;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class y2 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30716a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30717b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30718c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f30719d;

    public /* synthetic */ y2(Activity activity, pc.a aVar, pc.a aVar2) {
        this.f30716a = 1;
        this.f30718c = aVar;
        this.f30717b = activity;
        this.f30719d = aVar2;
    }

    public /* synthetic */ y2(Object obj, Object obj2, Object obj3, int i10) {
        this.f30716a = i10;
        this.f30717b = obj;
        this.f30718c = obj2;
        this.f30719d = obj3;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = 3;
        switch (this.f30716a) {
            case 0:
                Activity activity = (Activity) this.f30717b;
                og.a0.a aVar = (og.a0.a) this.f30718c;
                h3 h3Var = (h3) this.f30719d;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_delete);
                ah.a.f(130515466190848L, xa.k.f36809a);
                sh.h.a.a(activity, v8.d(string, " ", aVar.f29889d, aw.f3do), null, null, null, null, new z4(i10, aVar, h3Var), 60);
                break;
            case 1:
                pc.a aVar2 = (pc.a) this.f30718c;
                Activity activity2 = (Activity) this.f30717b;
                pc.a aVar3 = (pc.a) this.f30719d;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                new sh.w(new th.a(activity2, new ah.y2(1, activity2, aVar3)), new com.unity3d.services.core.configuration.b(activity2, i10), null, 4).m(activity2);
                break;
            case 2:
                wh.a.c(new kg.h0((String) this.f30717b, (String) this.f30718c, (hh.i) this.f30719d, i10));
                break;
            default:
                wh.t0 t0Var = (wh.t0) this.f30717b;
                String str = (String) this.f30718c;
                wh.e eVar = (wh.e) this.f30719d;
                String[] strArr = xa.j.f36808a;
                int i11 = 16;
                if (t0Var.f36541c - t0Var.f36543e > t0Var.f36540b.size()) {
                    wh.b bVar2 = new wh.b(eVar, 0);
                    if (kotlin.jvm.internal.l.a(ag.h0.E(str), str)) {
                        wh.t0 t0Var2 = wh.a.f36431a;
                        ah.a1 a1Var = new ah.a1(bVar2, i11);
                        ah.a.f(1881195675648L, strArr);
                        ah.a.f(1911260446720L, strArr);
                        ag.g0.d(new z4(8, str, a1Var));
                    } else {
                        bVar2.invoke();
                    }
                } else {
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_all_device_slots_used);
                    ah.a.f(8744553414656L, strArr);
                    new sh.o(null, string2, new ah.u1(eVar, i11)).m(eVar.f36444a);
                }
                break;
        }
        return cc.r.f5602a;
    }
}
