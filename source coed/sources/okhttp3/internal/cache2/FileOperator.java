package okhttp3.internal.cache2;

import java.io.IOException;
import java.nio.channels.FileChannel;
import vd.e;

/* JADX INFO: loaded from: classes3.dex */
public final class FileOperator {
    private final FileChannel fileChannel;

    public FileOperator(FileChannel fileChannel) {
        this.fileChannel = fileChannel;
    }

    public final void read(long j, e eVar, long j10) throws IOException {
        if (j10 < 0) {
            throw new IndexOutOfBoundsException();
        }
        long j11 = j;
        long j12 = j10;
        while (j12 > 0) {
            long jTransferTo = this.fileChannel.transferTo(j11, j12, eVar);
            j11 += jTransferTo;
            j12 -= jTransferTo;
        }
    }

    public final void write(long j, e eVar, long j10) throws IOException {
        if (j10 < 0 || j10 > eVar.f35400b) {
            throw new IndexOutOfBoundsException();
        }
        long j11 = j;
        long j12 = j10;
        while (j12 > 0) {
            long jTransferFrom = this.fileChannel.transferFrom(eVar, j11, j12);
            j11 += jTransferFrom;
            j12 -= jTransferFrom;
        }
    }
}
