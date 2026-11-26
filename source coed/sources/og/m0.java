package og;

import android.os.Handler;
import java.lang.ref.WeakReference;
import studio.scillarium.ottnavigator.PlayerActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class m0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ i0 f30070a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f30071b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ long f30072c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ PlayerActivity.c f30073d;

    public m0(i0 i0Var, String str, long j, PlayerActivity.c cVar) {
        this.f30070a = i0Var;
        this.f30071b = str;
        this.f30072c = j;
        this.f30073d = cVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        i0 i0Var = this.f30070a;
        try {
            i0Var.y(this.f30071b);
            long j = this.f30072c;
            if (j > 1000 && !i0Var.j()) {
                cc.n nVar = ag.g0.f588c;
                PlayerActivity playerActivity = i0Var.f29996a.f29189a;
                Integer num = -1;
                long jLongValue = num.longValue();
                n0 n0Var = new n0(new WeakReference(playerActivity), i0Var, j);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(n0Var);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(n0Var, jLongValue);
                }
            }
            this.f30073d.invoke();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
