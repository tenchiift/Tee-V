package ce;

import androidx.appcompat.app.s;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.util.Arrays;
import le.u;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final de.a f5838a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final u.b f5839b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final u.a f5840c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public byte[] f5841d;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public b(de.a aVar, u.b bVar) {
        this(aVar, bVar, 0);
        u.a aVar2 = u.a.IN;
    }

    public b(de.a aVar, u.b bVar, int i10) {
        u.a aVar2 = u.a.IN;
        this.f5838a = aVar;
        this.f5839b = bVar;
        this.f5840c = aVar2;
    }

    public b(DataInputStream dataInputStream, byte[] bArr) throws IOException {
        this.f5838a = de.a.r(dataInputStream, bArr);
        this.f5839b = u.b.a(dataInputStream.readUnsignedShort());
        this.f5840c = u.a.f27857e.get(Integer.valueOf(dataInputStream.readUnsignedShort()));
    }

    public final byte[] a() {
        if (this.f5841d == null) {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(512);
            DataOutputStream dataOutputStream = new DataOutputStream(byteArrayOutputStream);
            try {
                this.f5838a.z(dataOutputStream);
                dataOutputStream.writeShort(this.f5839b.f27874a);
                dataOutputStream.writeShort(this.f5840c.f27859a);
                dataOutputStream.flush();
                this.f5841d = byteArrayOutputStream.toByteArray();
            } catch (IOException e10) {
                throw new RuntimeException(e10);
            }
        }
        return this.f5841d;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof b) {
            return Arrays.equals(a(), ((b) obj).a());
        }
        return false;
    }

    public final int hashCode() {
        return Arrays.hashCode(a());
    }

    public final String toString() {
        return s.f(this.f5838a.f21810b, ".\t", String.valueOf(this.f5840c), "\t", String.valueOf(this.f5839b));
    }
}
