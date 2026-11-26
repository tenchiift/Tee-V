package vh;

import android.app.Activity;

/* JADX INFO: loaded from: classes4.dex */
public final class j implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ og.a0.a f35892a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ og.v f35893b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.a f35894c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Activity f35895d;

    public j(og.a0.a aVar, og.v vVar, pc.a aVar2, Activity activity) {
        this.f35892a = aVar;
        this.f35893b = vVar;
        this.f35894c = aVar2;
        this.f35895d = activity;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            new sh.a(this.f35892a, this.f35893b, this.f35894c, 2).m(this.f35895d);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
