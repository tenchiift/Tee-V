package oh;

import android.os.Handler;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: loaded from: classes4.dex */
public final class d2 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f30216a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ p1 f30217b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ boolean f30218c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ boolean f30219d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ boolean f30220e;

    public d2(RecyclerView recyclerView, p1 p1Var, boolean z10, boolean z11, boolean z12) {
        this.f30216a = recyclerView;
        this.f30217b = p1Var;
        this.f30218c = z10;
        this.f30219d = z11;
        this.f30220e = z12;
    }

    @Override // java.lang.Runnable
    public final void run() {
        RecyclerView recyclerView = this.f30216a;
        try {
            recyclerView.setAlpha(1.0f);
            recyclerView.requestFocus();
            cc.n nVar = vh.p.f35950a;
            boolean zI = vh.p.i();
            p1 p1Var = this.f30217b;
            if (!zI) {
                p1.c cVar = p1Var.V;
                if (cVar == null) {
                    cVar = null;
                }
                if (cVar.j.f28487h.size() >= 20) {
                    cd.q0.k(p1Var.K(), 2, new e2(p1Var), f2.f30291a);
                }
            }
            cc.n nVar2 = ag.g0.f588c;
            Integer num = 50;
            long jLongValue = num.longValue();
            h2 h2Var = new h2(p1Var, this.f30218c, this.f30219d, this.f30220e);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(h2Var);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(h2Var, jLongValue);
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
