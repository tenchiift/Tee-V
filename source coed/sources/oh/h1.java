package oh;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class h1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ i1 f30320a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ArrayList f30321b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ hh.v.b f30322c;

    public h1(i1 i1Var, ArrayList arrayList, hh.v.b bVar) {
        this.f30320a = i1Var;
        this.f30321b = arrayList;
        this.f30322c = bVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f30320a.a(this.f30321b, this.f30322c, null);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
