package a5;

import android.content.ContentResolver;
import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.net.Uri;
import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import java.io.EOFException;
import java.io.FileInputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class d implements r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ContentResolver f335a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j f336b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public AssetFileDescriptor f337c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public FileInputStream f338d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f339e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f340f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f341g;

    public static class a extends IOException {
    }

    public d(Context context, j jVar) {
        this.f335a = context.getContentResolver();
        this.f336b = jVar;
    }

    @Override // a5.e
    public final long a(g gVar) throws a {
        try {
            Uri uri = gVar.f347a;
            long j = gVar.f349c;
            this.f339e = uri.toString();
            this.f337c = this.f335a.openAssetFileDescriptor(gVar.f347a, AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ);
            FileInputStream fileInputStream = new FileInputStream(this.f337c.getFileDescriptor());
            this.f338d = fileInputStream;
            if (fileInputStream.skip(j) < j) {
                throw new EOFException();
            }
            long j10 = gVar.f350d;
            if (j10 != -1) {
                this.f340f = j10;
            } else {
                long jAvailable = this.f338d.available();
                this.f340f = jAvailable;
                if (jAvailable == 0) {
                    this.f340f = -1L;
                }
            }
            this.f341g = true;
            j jVar = this.f336b;
            if (jVar != null) {
                jVar.d();
            }
            return this.f340f;
        } catch (IOException e10) {
            throw new a(e10);
        }
    }

    /* JADX WARN: Bottom block not found for handler: all -> 0x000e */
    @Override // a5.e
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final void close() throws java.lang.Throwable {
        /*
            r5 = this;
            a5.j r0 = r5.f336b
            r1 = 0
            r5.f339e = r1
            r2 = 0
            java.io.FileInputStream r3 = r5.f338d     // Catch: java.lang.Throwable -> Le java.io.IOException -> L10
            if (r3 == 0) goto L12
            r3.close()     // Catch: java.lang.Throwable -> Le java.io.IOException -> L10
            goto L12
        Le:
            r3 = move-exception
            goto L48
        L10:
            r3 = move-exception
            goto L42
        L12:
            r5.f338d = r1
            android.content.res.AssetFileDescriptor r3 = r5.f337c     // Catch: java.lang.Throwable -> L1c java.io.IOException -> L1e
            if (r3 == 0) goto L20
            r3.close()     // Catch: java.lang.Throwable -> L1c java.io.IOException -> L1e
            goto L20
        L1c:
            r3 = move-exception
            goto L34
        L1e:
            r3 = move-exception
            goto L2e
        L20:
            r5.f337c = r1
            boolean r1 = r5.f341g
            if (r1 == 0) goto L2d
            r5.f341g = r2
            if (r0 == 0) goto L2d
            r0.c()
        L2d:
            return
        L2e:
            a5.d$a r4 = new a5.d$a     // Catch: java.lang.Throwable -> L1c
            r4.<init>(r3)     // Catch: java.lang.Throwable -> L1c
            throw r4     // Catch: java.lang.Throwable -> L1c
        L34:
            r5.f337c = r1
            boolean r1 = r5.f341g
            if (r1 == 0) goto L41
            r5.f341g = r2
            if (r0 == 0) goto L41
            r0.c()
        L41:
            throw r3
        L42:
            a5.d$a r4 = new a5.d$a     // Catch: java.lang.Throwable -> Le
            r4.<init>(r3)     // Catch: java.lang.Throwable -> Le
            throw r4     // Catch: java.lang.Throwable -> Le
        L48:
            r5.f338d = r1
            android.content.res.AssetFileDescriptor r4 = r5.f337c     // Catch: java.lang.Throwable -> L52 java.io.IOException -> L54
            if (r4 == 0) goto L56
            r4.close()     // Catch: java.lang.Throwable -> L52 java.io.IOException -> L54
            goto L56
        L52:
            r3 = move-exception
            goto L6a
        L54:
            r3 = move-exception
            goto L64
        L56:
            r5.f337c = r1
            boolean r1 = r5.f341g
            if (r1 == 0) goto L63
            r5.f341g = r2
            if (r0 == 0) goto L63
            r0.c()
        L63:
            throw r3
        L64:
            a5.d$a r4 = new a5.d$a     // Catch: java.lang.Throwable -> L52
            r4.<init>(r3)     // Catch: java.lang.Throwable -> L52
            throw r4     // Catch: java.lang.Throwable -> L52
        L6a:
            r5.f337c = r1
            boolean r1 = r5.f341g
            if (r1 == 0) goto L77
            r5.f341g = r2
            if (r0 == 0) goto L77
            r0.c()
        L77:
            throw r3
        */
        throw new UnsupportedOperationException("Method not decompiled: a5.d.close():void");
    }

    @Override // a5.r
    public final String getUri() {
        return this.f339e;
    }

    @Override // a5.e
    public final int read(byte[] bArr, int i10, int i11) throws a {
        long j = this.f340f;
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
        int i12 = this.f338d.read(bArr, i10, i11);
        if (i12 > 0) {
            long j10 = this.f340f;
            if (j10 != -1) {
                this.f340f = j10 - ((long) i12);
            }
            j jVar = this.f336b;
            if (jVar != null) {
                jVar.b(i12);
            }
        }
        return i12;
    }
}
