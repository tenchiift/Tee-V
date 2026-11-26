package c7;

import android.net.Uri;
import android.system.ErrnoException;
import android.system.OsConstants;
import android.text.TextUtils;
import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import d7.j0;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.RandomAccessFile;

/* JADX INFO: loaded from: classes.dex */
public final class t extends e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public RandomAccessFile f5492e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Uri f5493f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f5494g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f5495h;

    public static class a extends j {
    }

    public static final class b {
        /* JADX INFO: Access modifiers changed from: private */
        public static boolean b(Throwable th2) {
            return (th2 instanceof ErrnoException) && ((ErrnoException) th2).errno == OsConstants.EACCES;
        }
    }

    @Override // c7.i
    public final void close() throws a {
        this.f5493f = null;
        try {
            try {
                RandomAccessFile randomAccessFile = this.f5492e;
                if (randomAccessFile != null) {
                    randomAccessFile.close();
                }
                this.f5492e = null;
                if (this.f5495h) {
                    this.f5495h = false;
                    r();
                }
            } catch (IOException e10) {
                throw new a(e10, 2000);
            }
        } catch (Throwable th2) {
            this.f5492e = null;
            if (this.f5495h) {
                this.f5495h = false;
                r();
            }
            throw th2;
        }
    }

    @Override // c7.i
    public final Uri getUri() {
        return this.f5493f;
    }

    @Override // c7.i
    public final long m(l lVar) throws a {
        Uri uri = lVar.f5414a;
        long j = lVar.f5418e;
        this.f5493f = uri;
        s(lVar);
        try {
            String path = uri.getPath();
            path.getClass();
            RandomAccessFile randomAccessFile = new RandomAccessFile(path, AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ);
            this.f5492e = randomAccessFile;
            try {
                randomAccessFile.seek(j);
                long length = lVar.f5419f;
                if (length == -1) {
                    length = this.f5492e.length() - j;
                }
                this.f5494g = length;
                if (length < 0) {
                    throw new a(null, null, 2008);
                }
                this.f5495h = true;
                t(lVar);
                return this.f5494g;
            } catch (IOException e10) {
                throw new a(e10, 2000);
            }
        } catch (FileNotFoundException e11) {
            if (TextUtils.isEmpty(uri.getQuery()) && TextUtils.isEmpty(uri.getFragment())) {
                throw new a(uri.getPath() + " : " + e11.getMessage(), e11, (j0.f21513a < 21 || !b.b(e11.getCause())) ? 2005 : 2006);
            }
            String path2 = uri.getPath();
            String query = uri.getQuery();
            String fragment = uri.getFragment();
            StringBuilder sbF = a0.g.f("uri has query and/or fragment, which are not supported. Did you call Uri.parse() on a string containing '?' or '#'? Use Uri.fromFile(new File(path)) to avoid this. path=", path2, ",query=", query, ",fragment=");
            sbF.append(fragment);
            throw new a(sbF.toString(), e11, 1004);
        } catch (SecurityException e12) {
            throw new a(e12, 2006);
        } catch (RuntimeException e13) {
            throw new a(e13, 2000);
        }
    }

    @Override // c7.g
    public final int read(byte[] bArr, int i10, int i11) throws a {
        if (i11 == 0) {
            return 0;
        }
        long j = this.f5494g;
        if (j == 0) {
            return -1;
        }
        try {
            RandomAccessFile randomAccessFile = this.f5492e;
            int i12 = j0.f21513a;
            int i13 = randomAccessFile.read(bArr, i10, (int) Math.min(j, i11));
            if (i13 > 0) {
                this.f5494g -= (long) i13;
                q(i13);
            }
            return i13;
        } catch (IOException e10) {
            throw new a(e10, 2000);
        }
    }
}
