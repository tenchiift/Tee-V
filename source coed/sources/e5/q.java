package e5;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/* JADX INFO: loaded from: classes.dex */
public abstract class q implements g {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public g.a f22256b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public g.a f22257c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public g.a f22258d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public g.a f22259e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public ByteBuffer f22260f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public ByteBuffer f22261g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f22262h;

    public q() {
        ByteBuffer byteBuffer = g.f22196a;
        this.f22260f = byteBuffer;
        this.f22261g = byteBuffer;
        g.a aVar = g.a.f22197e;
        this.f22258d = aVar;
        this.f22259e = aVar;
        this.f22256b = aVar;
        this.f22257c = aVar;
    }

    @Override // e5.g
    public ByteBuffer a() {
        ByteBuffer byteBuffer = this.f22261g;
        this.f22261g = g.f22196a;
        return byteBuffer;
    }

    @Override // e5.g
    public final g.a c(g.a aVar) throws g.b {
        this.f22258d = aVar;
        this.f22259e = e(aVar);
        return isActive() ? this.f22259e : g.a.f22197e;
    }

    @Override // e5.g
    public final void d() {
        this.f22262h = true;
        g();
    }

    public abstract g.a e(g.a aVar) throws g.b;

    public void f() {
    }

    @Override // e5.g
    public final void flush() {
        this.f22261g = g.f22196a;
        this.f22262h = false;
        this.f22256b = this.f22258d;
        this.f22257c = this.f22259e;
        f();
    }

    public void g() {
    }

    public void h() {
    }

    public final ByteBuffer i(int i10) {
        if (this.f22260f.capacity() < i10) {
            this.f22260f = ByteBuffer.allocateDirect(i10).order(ByteOrder.nativeOrder());
        } else {
            this.f22260f.clear();
        }
        ByteBuffer byteBuffer = this.f22260f;
        this.f22261g = byteBuffer;
        return byteBuffer;
    }

    @Override // e5.g
    public boolean isActive() {
        return this.f22259e != g.a.f22197e;
    }

    @Override // e5.g
    public boolean isEnded() {
        return this.f22262h && this.f22261g == g.f22196a;
    }

    @Override // e5.g
    public final void reset() {
        flush();
        this.f22260f = g.f22196a;
        g.a aVar = g.a.f22197e;
        this.f22258d = aVar;
        this.f22259e = aVar;
        this.f22256b = aVar;
        this.f22257c = aVar;
        h();
    }
}
