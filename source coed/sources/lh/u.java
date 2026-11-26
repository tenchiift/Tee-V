package lh;

import ag.g0;
import ah.e2;
import ah.i0;
import android.app.Activity;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.os.Handler;
import android.util.JsonReader;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import kg.g3;
import oh.i1;
import sh.a3;
import sh.z0;
import studio.scillarium.ottnavigator.R;
import vh.m1;
import vh.p1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class u implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f27969a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f27970b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f27971c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f27972d;

    public /* synthetic */ u(Object obj, Object obj2, Object obj3, int i10) {
        this.f27969a = i10;
        this.f27970b = obj;
        this.f27971c = obj2;
        this.f27972d = obj3;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f27969a;
        int i11 = 0;
        Object obj = this.f27972d;
        Object obj2 = this.f27971c;
        Object obj3 = this.f27970b;
        switch (i10) {
            case 0:
                v vVar = (v) obj2;
                g3.a.c(g3.f26686i, g3.T1, ((Map.Entry) obj3).getKey());
                vVar.f();
                vVar.d((z0) obj);
                break;
            case 1:
                Activity activity = (Activity) obj3;
                mg.h hVar = (mg.h) obj2;
                mg.n nVar = (mg.n) obj;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                new a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.password), false, null, 6).q(activity, new mg.e(hVar, activity, nVar, i11), new fh.f(hVar, activity, nVar, 4));
                break;
            case 2:
                oh.u.e((ng.c) obj3, (Activity) obj2, (pc.a) obj);
                break;
            case 3:
                i1 i1Var = (i1) obj3;
                i1Var.f30358c.f24130a.q().a(new hh.u(i11, (hh.v.a) obj, (hh.v.b) obj2));
                boolean z10 = m1.f35931a;
                Activity activity2 = i1Var.f30356a;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                a3.c.e(R.string.map_channel_to_epg_after, activity2, null);
                break;
            case 4:
                ph.a.a((Activity) obj3, (ng.e) obj2, (ng.a) obj);
                break;
            case 5:
                uh.g gVar = (uh.g) obj3;
                e2.f761a.getClass();
                List listL = i0.l(e2.f765e, gVar.f34825f.f34807d, false, 62);
                cc.n nVar2 = g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                uh.f fVar = new uh.f((sh.x) obj2, gVar, listL, (ng.e) obj);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(fVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(fVar, jLongValue);
                }
                break;
            case 6:
                JsonReader jsonReader = (JsonReader) obj3;
                cc.n nVar3 = ag.k.f605a;
                ag.k.d(jsonReader, new cg.j(jsonReader, (String) obj2, (ArrayList) obj, 1));
                break;
            case 7:
                Activity activity3 = (Activity) obj3;
                sh.x xVar = (sh.x) obj2;
                pc.a aVar = (pc.a) obj;
                PackageManager packageManager = activity3.getPackageManager();
                List<ApplicationInfo> installedApplications = packageManager.getInstalledApplications(128);
                List list = (List) studio.scillarium.ottnavigator.a.f33451d.d();
                ArrayList arrayList = new ArrayList(list != null ? list : dc.u.f21755a);
                cc.n nVar4 = g0.f588c;
                Integer num2 = -1;
                long jLongValue2 = num2.longValue();
                p1 p1Var = new p1(xVar, installedApplications, packageManager, arrayList, activity3, aVar);
                if (jLongValue2 <= 0) {
                    ((Handler) g0.f588c.getValue()).post(p1Var);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(p1Var, jLongValue2);
                }
                break;
            default:
                wh.a.c(new jh.z((String) obj3, (String) obj2, (mg.c) obj, 5));
                break;
        }
        return cc.r.f5602a;
    }
}
