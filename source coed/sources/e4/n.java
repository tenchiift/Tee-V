package e4;

import java.io.IOException;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public abstract class n extends c {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public byte[] f22099g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f22100h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public volatile boolean f22101i;

    public n(a5.l lVar, a5.g gVar, int i10, byte[] bArr) {
        super(lVar, gVar, i10, 0, null, -1);
        this.f22099g = bArr;
    }

    @Override // a5.p.c
    public final void a() throws InterruptedException, IOException {
        try {
            this.f22036f.a(this.f22034d);
            int i10 = 0;
            this.f22100h = 0;
            while (i10 != -1 && !this.f22101i) {
                byte[] bArr = this.f22099g;
                if (bArr == null) {
                    this.f22099g = new byte[16384];
                } else if (bArr.length < this.f22100h + 16384) {
                    this.f22099g = Arrays.copyOf(bArr, bArr.length + 16384);
                }
                i10 = this.f22036f.read(this.f22099g, this.f22100h, 16384);
                if (i10 != -1) {
                    this.f22100h += i10;
                }
            }
            if (!this.f22101i) {
                k(this.f22100h, this.f22099g);
            }
        } finally {
            b5.r.d(this.f22036f);
        }
    }

    @Override // a5.p.c
    public final void b() {
        this.f22101i = true;
    }

    @Override // a5.p.c
    public final boolean c() {
        return this.f22101i;
    }

    @Override // e4.c
    public final long e() {
        return this.f22100h;
    }

    public abstract void k(int i10, byte[] bArr) throws IOException;
}
