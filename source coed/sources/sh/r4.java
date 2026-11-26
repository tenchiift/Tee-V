package sh;

import android.content.Intent;

/* JADX INFO: loaded from: classes4.dex */
public final class r4 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ q4 f33269a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Intent f33270b;

    public r4(q4 q4Var, Intent intent) {
        this.f33269a = q4Var;
        this.f33270b = intent;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f33269a.d().startListening(this.f33270b);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
