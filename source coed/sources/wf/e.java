package wf;

import ag.g0;
import c4.a0;
import java.util.LinkedList;

/* JADX INFO: loaded from: classes.dex */
public final class e implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ a0 f36404a;

    public e(a0 a0Var) {
        this.f36404a = a0Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            a0 a0Var = this.f36404a;
            c cVar = (c) ((LinkedList) a0Var.f4746b).poll();
            if (cVar == null) {
                return;
            }
            cVar.f36403b = a0Var;
            cVar.d();
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
