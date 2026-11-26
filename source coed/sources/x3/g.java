package x3;

import android.net.ConnectivityManager;
import android.net.NetworkInfo;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j f36637a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final s3.c f36638b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f36639c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Runnable f36640d;

    public g(j jVar, s3.c cVar, int i10, Runnable runnable) {
        this.f36637a = jVar;
        this.f36638b = cVar;
        this.f36639c = i10;
        this.f36640d = runnable;
    }

    @Override // java.lang.Runnable
    public final void run() {
        final j jVar = this.f36637a;
        z3.b bVar = jVar.f36654f;
        final s3.c cVar = this.f36638b;
        final int i10 = this.f36639c;
        Runnable runnable = this.f36640d;
        try {
            y3.c cVar2 = jVar.f36651c;
            cVar2.getClass();
            bVar.a(new androidx.appcompat.app.m(cVar2));
            NetworkInfo activeNetworkInfo = ((ConnectivityManager) jVar.f36649a.getSystemService("connectivity")).getActiveNetworkInfo();
            if (activeNetworkInfo == null || !activeNetworkInfo.isConnected()) {
                bVar.a(new z3.b.a(jVar, cVar, i10) { // from class: x3.i

                    /* JADX INFO: renamed from: a, reason: collision with root package name */
                    public final j f36646a;

                    /* JADX INFO: renamed from: b, reason: collision with root package name */
                    public final s3.c f36647b;

                    /* JADX INFO: renamed from: c, reason: collision with root package name */
                    public final int f36648c;

                    {
                        this.f36646a = jVar;
                        this.f36647b = cVar;
                        this.f36648c = i10;
                    }

                    @Override // z3.b.a
                    public final Object execute() {
                        this.f36646a.f36652d.a(this.f36647b, this.f36648c + 1);
                        return null;
                    }
                });
            } else {
                jVar.a(cVar, i10);
            }
        } catch (z3.a unused) {
            jVar.f36652d.a(cVar, i10 + 1);
        } finally {
            runnable.run();
        }
    }
}
