package k7;

import android.util.Log;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.api.internal.BasePendingResult;
import java.util.ArrayDeque;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes.dex */
public final class y0 extends TimerTask {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ b f26411a;

    public y0(b bVar) {
        this.f26411a = bVar;
    }

    @Override // java.util.TimerTask, java.lang.Runnable
    public final void run() {
        BasePendingResult basePendingResultU;
        final b bVar = this.f26411a;
        ArrayDeque arrayDeque = bVar.f26324h;
        if (arrayDeque.isEmpty() || bVar.f26326k != null || bVar.f26318b == 0) {
            return;
        }
        d dVar = bVar.f26319c;
        int[] iArrE = o7.a.e(arrayDeque);
        dVar.getClass();
        t7.g.b("Must be called from the main thread.");
        if (dVar.A()) {
            q qVar = new q(dVar, iArrE);
            d.B(qVar);
            basePendingResultU = qVar;
        } else {
            basePendingResultU = d.u();
        }
        bVar.f26326k = basePendingResultU;
        basePendingResultU.g(new r7.i() { // from class: k7.x0
            @Override // r7.i
            public final void a(r7.h hVar) {
                Status status = ((d.c) hVar).getStatus();
                int i10 = status.f10663b;
                b bVar2 = bVar;
                if (i10 != 0) {
                    o7.b bVar3 = bVar2.f26317a;
                    Log.w(bVar3.f29671a, bVar3.d("Error fetching queue items, statusCode=" + i10 + ", statusMessage=" + status.f10664c, new Object[0]));
                }
                bVar2.f26326k = null;
                if (bVar2.f26324h.isEmpty()) {
                    return;
                }
                com.google.android.gms.internal.cast.i0 i0Var = bVar2.f26325i;
                y0 y0Var = bVar2.j;
                i0Var.removeCallbacks(y0Var);
                i0Var.postDelayed(y0Var, 500L);
            }
        });
        arrayDeque.clear();
    }
}
