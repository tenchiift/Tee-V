package oh;

import com.huawei.openalliance.ad.ppskit.am;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class t3 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ sh.x f30635a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ p3 f30636b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ng.c f30637c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ boolean f30638d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ List f30639e;

    public t3(sh.x xVar, p3 p3Var, ng.c cVar, boolean z10, List list) {
        this.f30635a = xVar;
        this.f30636b = p3Var;
        this.f30637c = cVar;
        this.f30638d = z10;
        this.f30639e = list;
    }

    @Override // java.lang.Runnable
    public final void run() {
        ng.c cVar = this.f30637c;
        p3 p3Var = this.f30636b;
        try {
            this.f30635a.b();
            p3Var.j = cVar;
            boolean z10 = this.f30638d;
            if (!z10) {
                ah.e2.f761a.getClass();
                ah.p2 p2Var = ah.e2.f764d;
                String str = cVar.f29018b;
                p2Var.getClass();
                cg.k.l(am.f13882bb, str);
            }
            p3Var.f30529b.setText(cVar.f29018b);
            if (!z10) {
                List<ng.e> list = this.f30639e;
                p3.c cVar2 = p3Var.f30540n;
                cVar2.f30551i = list;
                cVar2.notifyDataSetChanged();
            }
            if (z10) {
                p3Var.a(0, false);
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
