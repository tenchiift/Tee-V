package p5;

import java.io.IOException;
import l5.i;

/* JADX INFO: loaded from: classes.dex */
public final class c implements i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final i f30864a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f30865b;

    public c(i iVar, long j) {
        this.f30864a = iVar;
        d7.a.b(iVar.getPosition() >= j);
        this.f30865b = j;
    }

    @Override // l5.i
    public final boolean b(byte[] bArr, int i10, int i11, boolean z10) throws IOException {
        return this.f30864a.b(bArr, i10, i11, z10);
    }

    @Override // l5.i
    public final void d() {
        this.f30864a.d();
    }

    @Override // l5.i
    public final boolean e(byte[] bArr, int i10, int i11, boolean z10) throws IOException {
        return this.f30864a.e(bArr, 0, i11, z10);
    }

    @Override // l5.i
    public final void f(int i10, byte[] bArr, int i11) throws IOException {
        this.f30864a.f(i10, bArr, i11);
    }

    @Override // l5.i
    public final long getLength() {
        return this.f30864a.getLength() - this.f30865b;
    }

    @Override // l5.i
    public final long getPosition() {
        return this.f30864a.getPosition() - this.f30865b;
    }

    @Override // l5.i
    public final long i() {
        return this.f30864a.i() - this.f30865b;
    }

    @Override // l5.i
    public final void k(int i10) throws IOException {
        this.f30864a.k(i10);
    }

    @Override // l5.i
    public final int l(int i10, byte[] bArr, int i11) throws IOException {
        return this.f30864a.l(i10, bArr, i11);
    }

    @Override // l5.i
    public final void n(int i10) throws IOException {
        this.f30864a.n(i10);
    }

    @Override // l5.i
    public final boolean o(int i10, boolean z10) throws IOException {
        return this.f30864a.o(i10, true);
    }

    @Override // l5.i
    public final int p() throws IOException {
        return this.f30864a.p();
    }

    @Override // c7.g
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        return this.f30864a.read(bArr, i10, i11);
    }

    @Override // l5.i
    public final void readFully(byte[] bArr, int i10, int i11) throws IOException {
        this.f30864a.readFully(bArr, i10, i11);
    }
}
