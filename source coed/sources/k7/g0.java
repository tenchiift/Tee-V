package k7;

import java.util.HashSet;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes.dex */
public final class g0 extends TimerTask {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ h0 f26351a;

    public g0(h0 h0Var) {
        this.f26351a = h0Var;
    }

    @Override // java.util.TimerTask, java.lang.Runnable
    public final void run() {
        h0 h0Var = this.f26351a;
        d dVar = h0Var.f26357e;
        HashSet hashSet = h0Var.f26353a;
        int i10 = d.f26331k;
        dVar.z(hashSet);
        dVar.f26333b.postDelayed(this, h0Var.f26354b);
    }
}
