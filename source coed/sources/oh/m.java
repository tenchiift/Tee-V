package oh;

import android.app.Activity;
import java.io.Serializable;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class m implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30426a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30427b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30428c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Serializable f30429d;

    public /* synthetic */ m(Object obj, Object obj2, Serializable serializable, int i10) {
        this.f30426a = i10;
        this.f30427b = obj;
        this.f30428c = obj2;
        this.f30429d = serializable;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        String strE;
        String str;
        int i10 = this.f30426a;
        boolean z10 = true;
        z10 = true;
        Serializable serializable = this.f30429d;
        Object obj3 = this.f30428c;
        Object obj4 = this.f30427b;
        switch (i10) {
            case 0:
                Activity activity = (Activity) obj4;
                lh.f fVar = (lh.f) obj3;
                cc.n nVar = (cc.n) serializable;
                Integer num = (Integer) obj;
                int iIntValue = num.intValue();
                Integer num2 = (Integer) obj2;
                Integer numValueOf = (iIntValue == 0 && num2.intValue() == 0) ? null : iIntValue < 0 ? Integer.valueOf((int) ((ag.h0.s(num) - ag.h0.t(num2)) / 1000)) : Integer.valueOf((int) ((ag.h0.t(num2) + ag.h0.s(num)) / 1000));
                ag.a0 a0VarC = hh.f0.c(numValueOf);
                String[] strArr = xa.k.f36809a;
                if (a0VarC == null) {
                    ah.a.f(127513284050944L, strArr);
                } else {
                    ag.x<SimpleDateFormat> xVar = vh.n.f35940a;
                    vh.n.a(a0VarC.f565a);
                }
                List list = (List) nVar.getValue();
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_time_shift_from_utc);
                ah.a.f(127539053854720L, strArr);
                new lh.t(activity, list, fVar, new kg.a2(29)).b(null, new lh.l(numValueOf, z10 ? 1 : 0));
                break;
            default:
                vg.v vVar = (vg.v) obj4;
                HashMap map = (HashMap) obj3;
                ArrayList arrayList = (ArrayList) serializable;
                Map map2 = (Map) obj;
                String str2 = (String) obj2;
                String str3 = (String) map2.get(fh.g.b.f22925e);
                if (str3 != null) {
                    if (!vVar.f35734b && (map2.containsKey(fh.g.b.f22934o) || map2.containsKey(fh.g.b.f22939t) || map2.containsKey(fh.g.b.f22938s) || map2.containsKey(fh.g.b.f22933n))) {
                        vVar.f35734b = true;
                    }
                    fh.g.b bVar2 = fh.g.b.f22932m;
                    String str4 = (map2.get(bVar2) == null || (str = vVar.f35737e) == null) ? null : str + map2.get(bVar2);
                    String str5 = (String) map2.get(fh.g.b.f22931l);
                    ng.c cVarD = og.m.D(map2, map);
                    ng.e eVar = new ng.e();
                    String str6 = (String) map2.get(fh.g.b.j);
                    eVar.w(null, str3);
                    eVar.f29044b = str6;
                    eVar.f29045c = str3;
                    eVar.x(str5);
                    eVar.f29048f = cVarD;
                    eVar.f29049g = str2;
                    String str7 = (String) map2.get(fh.g.b.f22930k);
                    if (str7 != null) {
                        str6 = str7;
                    }
                    eVar.f29050h = str6;
                    if (str4 != null && !xc.n.J(str4) && xc.n.y(str4, "://", false) && xc.l.w(str4, "http", false) && (strE = ag.h0.E(str4)) != null) {
                        eVar.f29047e = strE;
                    }
                    if (!kotlin.jvm.internal.l.a(map2.get(fh.g.b.f22933n), "1") && !map2.containsKey(fh.g.b.f22934o)) {
                        z10 = false;
                    }
                    eVar.f29052k = z10;
                    arrayList.add(eVar);
                }
                break;
        }
        return cc.r.f5602a;
    }
}
