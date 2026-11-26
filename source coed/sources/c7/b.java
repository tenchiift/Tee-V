package c7;

import android.content.Context;
import android.content.res.AssetManager;
import android.net.Uri;
import d7.j0;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class b extends e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AssetManager f5369e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Uri f5370f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public InputStream f5371g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f5372h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f5373i;

    public static final class a extends j {
    }

    public b(Context context) {
        super(false);
        this.f5369e = context.getAssets();
    }

    @Override // c7.i
    public final void close() throws a {
        this.f5370f = null;
        try {
            try {
                InputStream inputStream = this.f5371g;
                if (inputStream != null) {
                    inputStream.close();
                }
                this.f5371g = null;
                if (this.f5373i) {
                    this.f5373i = false;
                    r();
                }
            } catch (IOException e10) {
                throw new a(e10, 2000);
            }
        } catch (Throwable th2) {
            this.f5371g = null;
            if (this.f5373i) {
                this.f5373i = false;
                r();
            }
            throw th2;
        }
    }

    @Override // c7.i
    public final Uri getUri() {
        return this.f5370f;
    }

    @Override // c7.i
    public final long m(l lVar) throws a {
        try {
            Uri uri = lVar.f5414a;
            long j = lVar.f5418e;
            this.f5370f = uri;
            String path = uri.getPath();
            path.getClass();
            if (path.startsWith("/android_asset/")) {
                path = path.substring(15);
            } else if (path.startsWith("/")) {
                path = path.substring(1);
            }
            s(lVar);
            InputStream inputStreamOpen = this.f5369e.open(path, 1);
            this.f5371g = inputStreamOpen;
            if (inputStreamOpen.skip(j) < j) {
                throw new a(null, 2008);
            }
            long j10 = lVar.f5419f;
            if (j10 != -1) {
                this.f5372h = j10;
            } else {
                long jAvailable = this.f5371g.available();
                this.f5372h = jAvailable;
                if (jAvailable == 2147483647L) {
                    this.f5372h = -1L;
                }
            }
            this.f5373i = true;
            t(lVar);
            return this.f5372h;
        } catch (a e10) {
            throw e10;
        } catch (IOException e11) {
            throw new a(e11, e11 instanceof FileNotFoundException ? 2005 : 2000);
        }
    }

    @Override // c7.g
    public final int read(byte[] bArr, int i10, int i11) throws a {
        if (i11 == 0) {
            return 0;
        }
        long j = this.f5372h;
        if (j != 0) {
            if (j != -1) {
                try {
                    i11 = (int) Math.min(j, i11);
                } catch (IOException e10) {
                    throw new a(e10, 2000);
                }
            }
            InputStream inputStream = this.f5371g;
            int i12 = j0.f21513a;
            int i13 = inputStream.read(bArr, i10, i11);
            if (i13 != -1) {
                long j10 = this.f5372h;
                if (j10 != -1) {
                    this.f5372h = j10 - ((long) i13);
                }
                q(i13);
                return i13;
            }
        }
        return -1;
    }
}
