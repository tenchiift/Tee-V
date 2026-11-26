package nh;

import ag.g0;
import java.util.ArrayList;
import og.i0;
import studio.scillarium.ottnavigator.PlayerActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class e0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PlayerActivity f29118a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final u f29119b;

    public e0(u uVar, PlayerActivity playerActivity) {
        this.f29118a = playerActivity;
        this.f29119b = uVar;
    }

    /* JADX WARN: Code duplicated, block: B:29:0x0059  */
    @Override // java.lang.Runnable
    public final void run() {
        long jF;
        fg.c cVar;
        try {
            xg.b bVar = this.f29119b.f29210x;
            if (bVar != null) {
                i0 i0Var = this.f29118a.f33405s;
                if (i0Var == null) {
                    i0Var = null;
                }
                if (i0Var.r()) {
                    if (this.f29119b.e()) {
                        i0 i0Var2 = this.f29118a.f33405s;
                        if (i0Var2 == null) {
                            i0Var2 = null;
                        }
                        jF = i0Var2.f();
                    } else if (!this.f29119b.g() || (cVar = this.f29119b.f29199l.f29133a) == null || cVar.f22874g <= 0) {
                        jF = 0;
                    } else {
                        cc.n nVar = g0.f588c;
                        long jCurrentTimeMillis = (System.currentTimeMillis() + g0.f586a) - cVar.f22874g;
                        if (jCurrentTimeMillis >= 0) {
                            jF = jCurrentTimeMillis;
                        } else {
                            jF = 0;
                        }
                    }
                    ArrayList arrayListA = bVar.a(jF);
                    if (arrayListA == null || arrayListA.isEmpty()) {
                        ((u.b) this.f29119b.f29212z.getValue()).a().a();
                    } else {
                        ((u.b) this.f29119b.f29212z.getValue()).a().b(arrayListA);
                    }
                    ((lh.e) this.f29118a.f33403q.getValue()).postDelayed(this, 333L);
                    return;
                }
            }
            this.f29118a.f33404r = null;
            ((u.b) this.f29119b.f29212z.getValue()).a().a();
        } catch (Exception e10) {
            g0.b(e10, null);
            if (this.f29118a.isFinishing()) {
                return;
            }
            ((lh.e) this.f29118a.f33403q.getValue()).postDelayed(this, 333L);
        }
    }
}
