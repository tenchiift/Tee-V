package oh;

import android.os.Handler;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: loaded from: classes4.dex */
public final class c2 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f30195a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ p1 f30196b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ boolean f30197c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ boolean f30198d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ boolean f30199e;

    public c2(RecyclerView recyclerView, p1 p1Var, boolean z10, boolean z11, boolean z12) {
        this.f30195a = recyclerView;
        this.f30196b = p1Var;
        this.f30197c = z10;
        this.f30198d = z11;
        this.f30199e = z12;
    }

    @Override // java.lang.Runnable
    public final void run() {
        RecyclerView recyclerView = this.f30195a;
        try {
            recyclerView.setAlpha(1.0f);
            recyclerView.requestFocus();
            cc.n nVar = ag.g0.f588c;
            Integer num = 50;
            long jLongValue = num.longValue();
            g2 g2Var = new g2(this.f30196b, this.f30197c, this.f30198d, this.f30199e);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(g2Var);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(g2Var, jLongValue);
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
