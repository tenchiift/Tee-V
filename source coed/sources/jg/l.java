package jg;

import ah.e2;
import android.app.Activity;
import androidx.fragment.app.FragmentActivity;
import studio.scillarium.ottnavigator.ui.Bread;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class l implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25715a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25716b;

    public /* synthetic */ l(Object obj, int i10) {
        this.f25715a = i10;
        this.f25716b = obj;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int i10 = this.f25715a;
        String str = null;
        Object obj3 = this.f25716b;
        switch (i10) {
            case 0:
                FragmentActivity fragmentActivity = (FragmentActivity) obj3;
                ng.e eVar = (ng.e) obj;
                ng.c cVar = (ng.c) obj2;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                if (cVar != null) {
                    str = cVar.f29019c;
                } else {
                    ng.c cVar2 = eVar.f29048f;
                    if (cVar2 != null) {
                        str = cVar2.f29019c;
                    }
                }
                nh.u.a.a(fragmentActivity, 0, eVar, null, new Bread(str, eVar.f29043a), 0L, null, false, false, 0, 992);
                return cc.r.f5602a;
            case 1:
                Activity activity = (Activity) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(115899692482560L, strArr);
                ah.a.f(115916872351744L, strArr);
                e2.f761a.getClass();
                ng.e eVarH = ah.i0.h(e2.f765e, ((cg.z) obj3).c());
                if (eVarH != null) {
                    e2.f769i.getClass();
                    ng.c cVar3 = ah.v1.h(eVarH) ? (ng.c) ng.b.f29012a.getValue() : eVarH.f29048f;
                    if (cVar3 != null) {
                        str = cVar3.f29019c;
                    } else {
                        ng.c cVar4 = eVarH.f29048f;
                        if (cVar4 != null) {
                            str = cVar4.f29019c;
                        }
                    }
                    nh.u.a.a(activity, 0, eVarH, null, new Bread(str, eVarH.f29043a), 0L, null, false, false, 0, 992);
                }
                return cc.r.f5602a;
            default:
                return mg.v.b((ag.m) obj, ((mg.t.c) obj3).f28449e, ((Byte) obj2).byteValue());
        }
    }
}
