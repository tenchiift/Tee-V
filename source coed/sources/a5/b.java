package a5;

import android.content.Context;
import android.content.res.AssetManager;
import android.net.Uri;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class b implements r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AssetManager f329a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j f330b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f331c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public InputStream f332d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f333e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f334f;

    public static final class a extends IOException {
    }

    public b(Context context, j jVar) {
        this.f329a = context.getAssets();
        this.f330b = jVar;
    }

    @Override // a5.e
    public final long a(g gVar) throws a {
        try {
            Uri uri = gVar.f347a;
            long j = gVar.f349c;
            Uri uri2 = gVar.f347a;
            this.f331c = uri.toString();
            String path = uri2.getPath();
            if (path.startsWith("/android_asset/")) {
                path = path.substring(15);
            } else if (path.startsWith("/")) {
                path = path.substring(1);
            }
            this.f331c = uri2.toString();
            InputStream inputStreamOpen = this.f329a.open(path, 1);
            this.f332d = inputStreamOpen;
            if (inputStreamOpen.skip(j) < j) {
                throw new EOFException();
            }
            long j10 = gVar.f350d;
            if (j10 != -1) {
                this.f333e = j10;
            } else {
                long jAvailable = this.f332d.available();
                this.f333e = jAvailable;
                if (jAvailable == 2147483647L) {
                    this.f333e = -1L;
                }
            }
            this.f334f = true;
            j jVar = this.f330b;
            if (jVar != null) {
                jVar.d();
            }
            return this.f333e;
        } catch (IOException e10) {
            throw new a(e10);
        }
    }

    @Override // a5.e
    public final void close() throws Throwable {
        j jVar = this.f330b;
        this.f331c = null;
        InputStream inputStream = this.f332d;
        if (inputStream != null) {
            try {
                try {
                    inputStream.close();
                    this.f332d = null;
                    if (this.f334f) {
                        this.f334f = false;
                        if (jVar != null) {
                            jVar.c();
                        }
                    }
                } catch (IOException e10) {
                    throw new a(e10);
                }
            } catch (Throwable th2) {
                this.f332d = null;
                if (this.f334f) {
                    this.f334f = false;
                    if (jVar != null) {
                        jVar.c();
                    }
                }
                throw th2;
            }
        }
    }

    @Override // a5.r
    public final String getUri() {
        return this.f331c;
    }

    @Override // a5.e
    public final int read(byte[] bArr, int i10, int i11) throws a {
        long j = this.f333e;
        if (j == 0) {
            return -1;
        }
        if (j != -1) {
            try {
                i11 = (int) Math.min(j, i11);
            } catch (IOException e10) {
                throw new a(e10);
            }
        }
        int i12 = this.f332d.read(bArr, i10, i11);
        if (i12 > 0) {
            long j10 = this.f333e;
            if (j10 != -1) {
                this.f333e = j10 - ((long) i12);
            }
            j jVar = this.f330b;
            if (jVar != null) {
                jVar.b(i12);
            }
        }
        return i12;
    }
}
