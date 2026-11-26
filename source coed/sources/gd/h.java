package gd;

import zc.g0;

/* JADX INFO: loaded from: classes3.dex */
public final class h extends g {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Runnable f23501c;

    public h(Runnable runnable, long j, com.unity3d.scar.adapter.common.a aVar) {
        super(j, aVar);
        this.f23501c = runnable;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f23501c.run();
        } finally {
            this.f23500b.getClass();
        }
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("Task[");
        Runnable runnable = this.f23501c;
        sb2.append(runnable.getClass().getSimpleName());
        sb2.append('@');
        sb2.append(g0.b(runnable));
        sb2.append(", ");
        sb2.append(this.f23499a);
        sb2.append(", ");
        sb2.append(this.f23500b);
        sb2.append(']');
        return sb2.toString();
    }
}
