package g6;

import android.net.Uri;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class j implements c7.i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c7.i f23220a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f23221b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final w.a f23222c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final byte[] f23223d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23224e;

    public j(c7.i iVar, int i10, w.a aVar) {
        d7.a.b(i10 > 0);
        this.f23220a = iVar;
        this.f23221b = i10;
        this.f23222c = aVar;
        this.f23223d = new byte[1];
        this.f23224e = i10;
    }

    @Override // c7.i
    public final Map<String, List<String>> c() {
        return this.f23220a.c();
    }

    @Override // c7.i
    public final void close() {
        throw new UnsupportedOperationException();
    }

    @Override // c7.i
    public final Uri getUri() {
        return this.f23220a.getUri();
    }

    @Override // c7.i
    public final void h(c7.c0 c0Var) {
        c0Var.getClass();
        this.f23220a.h(c0Var);
    }

    @Override // c7.i
    public final long m(c7.l lVar) {
        throw new UnsupportedOperationException();
    }

    @Override // c7.g
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        long jMax;
        int i12 = this.f23224e;
        c7.i iVar = this.f23220a;
        if (i12 == 0) {
            byte[] bArr2 = this.f23223d;
            int i13 = 0;
            if (iVar.read(bArr2, 0, 1) != -1) {
                int i14 = (bArr2[0] & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 4;
                if (i14 != 0) {
                    byte[] bArr3 = new byte[i14];
                    int i15 = i14;
                    while (i15 > 0) {
                        int i16 = iVar.read(bArr3, i13, i15);
                        if (i16 != -1) {
                            i13 += i16;
                            i15 -= i16;
                        }
                    }
                    while (i14 > 0 && bArr3[i14 - 1] == 0) {
                        i14--;
                    }
                    if (i14 > 0) {
                        d7.x xVar = new d7.x(bArr3, i14);
                        w.a aVar = this.f23222c;
                        if (aVar.f23313m) {
                            w wVar = w.this;
                            Map<String, String> map = w.L;
                            jMax = Math.max(wVar.w(), aVar.f23310i);
                        } else {
                            jMax = aVar.f23310i;
                        }
                        long j = jMax;
                        int iA = xVar.a();
                        z zVar = aVar.f23312l;
                        zVar.getClass();
                        zVar.c(iA, xVar);
                        zVar.d(j, 1, iA, 0, null);
                        aVar.f23313m = true;
                    }
                }
                this.f23224e = this.f23221b;
            }
            return -1;
        }
        int i17 = iVar.read(bArr, i10, Math.min(this.f23224e, i11));
        if (i17 != -1) {
            this.f23224e -= i17;
        }
        return i17;
    }
}
