package ue;

import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;
import java.util.zip.CRC32;
import java.util.zip.CheckedInputStream;
import qe.b0;
import qe.f;
import re.e;

/* JADX INFO: loaded from: classes.dex */
public final class c extends a {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final re.c f34779f;

    public c() {
        super(new f());
        try {
            this.f34779f = new e();
        } catch (NoSuchAlgorithmException unused) {
            this.f34779f = new re.a();
        }
    }

    @Override // ue.a
    public final void a(long j, long j10) throws b0 {
        super.a(j, j10);
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(16);
        byteBufferAllocate.putLong(j);
        byteBufferAllocate.putLong(j10);
        byte[] bArrArray = byteBufferAllocate.array();
        re.c cVar = this.f34779f;
        cVar.getClass();
        cVar.c(bArrArray, 0, bArrArray.length);
    }

    public final void b(InputStream inputStream) throws IOException {
        CRC32 crc32 = new CRC32();
        crc32.update(0);
        CheckedInputStream checkedInputStream = new CheckedInputStream(inputStream, crc32);
        if (se.a.t(checkedInputStream) != this.f34777e) {
            throw new f("XZ Block Header or the start of XZ Index is corrupt");
        }
        c cVar = new c();
        for (long j = 0; j < this.f34777e; j++) {
            try {
                cVar.a(se.a.t(checkedInputStream), se.a.t(checkedInputStream));
                if (cVar.f34774b > this.f34774b || cVar.f34775c > this.f34775c || cVar.f34776d > this.f34776d) {
                    throw new f("XZ Index is corrupt");
                }
            } catch (b0 unused) {
                throw new f("XZ Index is corrupt");
            }
        }
        if (cVar.f34774b != this.f34774b || cVar.f34775c != this.f34775c || cVar.f34776d != this.f34776d || !Arrays.equals(cVar.f34779f.a(), this.f34779f.a())) {
            throw new f("XZ Index is corrupt");
        }
        DataInputStream dataInputStream = new DataInputStream(checkedInputStream);
        for (int iN = (int) (3 & (4 - ((((long) (a8.d.n(this.f34777e) + 1)) + this.f34776d) + 4))); iN > 0; iN--) {
            if (dataInputStream.readUnsignedByte() != 0) {
                throw new f("XZ Index is corrupt");
            }
        }
        long value = crc32.getValue();
        for (int i10 = 0; i10 < 4; i10++) {
            if (((value >>> (i10 * 8)) & 255) != dataInputStream.readUnsignedByte()) {
                throw new f("XZ Index is corrupt");
            }
        }
    }
}
