package mg;

import ag.g0;
import android.app.Activity;
import og.a0;

/* JADX INFO: loaded from: classes4.dex */
public final class k implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Activity f28414a;

    public k(Activity activity) {
        this.f28414a = activity;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            new sh.a((a0.a) dc.s.b0(a0.f29884c), null, null, 12).m(this.f28414a);
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
