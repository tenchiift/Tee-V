package vd;

import java.io.RandomAccessFile;

/* JADX INFO: loaded from: classes3.dex */
public final class s extends j {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final RandomAccessFile f35453d;

    public s(RandomAccessFile randomAccessFile) {
        this.f35453d = randomAccessFile;
    }

    @Override // vd.j
    public final synchronized void a() {
        this.f35453d.close();
    }

    @Override // vd.j
    public final synchronized int b(long j, byte[] bArr, int i10, int i11) {
        this.f35453d.seek(j);
        int i12 = 0;
        while (i12 < i11) {
            int i13 = this.f35453d.read(bArr, i10, i11 - i12);
            if (i13 == -1) {
                if (i12 != 0) {
                    break;
                }
                return -1;
            }
            i12 += i13;
        }
        return i12;
    }

    @Override // vd.j
    public final synchronized long d() {
        return this.f35453d.length();
    }
}
