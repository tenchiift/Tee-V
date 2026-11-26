package f4;

import c4.g0;

/* JADX INFO: loaded from: classes.dex */
public final class a implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ g0 f22650a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ b f22651b;

    public a(b bVar, g0 g0Var) {
        this.f22651b = bVar;
        this.f22650a = g0Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        b bVar = this.f22651b;
        bVar.f22653b.f(bVar.f22665o, this.f22650a);
    }
}
