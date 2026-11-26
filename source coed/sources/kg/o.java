package kg;

import android.app.Activity;

/* JADX INFO: loaded from: classes4.dex */
public final class o implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Activity f26870a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ hh.o f26871b;

    public o(Activity activity, hh.o oVar) {
        this.f26870a = activity;
        this.f26871b = oVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            new sh.b3("EPG", new p(0, new kotlin.jvm.internal.y(), this.f26871b)).a(this.f26870a);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
