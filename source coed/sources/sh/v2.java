package sh;

import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class v2 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ r2 f33322a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ List f33323b;

    public v2(r2 r2Var, List list) {
        this.f33322a = r2Var;
        this.f33323b = list;
    }

    @Override // java.lang.Runnable
    public final void run() {
        List<String> list = this.f33323b;
        r2 r2Var = this.f33322a;
        r2.c cVar = r2Var.f33222h;
        try {
            cVar.f33234d = dc.s.h0(list, "; ", null, null, null, 62);
            cVar.f33235e.setText(cVar.f33234d);
            r2Var.d(list, false);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
