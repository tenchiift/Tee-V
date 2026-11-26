package a5;

import android.net.Uri;
import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import java.io.EOFException;
import java.io.IOException;
import java.io.RandomAccessFile;

/* JADX INFO: loaded from: classes.dex */
public final class m implements r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j f387a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public RandomAccessFile f388b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f389c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f390d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f391e;

    public static class a extends IOException {
    }

    public m(j jVar) {
        this.f387a = jVar;
    }

    @Override // a5.e
    public final long a(g gVar) throws a {
        try {
            Uri uri = gVar.f347a;
            long j = gVar.f349c;
            this.f389c = uri.toString();
            RandomAccessFile randomAccessFile = new RandomAccessFile(gVar.f347a.getPath(), AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ);
            this.f388b = randomAccessFile;
            randomAccessFile.seek(j);
            long length = gVar.f350d;
            if (length == -1) {
                length = this.f388b.length() - j;
            }
            this.f390d = length;
            if (length < 0) {
                throw new EOFException();
            }
            this.f391e = true;
            j jVar = this.f387a;
            if (jVar != null) {
                jVar.d();
            }
            return this.f390d;
        } catch (IOException e10) {
            throw new a(e10);
        }
    }

    @Override // a5.e
    public final void close() throws Throwable {
        j jVar = this.f387a;
        this.f389c = null;
        RandomAccessFile randomAccessFile = this.f388b;
        if (randomAccessFile != null) {
            try {
                try {
                    randomAccessFile.close();
                    this.f388b = null;
                    if (this.f391e) {
                        this.f391e = false;
                        if (jVar != null) {
                            jVar.c();
                        }
                    }
                } catch (IOException e10) {
                    throw new a(e10);
                }
            } catch (Throwable th2) {
                this.f388b = null;
                if (this.f391e) {
                    this.f391e = false;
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
        return this.f389c;
    }

    @Override // a5.e
    public final int read(byte[] bArr, int i10, int i11) throws a {
        long j = this.f390d;
        if (j == 0) {
            return -1;
        }
        try {
            int i12 = this.f388b.read(bArr, i10, (int) Math.min(j, i11));
            if (i12 > 0) {
                this.f390d -= (long) i12;
                j jVar = this.f387a;
                if (jVar != null) {
                    jVar.b(i12);
                }
            }
            return i12;
        } catch (IOException e10) {
            throw new a(e10);
        }
    }
}
