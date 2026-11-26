package i6;

import d7.j0;
import java.io.IOException;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public abstract class k extends e {
    public byte[] j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public volatile boolean f24407k;

    @Override // c7.x.d
    public final void a() throws IOException {
        try {
            this.f24372i.m(this.f24365b);
            int i10 = 0;
            int i11 = 0;
            while (i10 != -1 && !this.f24407k) {
                byte[] bArr = this.j;
                if (bArr.length < i11 + 16384) {
                    this.j = Arrays.copyOf(bArr, bArr.length + 16384);
                }
                i10 = this.f24372i.read(this.j, i11, 16384);
                if (i10 != -1) {
                    i11 += i10;
                }
            }
            if (!this.f24407k) {
                ((l6.f.a) this).f27412l = Arrays.copyOf(this.j, i11);
            }
        } finally {
            j0.h(this.f24372i);
        }
    }

    @Override // c7.x.d
    public final void b() {
        this.f24407k = true;
    }
}
