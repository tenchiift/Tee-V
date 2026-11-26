package a5;

import android.content.Context;
import android.net.Uri;
import android.text.TextUtils;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class l implements r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final k f382a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m f383b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final b f384c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final d f385d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public r f386e;

    public l(Context context, j jVar, String str) {
        this.f382a = new k(str, jVar);
        this.f383b = new m(jVar);
        this.f384c = new b(context, jVar);
        this.f385d = new d(context, jVar);
    }

    @Override // a5.e
    public final long a(g gVar) throws IOException {
        a1.h.f(this.f386e == null);
        Uri uri = gVar.f347a;
        String scheme = uri.getScheme();
        int i10 = b5.r.f4539a;
        String scheme2 = uri.getScheme();
        boolean zIsEmpty = TextUtils.isEmpty(scheme2);
        b bVar = this.f384c;
        if (zIsEmpty || scheme2.equals("file")) {
            if (uri.getPath().startsWith("/android_asset/")) {
                this.f386e = bVar;
            } else {
                this.f386e = this.f383b;
            }
        } else if ("asset".equals(scheme)) {
            this.f386e = bVar;
        } else if ("content".equals(scheme)) {
            this.f386e = this.f385d;
        } else {
            this.f386e = this.f382a;
        }
        return this.f386e.a(gVar);
    }

    @Override // a5.e
    public final void close() throws IOException {
        r rVar = this.f386e;
        if (rVar != null) {
            try {
                rVar.close();
            } finally {
                this.f386e = null;
            }
        }
    }

    @Override // a5.r
    public final String getUri() {
        r rVar = this.f386e;
        if (rVar == null) {
            return null;
        }
        return rVar.getUri();
    }

    @Override // a5.e
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        return this.f386e.read(bArr, i10, i11);
    }
}
