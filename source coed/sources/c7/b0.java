package c7;

import android.net.Uri;
import java.io.IOException;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class b0 implements i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final i f5374a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f5375b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Uri f5376c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Map<String, List<String>> f5377d;

    public b0(i iVar) {
        iVar.getClass();
        this.f5374a = iVar;
        this.f5376c = Uri.EMPTY;
        this.f5377d = Collections.EMPTY_MAP;
    }

    @Override // c7.i
    public final Map<String, List<String>> c() {
        return this.f5374a.c();
    }

    @Override // c7.i
    public final void close() throws IOException {
        this.f5374a.close();
    }

    @Override // c7.i
    public final Uri getUri() {
        return this.f5374a.getUri();
    }

    @Override // c7.i
    public final void h(c0 c0Var) {
        c0Var.getClass();
        this.f5374a.h(c0Var);
    }

    @Override // c7.i
    public final long m(l lVar) throws IOException {
        this.f5376c = lVar.f5414a;
        this.f5377d = Collections.EMPTY_MAP;
        i iVar = this.f5374a;
        long jM = iVar.m(lVar);
        Uri uri = iVar.getUri();
        uri.getClass();
        this.f5376c = uri;
        this.f5377d = iVar.c();
        return jM;
    }

    @Override // c7.g
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        int i12 = this.f5374a.read(bArr, i10, i11);
        if (i12 != -1) {
            this.f5375b += (long) i12;
        }
        return i12;
    }
}
