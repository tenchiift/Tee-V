package z2;

import java.io.Closeable;
import vd.c0;
import vd.z;

/* JADX INFO: loaded from: classes.dex */
public final class l extends r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final z f37296a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final vd.l f37297b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f37298c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Closeable f37299d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f37300e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public c0 f37301f;

    public l(z zVar, vd.l lVar, String str, Closeable closeable) {
        this.f37296a = zVar;
        this.f37297b = lVar;
        this.f37298c = str;
        this.f37299d = closeable;
    }

    @Override // z2.r
    public final synchronized z a() {
        if (this.f37300e) {
            throw new IllegalStateException("closed");
        }
        return this.f37296a;
    }

    @Override // z2.r
    public final z b() {
        return a();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final synchronized void close() {
        try {
            this.f37300e = true;
            c0 c0Var = this.f37301f;
            if (c0Var != null) {
                m3.j.a(c0Var);
            }
            Closeable closeable = this.f37299d;
            if (closeable != null) {
                m3.j.a(closeable);
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }

    @Override // z2.r
    public final r.a d() {
        return null;
    }

    @Override // z2.r
    public final synchronized vd.g h() {
        if (this.f37300e) {
            throw new IllegalStateException("closed");
        }
        c0 c0Var = this.f37301f;
        if (c0Var != null) {
            return c0Var;
        }
        c0 c0Var2 = new c0(this.f37297b.k(this.f37296a));
        this.f37301f = c0Var2;
        return c0Var2;
    }
}
