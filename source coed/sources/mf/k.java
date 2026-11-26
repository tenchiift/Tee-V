package mf;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f28311a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final byte[] f28312b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f28313c;

    public k(long j, byte[] bArr) {
        this.f28311a = j;
        this.f28312b = bArr;
        this.f28313c = bArr.length + 30;
    }

    public final void a(OutputStream outputStream, int i10) throws IOException {
        outputStream.write(35);
        ed.j.a(outputStream, String.valueOf(i10));
        outputStream.write(32);
        ed.j.a(outputStream, String.valueOf(this.f28311a));
        ed.j.a(outputStream, " | ");
        outputStream.write(this.f28312b);
        outputStream.write(10);
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof k)) {
            return false;
        }
        k kVar = (k) obj;
        return this.f28311a == kVar.f28311a && Arrays.equals(this.f28312b, kVar.f28312b);
    }

    public final int hashCode() {
        long j = this.f28311a;
        return ((int) (j ^ (j >>> 32))) | Arrays.hashCode(this.f28312b);
    }

    public final String toString() throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        a(byteArrayOutputStream, 0);
        return byteArrayOutputStream.toString();
    }
}
