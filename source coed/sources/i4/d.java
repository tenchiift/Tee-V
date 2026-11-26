package i4;

import com.google.android.exoplayer.MediaFormat;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class d implements m {
    @Override // i4.m
    public final void g(long j, int i10, int i11, int i12, byte[] bArr) {
    }

    @Override // i4.m
    public final void h(MediaFormat mediaFormat) {
    }

    @Override // i4.m
    public final void i(int i10, b5.m mVar) {
        mVar.x(i10);
    }

    @Override // i4.m
    public final int j(b bVar, int i10, boolean z10) throws InterruptedException, IOException {
        b bVar2;
        int iMin = Math.min(bVar.f24218f, i10);
        int i11 = bVar.f24218f - iMin;
        bVar.f24218f = i11;
        bVar.f24217e = 0;
        byte[] bArr = bVar.f24216d;
        System.arraycopy(bArr, iMin, bArr, 0, i11);
        if (iMin == 0) {
            bVar2 = bVar;
            iMin = bVar2.d(b.f24212g, 0, Math.min(i10, 4096), 0, true);
        } else {
            bVar2 = bVar;
        }
        if (iMin != -1) {
            bVar2.f24215c += (long) iMin;
        }
        return iMin;
    }
}
