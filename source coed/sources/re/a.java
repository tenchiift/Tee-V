package re;

import cd.q0;
import java.util.zip.CRC32;

/* JADX INFO: loaded from: classes.dex */
public final class a extends c {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final CRC32 f32133c = new CRC32();

    public a() {
        this.f32136a = 4;
        this.f32137b = "CRC32";
    }

    @Override // re.c
    public final byte[] a() {
        byte[] bArr = new byte[4];
        CRC32 crc32 = this.f32133c;
        q0.j(0, bArr, (int) crc32.getValue());
        crc32.reset();
        return bArr;
    }

    @Override // re.c
    public final void c(byte[] bArr, int i10, int i11) {
        this.f32133c.update(bArr, i10, i11);
    }
}
