package i4;

import c4.c0;
import java.util.concurrent.LinkedBlockingDeque;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a5.h f24266a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24267b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a f24268c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final LinkedBlockingDeque<a5.a> f24269d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final b f24270e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final b5.m f24271f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f24272g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f24273h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public a5.a f24274i;
    public int j;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f24275a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long[] f24276b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int[] f24277c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int[] f24278d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long[] f24279e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public byte[][] f24280f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f24281g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f24282h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f24283i;
        public int j;

        public final synchronized long a() {
            int i10;
            int i11;
            try {
                i10 = this.f24281g - 1;
                this.f24281g = i10;
                i11 = this.f24283i;
                int i12 = i11 + 1;
                this.f24283i = i12;
                this.f24282h++;
                if (i12 == this.f24275a) {
                    this.f24283i = 0;
                }
            } catch (Throwable th2) {
                throw th2;
            }
            return i10 > 0 ? this.f24276b[this.f24283i] : ((long) this.f24277c[i11]) + this.f24276b[i11];
        }

        public final synchronized boolean b(c0 c0Var, b bVar) {
            if (this.f24281g == 0) {
                return false;
            }
            long[] jArr = this.f24279e;
            int i10 = this.f24283i;
            c0Var.f4753e = jArr[i10];
            c0Var.f4751c = this.f24277c[i10];
            c0Var.f4752d = this.f24278d[i10];
            bVar.f24284a = this.f24276b[i10];
            bVar.f24285b = this.f24280f[i10];
            return true;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public long f24284a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public byte[] f24285b;
    }

    public k(a5.h hVar) {
        this.f24266a = hVar;
        int i10 = hVar.f353a;
        this.f24267b = i10;
        a aVar = new a();
        aVar.f24275a = 1000;
        aVar.f24276b = new long[1000];
        aVar.f24279e = new long[1000];
        aVar.f24278d = new int[1000];
        aVar.f24277c = new int[1000];
        aVar.f24280f = new byte[1000][];
        this.f24268c = aVar;
        this.f24269d = new LinkedBlockingDeque<>();
        this.f24270e = new b();
        this.f24271f = new b5.m(32);
        this.j = i10;
    }

    public final void a(long j) {
        int i10 = (int) (j - this.f24272g);
        int i11 = this.f24267b;
        int i12 = i10 / i11;
        for (int i13 = 0; i13 < i12; i13++) {
            this.f24266a.d(this.f24269d.remove());
            this.f24272g += (long) i11;
        }
    }

    public final boolean b(c0 c0Var) {
        return this.f24268c.b(c0Var, this.f24270e);
    }

    public final int c(int i10) {
        a5.a aVar;
        int i11 = this.j;
        int i12 = this.f24267b;
        if (i11 == i12) {
            this.j = 0;
            a5.h hVar = this.f24266a;
            synchronized (hVar) {
                try {
                    hVar.f354b++;
                    int i13 = hVar.f355c;
                    if (i13 > 0) {
                        a5.a[] aVarArr = (a5.a[]) hVar.f356d;
                        int i14 = i13 - 1;
                        hVar.f355c = i14;
                        aVar = aVarArr[i14];
                        aVarArr[i14] = null;
                    } else {
                        aVar = new a5.a(new byte[hVar.f353a], 0);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            this.f24274i = aVar;
            this.f24269d.add(aVar);
        }
        return Math.min(i10, i12 - this.j);
    }

    public final void d(long j, byte[] bArr, int i10) {
        int i11 = 0;
        while (i11 < i10) {
            a(j);
            int i12 = (int) (j - this.f24272g);
            int iMin = Math.min(i10 - i11, this.f24267b - i12);
            a5.a aVarPeek = this.f24269d.peek();
            System.arraycopy(aVarPeek.f327a, aVarPeek.f328b + i12, bArr, i11, iMin);
            j += (long) iMin;
            i11 += iMin;
        }
    }
}
