package a3;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import vd.l;
import vd.z;
import zc.y;

/* JADX INFO: loaded from: classes.dex */
public final class g implements a3.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final l f323a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d f324b;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final d.a f325a;

        public a(d.a aVar) {
            this.f325a = aVar;
        }

        public final b a() {
            d.c cVarD;
            d.a aVar = this.f325a;
            d dVar = d.this;
            synchronized (dVar) {
                aVar.a(true);
                cVarD = dVar.d(aVar.f303a.f307a);
            }
            if (cVarD != null) {
                return new b(cVarD);
            }
            return null;
        }

        public final z b() {
            return this.f325a.b(0);
        }
    }

    public static final class b implements a3.a.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final d.c f326a;

        public b(d.c cVar) {
            this.f326a = cVar;
        }

        @Override // a3.a.b
        public final a H() {
            d.a aVarB;
            d.c cVar = this.f326a;
            d dVar = d.this;
            synchronized (dVar) {
                cVar.close();
                aVarB = dVar.b(cVar.f316a.f307a);
            }
            if (aVarB != null) {
                return new a(aVarB);
            }
            return null;
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public final void close() {
            this.f326a.close();
        }

        @Override // a3.a.b
        public final z getData() {
            d.c cVar = this.f326a;
            if (cVar.f317b) {
                throw new IllegalStateException("snapshot is closed");
            }
            return cVar.f316a.f309c.get(1);
        }

        @Override // a3.a.b
        public final z n() {
            d.c cVar = this.f326a;
            if (cVar.f317b) {
                throw new IllegalStateException("snapshot is closed");
            }
            return cVar.f316a.f309c.get(0);
        }
    }

    public g(long j, l lVar, z zVar, y yVar) {
        this.f323a = lVar;
        this.f324b = new d(j, lVar, zVar, yVar);
    }

    @Override // a3.a
    public final a a(String str) throws NoSuchAlgorithmException {
        byte[] bytes = str.getBytes(xc.a.f36811b);
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        messageDigest.update(bytes, 0, bytes.length);
        byte[] bArrDigest = messageDigest.digest();
        char[] cArr = new char[bArrDigest.length * 2];
        int i10 = 0;
        for (byte b10 : bArrDigest) {
            int i11 = i10 + 1;
            char[] cArr2 = wd.b.f36282a;
            cArr[i10] = cArr2[(b10 >> 4) & 15];
            i10 += 2;
            cArr[i11] = cArr2[b10 & 15];
        }
        d.a aVarB = this.f324b.b(new String(cArr));
        if (aVarB != null) {
            return new a(aVarB);
        }
        return null;
    }

    @Override // a3.a
    public final b b(String str) throws NoSuchAlgorithmException {
        byte[] bytes = str.getBytes(xc.a.f36811b);
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        messageDigest.update(bytes, 0, bytes.length);
        byte[] bArrDigest = messageDigest.digest();
        char[] cArr = new char[bArrDigest.length * 2];
        int i10 = 0;
        for (byte b10 : bArrDigest) {
            int i11 = i10 + 1;
            char[] cArr2 = wd.b.f36282a;
            cArr[i10] = cArr2[(b10 >> 4) & 15];
            i10 += 2;
            cArr[i11] = cArr2[b10 & 15];
        }
        d.c cVarD = this.f324b.d(new String(cArr));
        if (cVarD != null) {
            return new b(cVarD);
        }
        return null;
    }

    @Override // a3.a
    public final void clear() {
        d dVar = this.f324b;
        synchronized (dVar) {
            try {
                dVar.h();
                for (d.b bVar : (d.b[]) dVar.f293f.values().toArray(new d.b[0])) {
                    dVar.p(bVar);
                }
                dVar.f300n = false;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // a3.a
    public final l getFileSystem() {
        return this.f323a;
    }
}
