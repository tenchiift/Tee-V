package l5;

import com.google.android.exoplayer2.Format;
import java.io.EOFException;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class g implements w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte[] f27338a = new byte[4096];

    @Override // l5.w
    public final void a(int i10, d7.x xVar) {
        xVar.B(i10);
    }

    @Override // l5.w
    public final void b(Format format) {
    }

    @Override // l5.w
    public final void c(int i10, d7.x xVar) {
        xVar.B(i10);
    }

    @Override // l5.w
    public final void d(long j, int i10, int i11, int i12, w.a aVar) {
    }

    @Override // l5.w
    public final int e(c7.g gVar, int i10, boolean z10) throws IOException {
        byte[] bArr = this.f27338a;
        int i11 = gVar.read(bArr, 0, Math.min(bArr.length, i10));
        if (i11 != -1) {
            return i11;
        }
        if (z10) {
            return -1;
        }
        throw new EOFException();
    }
}
