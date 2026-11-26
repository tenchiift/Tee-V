package s5;

import d7.p;
import d7.x;
import java.nio.ByteBuffer;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final UUID f32499a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f32500b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final byte[] f32501c;

        public a(UUID uuid, int i10, byte[] bArr) {
            this.f32499a = uuid;
            this.f32500b = i10;
            this.f32501c = bArr;
        }
    }

    public static byte[] a(UUID uuid, UUID[] uuidArr, byte[] bArr) {
        int length = (bArr != null ? bArr.length : 0) + 32;
        if (uuidArr != null) {
            length += (uuidArr.length * 16) + 4;
        }
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(length);
        byteBufferAllocate.putInt(length);
        byteBufferAllocate.putInt(1886614376);
        byteBufferAllocate.putInt(uuidArr != null ? 16777216 : 0);
        byteBufferAllocate.putLong(uuid.getMostSignificantBits());
        byteBufferAllocate.putLong(uuid.getLeastSignificantBits());
        if (uuidArr != null) {
            byteBufferAllocate.putInt(uuidArr.length);
            for (UUID uuid2 : uuidArr) {
                byteBufferAllocate.putLong(uuid2.getMostSignificantBits());
                byteBufferAllocate.putLong(uuid2.getLeastSignificantBits());
            }
        }
        if (bArr != null && bArr.length != 0) {
            byteBufferAllocate.putInt(bArr.length);
            byteBufferAllocate.put(bArr);
        }
        return byteBufferAllocate.array();
    }

    public static a b(byte[] bArr) {
        x xVar = new x(bArr);
        if (xVar.f21583c >= 32) {
            xVar.A(0);
            if (xVar.d() == xVar.a() + 4 && xVar.d() == 1886614376) {
                int iB = s5.a.b(xVar.d());
                if (iB > 1) {
                    a9.b.e(iB, "Unsupported pssh version: ", "PsshAtomUtil");
                    return null;
                }
                UUID uuid = new UUID(xVar.k(), xVar.k());
                if (iB == 1) {
                    xVar.B(xVar.t() * 16);
                }
                int iT = xVar.t();
                if (iT == xVar.a()) {
                    byte[] bArr2 = new byte[iT];
                    xVar.c(0, bArr2, iT);
                    return new a(uuid, iB, bArr2);
                }
            }
        }
        return null;
    }

    public static byte[] c(UUID uuid, byte[] bArr) {
        a aVarB = b(bArr);
        if (aVarB == null) {
            return null;
        }
        UUID uuid2 = aVarB.f32499a;
        if (uuid.equals(uuid2)) {
            return aVarB.f32501c;
        }
        p.f("PsshAtomUtil", "UUID mismatch. Expected: " + uuid + ", got: " + uuid2 + ".");
        return null;
    }
}
