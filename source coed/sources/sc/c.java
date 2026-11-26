package sc;

import java.util.Random;

/* JADX INFO: loaded from: classes3.dex */
public final class c extends Random {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d f32655a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f32656b;

    public c(d dVar) {
        this.f32655a = dVar;
    }

    @Override // java.util.Random
    public final int next(int i10) {
        return this.f32655a.a(i10);
    }

    @Override // java.util.Random
    public final boolean nextBoolean() {
        return this.f32655a.k();
    }

    @Override // java.util.Random
    public final void nextBytes(byte[] bArr) {
        this.f32655a.l(bArr);
    }

    @Override // java.util.Random
    public final double nextDouble() {
        return this.f32655a.p();
    }

    @Override // java.util.Random
    public final float nextFloat() {
        return this.f32655a.q();
    }

    @Override // java.util.Random
    public final int nextInt() {
        return this.f32655a.r();
    }

    @Override // java.util.Random
    public final int nextInt(int i10) {
        return this.f32655a.s(i10);
    }

    @Override // java.util.Random
    public final long nextLong() {
        return this.f32655a.u();
    }

    @Override // java.util.Random
    public final void setSeed(long j) {
        if (this.f32656b) {
            throw new UnsupportedOperationException("Setting seed is not supported.");
        }
        this.f32656b = true;
    }
}
