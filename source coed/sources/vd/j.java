package vd;

import java.io.Closeable;
import java.io.IOException;
import java.util.concurrent.locks.ReentrantLock;

/* JADX INFO: loaded from: classes3.dex */
public abstract class j implements Closeable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f35422a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f35423b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ReentrantLock f35424c = new ReentrantLock();

    public static final class a implements i0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final j f35425a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long f35426b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f35427c;

        public a(j jVar, long j) {
            this.f35425a = jVar;
            this.f35426b = j;
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public final void close() throws IOException {
            if (this.f35427c) {
                return;
            }
            this.f35427c = true;
            j jVar = this.f35425a;
            ReentrantLock reentrantLock = jVar.f35424c;
            reentrantLock.lock();
            try {
                int i10 = jVar.f35423b - 1;
                jVar.f35423b = i10;
                if (i10 == 0 && jVar.f35422a) {
                    cc.r rVar = cc.r.f5602a;
                    reentrantLock.unlock();
                    jVar.a();
                    return;
                }
                reentrantLock.unlock();
            } catch (Throwable th2) {
                reentrantLock.unlock();
                throw th2;
            }
        }

        @Override // vd.i0
        public final long read(e eVar, long j) throws IOException {
            long j10;
            long j11;
            if (this.f35427c) {
                throw new IllegalStateException("closed");
            }
            long j12 = this.f35426b;
            if (j < 0) {
                throw new IllegalArgumentException(androidx.appcompat.view.menu.r.g(j, "byteCount < 0: ").toString());
            }
            long j13 = j + j12;
            long j14 = j12;
            while (true) {
                if (j14 < j13) {
                    d0 d0VarP = eVar.p(1);
                    byte[] bArr = d0VarP.f35392a;
                    int i10 = d0VarP.f35394c;
                    j10 = -1;
                    long j15 = j13;
                    int iB = this.f35425a.b(j14, bArr, i10, (int) Math.min(j13 - j14, 8192 - i10));
                    if (iB == -1) {
                        if (d0VarP.f35393b == d0VarP.f35394c) {
                            eVar.f35399a = d0VarP.a();
                            e0.a(d0VarP);
                        }
                        if (j12 == j14) {
                            j11 = -1;
                            break;
                        }
                    } else {
                        d0VarP.f35394c += iB;
                        long j16 = iB;
                        j14 += j16;
                        eVar.f35400b += j16;
                        j13 = j15;
                    }
                } else {
                    j10 = -1;
                }
                j11 = j14 - j12;
                break;
            }
            if (j11 != j10) {
                this.f35426b += j11;
            }
            return j11;
        }

        @Override // vd.i0
        public final j0 timeout() {
            return j0.NONE;
        }
    }

    public abstract void a() throws IOException;

    public abstract int b(long j, byte[] bArr, int i10, int i11) throws IOException;

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        ReentrantLock reentrantLock = this.f35424c;
        reentrantLock.lock();
        try {
            if (this.f35422a) {
                reentrantLock.unlock();
                return;
            }
            this.f35422a = true;
            if (this.f35423b != 0) {
                reentrantLock.unlock();
                return;
            }
            cc.r rVar = cc.r.f5602a;
            reentrantLock.unlock();
            a();
        } catch (Throwable th2) {
            reentrantLock.unlock();
            throw th2;
        }
    }

    public abstract long d() throws IOException;

    public final a h(long j) throws IOException {
        ReentrantLock reentrantLock = this.f35424c;
        reentrantLock.lock();
        try {
            if (this.f35422a) {
                throw new IllegalStateException("closed");
            }
            this.f35423b++;
            reentrantLock.unlock();
            return new a(this, j);
        } catch (Throwable th2) {
            reentrantLock.unlock();
            throw th2;
        }
    }

    public final long size() throws IOException {
        ReentrantLock reentrantLock = this.f35424c;
        reentrantLock.lock();
        try {
            if (this.f35422a) {
                throw new IllegalStateException("closed");
            }
            cc.r rVar = cc.r.f5602a;
            reentrantLock.unlock();
            return d();
        } catch (Throwable th2) {
            reentrantLock.unlock();
            throw th2;
        }
    }
}
