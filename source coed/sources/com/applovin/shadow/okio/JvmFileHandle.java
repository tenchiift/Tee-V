package com.applovin.shadow.okio;

import java.io.RandomAccessFile;

/* JADX INFO: loaded from: classes.dex */
public final class JvmFileHandle extends FileHandle {
    private final RandomAccessFile randomAccessFile;

    public JvmFileHandle(boolean z10, RandomAccessFile randomAccessFile) {
        super(z10);
        this.randomAccessFile = randomAccessFile;
    }

    @Override // com.applovin.shadow.okio.FileHandle
    public synchronized void protectedClose() {
        this.randomAccessFile.close();
    }

    @Override // com.applovin.shadow.okio.FileHandle
    public synchronized void protectedFlush() {
        this.randomAccessFile.getFD().sync();
    }

    @Override // com.applovin.shadow.okio.FileHandle
    public synchronized int protectedRead(long j, byte[] bArr, int i10, int i11) {
        this.randomAccessFile.seek(j);
        int i12 = 0;
        while (i12 < i11) {
            int i13 = this.randomAccessFile.read(bArr, i10, i11 - i12);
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

    @Override // com.applovin.shadow.okio.FileHandle
    public synchronized void protectedResize(long j) throws Throwable {
        try {
            try {
                long size = size();
                long j10 = j - size;
                if (j10 > 0) {
                    int i10 = (int) j10;
                    protectedWrite(size, new byte[i10], 0, i10);
                } else {
                    this.randomAccessFile.setLength(j);
                }
            } catch (Throwable th2) {
                th = th2;
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            throw th;
        }
    }

    @Override // com.applovin.shadow.okio.FileHandle
    public synchronized long protectedSize() {
        return this.randomAccessFile.length();
    }

    @Override // com.applovin.shadow.okio.FileHandle
    public synchronized void protectedWrite(long j, byte[] bArr, int i10, int i11) {
        this.randomAccessFile.seek(j);
        this.randomAccessFile.write(bArr, i10, i11);
    }
}
