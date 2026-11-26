package uh;

import ag.g0;
import java.util.List;
import sh.x;

/* JADX INFO: loaded from: classes4.dex */
public final class f implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ x f34816a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ g f34817b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ List f34818c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ ng.e f34819d;

    public f(x xVar, g gVar, List list, ng.e eVar) {
        this.f34816a = xVar;
        this.f34817b = gVar;
        this.f34818c = list;
        this.f34819d = eVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f34816a.b();
            this.f34817b.g(this.f34818c, this.f34819d);
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
