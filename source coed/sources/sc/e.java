package sc;

import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public final class e extends d implements Serializable {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f32659c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f32660d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f32661e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f32662f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f32663g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f32664h;

    public e(int i10, int i11) {
        int i12 = ~i10;
        this.f32659c = i10;
        this.f32660d = i11;
        this.f32661e = 0;
        this.f32662f = 0;
        this.f32663g = i12;
        this.f32664h = (i10 << 10) ^ (i11 >>> 4);
        if ((i10 | i11 | i12) == 0) {
            throw new IllegalArgumentException("Initial state must have at least one non-zero element.");
        }
        for (int i13 = 0; i13 < 64; i13++) {
            r();
        }
    }

    @Override // sc.d
    public final int a(int i10) {
        return ((-i10) >> 31) & (r() >>> (32 - i10));
    }

    @Override // sc.d
    public final int r() {
        int i10 = this.f32659c;
        int i11 = i10 ^ (i10 >>> 2);
        this.f32659c = this.f32660d;
        this.f32660d = this.f32661e;
        this.f32661e = this.f32662f;
        int i12 = this.f32663g;
        this.f32662f = i12;
        int i13 = ((i11 ^ (i11 << 1)) ^ i12) ^ (i12 << 4);
        this.f32663g = i13;
        int i14 = this.f32664h + 362437;
        this.f32664h = i14;
        return i13 + i14;
    }
}
