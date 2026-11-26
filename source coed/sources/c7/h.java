package c7;

import android.net.Uri;
import android.util.Base64;
import c5.c1;
import d7.j0;
import java.io.IOException;
import java.net.URLDecoder;

/* JADX INFO: loaded from: classes.dex */
public final class h extends e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public l f5404e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public byte[] f5405f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f5406g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f5407h;

    @Override // c7.i
    public final void close() {
        if (this.f5405f != null) {
            this.f5405f = null;
            r();
        }
        this.f5404e = null;
    }

    @Override // c7.i
    public final Uri getUri() {
        l lVar = this.f5404e;
        if (lVar != null) {
            return lVar.f5414a;
        }
        return null;
    }

    @Override // c7.i
    public final long m(l lVar) throws IOException {
        s(lVar);
        this.f5404e = lVar;
        Uri uri = lVar.f5414a;
        long j = lVar.f5419f;
        String scheme = uri.getScheme();
        d7.a.a("Unsupported scheme: " + scheme, "data".equals(scheme));
        String schemeSpecificPart = uri.getSchemeSpecificPart();
        int i10 = j0.f21513a;
        String[] strArrSplit = schemeSpecificPart.split(",", -1);
        if (strArrSplit.length != 2) {
            throw new c1("Unexpected URI format: " + uri, null, true, 0);
        }
        String str = strArrSplit[1];
        if (strArrSplit[0].contains(";base64")) {
            try {
                this.f5405f = Base64.decode(str, 0);
            } catch (IllegalArgumentException e10) {
                throw new c1(androidx.appcompat.widget.y.e("Error while parsing Base64 encoded string: ", str), e10, true, 0);
            }
        } else {
            this.f5405f = URLDecoder.decode(str, p9.c.f30911a.name()).getBytes(p9.c.f30913c);
        }
        long j10 = lVar.f5418e;
        byte[] bArr = this.f5405f;
        if (j10 > bArr.length) {
            this.f5405f = null;
            throw new j(2008);
        }
        int i11 = (int) j10;
        this.f5406g = i11;
        int length = bArr.length - i11;
        this.f5407h = length;
        if (j != -1) {
            this.f5407h = (int) Math.min(length, j);
        }
        t(lVar);
        return j != -1 ? j : this.f5407h;
    }

    @Override // c7.g
    public final int read(byte[] bArr, int i10, int i11) {
        if (i11 == 0) {
            return 0;
        }
        int i12 = this.f5407h;
        if (i12 == 0) {
            return -1;
        }
        int iMin = Math.min(i11, i12);
        byte[] bArr2 = this.f5405f;
        int i13 = j0.f21513a;
        System.arraycopy(bArr2, this.f5406g, bArr, i10, iMin);
        this.f5406g += iMin;
        this.f5407h -= iMin;
        q(iMin);
        return iMin;
    }
}
