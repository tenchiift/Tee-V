package z2;

import java.io.File;
import vd.b0;
import vd.c0;
import vd.z;

/* JADX INFO: loaded from: classes.dex */
public final class t extends r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final r.a f37331a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f37332b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public vd.g f37333c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public pc.a<? extends File> f37334d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public z f37335e;

    public t(vd.g gVar, pc.a<? extends File> aVar, r.a aVar2) {
        this.f37331a = aVar2;
        this.f37333c = gVar;
        this.f37334d = aVar;
    }

    @Override // z2.r
    public final synchronized z a() {
        if (this.f37332b) {
            throw new IllegalStateException("closed");
        }
        z zVar = this.f37335e;
        if (zVar != null) {
            return zVar;
        }
        File file = (File) this.f37334d.invoke();
        if (!file.isDirectory()) {
            throw new IllegalStateException("cacheDirectory must be a directory.");
        }
        String str = z.f35459b;
        z zVarA = z.a.a(File.createTempFile("tmp", null, file));
        b0 b0Var = new b0(vd.l.f35440a.j(zVarA));
        try {
            b0Var.O(this.f37333c);
            try {
                b0Var.close();
                th = null;
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Throwable th3) {
            th = th3;
            try {
                b0Var.close();
            } catch (Throwable th4) {
                a1.h.b(th, th4);
            }
        }
        if (th != null) {
            throw th;
        }
        this.f37333c = null;
        this.f37335e = zVarA;
        this.f37334d = null;
        return zVarA;
    }

    @Override // z2.r
    public final synchronized z b() {
        if (this.f37332b) {
            throw new IllegalStateException("closed");
        }
        return this.f37335e;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final synchronized void close() {
        try {
            this.f37332b = true;
            vd.g gVar = this.f37333c;
            if (gVar != null) {
                m3.j.a(gVar);
            }
            z zVar = this.f37335e;
            if (zVar != null) {
                vd.l.f35440a.d(zVar);
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }

    @Override // z2.r
    public final r.a d() {
        return this.f37331a;
    }

    @Override // z2.r
    public final synchronized vd.g h() {
        if (this.f37332b) {
            throw new IllegalStateException("closed");
        }
        vd.g gVar = this.f37333c;
        if (gVar != null) {
            return gVar;
        }
        c0 c0Var = new c0(vd.l.f35440a.k(this.f37335e));
        this.f37333c = c0Var;
        return c0Var;
    }
}
