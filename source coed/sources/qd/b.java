package qd;

import kotlin.jvm.internal.m;
import x3.l;

/* JADX INFO: loaded from: classes3.dex */
public final class b implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f31631a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f31632b;

    /* JADX WARN: Multi-variable type inference failed */
    public b(pc.a aVar) {
        this.f31632b = (m) aVar;
    }

    public b(l lVar) {
        this.f31632b = lVar;
    }

    /* JADX WARN: Type inference failed for: r0v2, types: [kotlin.jvm.internal.m, pc.a] */
    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f31631a) {
            case 0:
                ((m) this.f31632b).invoke();
                break;
            default:
                l lVar = (l) this.f31632b;
                lVar.f36665d.a(new e8.m(lVar));
                break;
        }
    }
}
