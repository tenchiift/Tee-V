package le;

import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public abstract class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public byte[] f27796a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public transient Integer f27797b;

    public abstract void a(DataOutputStream dataOutputStream) throws IOException;

    public final void b() {
        if (this.f27796a != null) {
            return;
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            a(new DataOutputStream(byteArrayOutputStream));
            this.f27796a = byteArrayOutputStream.toByteArray();
        } catch (IOException e10) {
            throw new AssertionError(e10);
        }
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof h)) {
            return false;
        }
        if (obj == this) {
            return true;
        }
        h hVar = (h) obj;
        hVar.b();
        b();
        return Arrays.equals(this.f27796a, hVar.f27796a);
    }

    public final int hashCode() {
        if (this.f27797b == null) {
            b();
            this.f27797b = Integer.valueOf(Arrays.hashCode(this.f27796a));
        }
        return this.f27797b.intValue();
    }
}
