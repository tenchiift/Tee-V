package nd;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.net.InetAddress;
import kd.k;
import kd.q;

/* JADX INFO: loaded from: classes3.dex */
public final class e implements q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final k f28994a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d f28995b;

    public e(k kVar, d dVar) {
        this.f28994a = kVar;
        this.f28995b = dVar;
    }

    @Override // kd.q
    public final void a() {
    }

    @Override // kd.q
    public final long b() {
        return this.f28995b.f28988a;
    }

    @Override // kd.q
    public final int c() {
        return this.f28995b.c();
    }

    @Override // kd.q
    public final String d() {
        return this.f28995b.f28990c;
    }

    @Override // kd.q
    public final String e() {
        return this.f28995b.f28992e.b("X-TelepathyAddress.sony.com");
    }

    @Override // kd.q
    public final void f(ByteArrayOutputStream byteArrayOutputStream) throws IOException {
        this.f28995b.f(byteArrayOutputStream);
    }

    @Override // kd.q
    public final String g() {
        return this.f28995b.f28989b;
    }

    @Override // kd.q
    public final InetAddress getLocalAddress() {
        return this.f28995b.f28993f;
    }

    @Override // kd.q
    public final String getLocation() {
        return this.f28995b.f28991d;
    }

    public final String toString() {
        return this.f28995b.f28992e.toString();
    }
}
