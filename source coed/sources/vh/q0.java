package vh;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Set;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f35977a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ r0 f35978b;

    public /* synthetic */ q0(int i10, r0 r0Var) {
        this.f35977a = i10;
        this.f35978b = r0Var;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f35977a;
        r0 r0Var = this.f35978b;
        switch (i10) {
            case 0:
                r0Var.e();
                break;
            default:
                String[] strArr = xa.k.f36809a;
                sh.h hVar = new sh.h(ah.a.f(10947871637504L, strArr), new l0(0, r0Var), 4);
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_detected);
                ah.a.f(11008001179648L, strArr);
                List listSingletonList = Collections.singletonList(string);
                fh.a.f22888b.getClass();
                fh.a[] aVarArr = (fh.a[]) fh.a.f22889c.getValue();
                ArrayList arrayList = new ArrayList(aVarArr.length);
                for (fh.a aVar : aVarArr) {
                    arrayList.add(aVar.f22898a.get(0));
                }
                List listQ0 = dc.s.q0(dc.s.x0(arrayList));
                Set<String> setZ0 = dc.s.z0(listSingletonList);
                dc.p.P(listQ0, setZ0);
                for (String str : setZ0) {
                    sh.h.d(hVar, str, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new ag.h(8, str, r0Var), 65534);
                }
                hVar.g(r0Var.f35981a);
                break;
        }
        return cc.r.f5602a;
    }
}
