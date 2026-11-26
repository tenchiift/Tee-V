package sc;

import java.util.Random;

/* JADX INFO: loaded from: classes3.dex */
public abstract class a extends d {
    @Override // sc.d
    public final int a(int i10) {
        return ((-i10) >> 31) & (x().nextInt() >>> (32 - i10));
    }

    @Override // sc.d
    public final boolean k() {
        return x().nextBoolean();
    }

    @Override // sc.d
    public final void l(byte[] bArr) {
        x().nextBytes(bArr);
    }

    @Override // sc.d
    public final double p() {
        return x().nextDouble();
    }

    @Override // sc.d
    public final float q() {
        return x().nextFloat();
    }

    @Override // sc.d
    public final int r() {
        return x().nextInt();
    }

    @Override // sc.d
    public final int s(int i10) {
        return x().nextInt(i10);
    }

    @Override // sc.d
    public final long u() {
        return x().nextLong();
    }

    public abstract Random x();
}
