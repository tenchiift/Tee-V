package c7;

import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.content.res.Resources;
import android.net.Uri;
import android.text.TextUtils;
import d7.j0;
import java.io.EOFException;
import java.io.FileInputStream;
import java.io.IOException;
import java.nio.channels.FileChannel;

/* JADX INFO: loaded from: classes.dex */
public final class a0 extends e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Resources f5363e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f5364f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Uri f5365g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AssetFileDescriptor f5366h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public FileInputStream f5367i;
    public long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f5368k;

    public static class a extends j {
    }

    public a0(Context context) {
        super(false);
        this.f5363e = context.getResources();
        this.f5364f = context.getPackageName();
    }

    public static Uri buildRawResourceUri(int i10) {
        return Uri.parse("rawresource:///" + i10);
    }

    /* JADX WARN: Bottom block not found for handler: all -> 0x000e */
    /* JADX WARN: Bottom block not found for handler: all -> 0x004e */
    @Override // c7.i
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final void close() throws c7.a0.a {
        /*
            r5 = this;
            r0 = 0
            r5.f5365g = r0
            r1 = 2000(0x7d0, float:2.803E-42)
            r2 = 0
            java.io.FileInputStream r3 = r5.f5367i     // Catch: java.lang.Throwable -> Le java.io.IOException -> L10
            if (r3 == 0) goto L12
            r3.close()     // Catch: java.lang.Throwable -> Le java.io.IOException -> L10
            goto L12
        Le:
            r3 = move-exception
            goto L44
        L10:
            r3 = move-exception
            goto L3e
        L12:
            r5.f5367i = r0
            android.content.res.AssetFileDescriptor r3 = r5.f5366h     // Catch: java.lang.Throwable -> L1c java.io.IOException -> L1e
            if (r3 == 0) goto L20
            r3.close()     // Catch: java.lang.Throwable -> L1c java.io.IOException -> L1e
            goto L20
        L1c:
            r1 = move-exception
            goto L32
        L1e:
            r3 = move-exception
            goto L2c
        L20:
            r5.f5366h = r0
            boolean r0 = r5.f5368k
            if (r0 == 0) goto L2b
            r5.f5368k = r2
            r5.r()
        L2b:
            return
        L2c:
            c7.a0$a r4 = new c7.a0$a     // Catch: java.lang.Throwable -> L1c
            r4.<init>(r0, r3, r1)     // Catch: java.lang.Throwable -> L1c
            throw r4     // Catch: java.lang.Throwable -> L1c
        L32:
            r5.f5366h = r0
            boolean r0 = r5.f5368k
            if (r0 == 0) goto L3d
            r5.f5368k = r2
            r5.r()
        L3d:
            throw r1
        L3e:
            c7.a0$a r4 = new c7.a0$a     // Catch: java.lang.Throwable -> Le
            r4.<init>(r0, r3, r1)     // Catch: java.lang.Throwable -> Le
            throw r4     // Catch: java.lang.Throwable -> Le
        L44:
            r5.f5367i = r0
            android.content.res.AssetFileDescriptor r4 = r5.f5366h     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L50
            if (r4 == 0) goto L52
            r4.close()     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L50
            goto L52
        L4e:
            r1 = move-exception
            goto L64
        L50:
            r3 = move-exception
            goto L5e
        L52:
            r5.f5366h = r0
            boolean r0 = r5.f5368k
            if (r0 == 0) goto L5d
            r5.f5368k = r2
            r5.r()
        L5d:
            throw r3
        L5e:
            c7.a0$a r4 = new c7.a0$a     // Catch: java.lang.Throwable -> L4e
            r4.<init>(r0, r3, r1)     // Catch: java.lang.Throwable -> L4e
            throw r4     // Catch: java.lang.Throwable -> L4e
        L64:
            r5.f5366h = r0
            boolean r0 = r5.f5368k
            if (r0 == 0) goto L6f
            r5.f5368k = r2
            r5.r()
        L6f:
            throw r1
        */
        throw new UnsupportedOperationException("Method not decompiled: c7.a0.close():void");
    }

    @Override // c7.i
    public final Uri getUri() {
        return this.f5365g;
    }

    /* JADX WARN: Code duplicated, block: B:84:0x009a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // c7.i
    public final long m(l lVar) throws a {
        int identifier;
        Uri uri = lVar.f5414a;
        long j = lVar.f5419f;
        long j10 = lVar.f5418e;
        this.f5365g = uri;
        boolean zEquals = TextUtils.equals("rawresource", uri.getScheme());
        Resources resources = this.f5363e;
        if (zEquals) {
            try {
                String lastPathSegment = uri.getLastPathSegment();
                lastPathSegment.getClass();
                identifier = Integer.parseInt(lastPathSegment);
            } catch (NumberFormatException unused) {
                throw new a("Resource identifier must be an integer.", null, 1004);
            }
        } else {
            if (TextUtils.equals("android.resource", uri.getScheme()) && uri.getPathSegments().size() == 1) {
                String lastPathSegment2 = uri.getLastPathSegment();
                lastPathSegment2.getClass();
                if (lastPathSegment2.matches("\\d+")) {
                    String lastPathSegment3 = uri.getLastPathSegment();
                    lastPathSegment3.getClass();
                    identifier = Integer.parseInt(lastPathSegment3);
                }
            }
            if (!TextUtils.equals("android.resource", uri.getScheme())) {
                throw new a("URI must either use scheme rawresource or android.resource", null, 1004);
            }
            String path = uri.getPath();
            path.getClass();
            if (path.startsWith("/")) {
                path = path.substring(1);
            }
            String host = uri.getHost();
            identifier = resources.getIdentifier(a0.a.c(new StringBuilder(), TextUtils.isEmpty(host) ? "" : a9.a.d(host, ":"), path), "raw", this.f5364f);
            if (identifier == 0) {
                throw new a("Resource not found.", null, 2005);
            }
        }
        s(lVar);
        try {
            AssetFileDescriptor assetFileDescriptorOpenRawResourceFd = resources.openRawResourceFd(identifier);
            this.f5366h = assetFileDescriptorOpenRawResourceFd;
            if (assetFileDescriptorOpenRawResourceFd == null) {
                throw new a("Resource is compressed: " + uri, null, 2000);
            }
            long length = assetFileDescriptorOpenRawResourceFd.getLength();
            FileInputStream fileInputStream = new FileInputStream(assetFileDescriptorOpenRawResourceFd.getFileDescriptor());
            this.f5367i = fileInputStream;
            try {
                if (length != -1 && j10 > length) {
                    throw new a(null, null, 2008);
                }
                long startOffset = assetFileDescriptorOpenRawResourceFd.getStartOffset();
                long jSkip = fileInputStream.skip(startOffset + j10) - startOffset;
                if (jSkip != j10) {
                    throw new a(null, null, 2008);
                }
                if (length == -1) {
                    FileChannel channel = fileInputStream.getChannel();
                    if (channel.size() == 0) {
                        this.j = -1L;
                    } else {
                        long size = channel.size() - channel.position();
                        this.j = size;
                        if (size < 0) {
                            throw new a(null, null, 2008);
                        }
                    }
                } else {
                    long j11 = length - jSkip;
                    this.j = j11;
                    if (j11 < 0) {
                        throw new j(2008);
                    }
                }
                if (j != -1) {
                    long j12 = this.j;
                    this.j = j12 == -1 ? j : Math.min(j12, j);
                }
                this.f5368k = true;
                t(lVar);
                return j != -1 ? j : this.j;
            } catch (a e10) {
                throw e10;
            } catch (IOException e11) {
                throw new a(null, e11, 2000);
            }
        } catch (Resources.NotFoundException e12) {
            throw new a(null, e12, 2005);
        }
    }

    @Override // c7.g
    public final int read(byte[] bArr, int i10, int i11) throws a {
        if (i11 == 0) {
            return 0;
        }
        long j = this.j;
        if (j != 0) {
            if (j != -1) {
                try {
                    i11 = (int) Math.min(j, i11);
                } catch (IOException e10) {
                    throw new a(null, e10, 2000);
                }
            }
            FileInputStream fileInputStream = this.f5367i;
            int i12 = j0.f21513a;
            int i13 = fileInputStream.read(bArr, i10, i11);
            if (i13 != -1) {
                long j10 = this.j;
                if (j10 != -1) {
                    this.j = j10 - ((long) i13);
                }
                q(i13);
                return i13;
            }
            if (this.j != -1) {
                throw new a("End of stream reached having not read sufficient data.", new EOFException(), 2000);
            }
        }
        return -1;
    }
}
