package nd;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.net.InetAddress;
import kd.q;

/* JADX INFO: loaded from: classes3.dex */
public final class f implements q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d f28996a;

    public f(d dVar) {
        this.f28996a = dVar;
    }

    @Override // kd.q
    public final void a() {
    }

    @Override // kd.q
    public final long b() {
        return this.f28996a.f28988a;
    }

    @Override // kd.q
    public final int c() {
        return this.f28996a.c();
    }

    @Override // kd.q
    public final String d() {
        return this.f28996a.f28990c;
    }

    @Override // kd.q
    public final String e() {
        return this.f28996a.f28992e.b("X-TelepathyAddress.sony.com");
    }

    @Override // kd.q
    public final void f(ByteArrayOutputStream byteArrayOutputStream) throws IOException {
        this.f28996a.f(byteArrayOutputStream);
    }

    @Override // kd.q
    public final String g() {
        return this.f28996a.f28989b;
    }

    @Override // kd.q
    public final InetAddress getLocalAddress() {
        return this.f28996a.f28993f;
    }

    @Override // kd.q
    public final String getLocation() {
        return this.f28996a.f28991d;
    }

    public final String toString() {
        return this.f28996a.f28992e.toString();
    }
}
