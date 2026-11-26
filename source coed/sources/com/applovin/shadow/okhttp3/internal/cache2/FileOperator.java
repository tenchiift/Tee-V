package com.applovin.shadow.okhttp3.internal.cache2;

import com.applovin.shadow.okio.Buffer;
import java.io.IOException;
import java.nio.channels.FileChannel;

/* JADX INFO: loaded from: classes.dex */
public final class FileOperator {
    private final FileChannel fileChannel;

    public FileOperator(FileChannel fileChannel) {
        this.fileChannel = fileChannel;
    }

    public final void read(long j, Buffer buffer, long j10) throws IOException {
        if (j10 < 0) {
            throw new IndexOutOfBoundsException();
        }
        long j11 = j;
        long j12 = j10;
        while (j12 > 0) {
            long jTransferTo = this.fileChannel.transferTo(j11, j12, buffer);
            j11 += jTransferTo;
            j12 -= jTransferTo;
        }
    }

    public final void write(long j, Buffer buffer, long j10) throws IOException {
        if (j10 < 0 || j10 > buffer.size()) {
            throw new IndexOutOfBoundsException();
        }
        long j11 = j;
        long j12 = j10;
        while (j12 > 0) {
            long jTransferFrom = this.fileChannel.transferFrom(buffer, j11, j12);
            j11 += jTransferFrom;
            j12 -= jTransferFrom;
        }
    }
}
