package sh;

import android.app.Activity;
import android.view.View;

/* JADX INFO: loaded from: classes4.dex */
public final class c implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ g4 f32730a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ View f32731b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Activity f32732c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ jg.q0 f32733d;

    public c(g4 g4Var, View view, Activity activity, jg.q0 q0Var) {
        this.f32730a = g4Var;
        this.f32731b = view;
        this.f32732c = activity;
        this.f32733d = q0Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        g4 g4Var = this.f32730a;
        try {
            w4 w4Var = g4Var.f32751b;
            if (w4Var == null) {
                w4Var = null;
            }
            w4Var.setContentView(this.f32731b);
            g4Var.a(this.f32732c);
            this.f32733d.invoke();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
