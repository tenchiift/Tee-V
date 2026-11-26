package le;

import java.io.DataOutputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class p extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f27832c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public transient String f27833d;

    public p(byte[] bArr) {
        this.f27832c = bArr;
    }

    @Override // le.h
    public final void a(DataOutputStream dataOutputStream) throws IOException {
        dataOutputStream.write(this.f27832c);
    }

    public final String toString() {
        if (this.f27833d == null) {
            this.f27833d = ne.b.a(this.f27832c);
        }
        return this.f27833d;
    }
}
