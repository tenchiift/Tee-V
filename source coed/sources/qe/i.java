package qe;

import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class i implements l, k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f31697a;

    public i(byte[] bArr) throws y {
        if (bArr.length != 1) {
            throw new y("Unsupported Delta filter properties");
        }
        this.f31697a = (bArr[0] & 255) + 1;
    }

    @Override // qe.l
    public final int b() {
        return 1;
    }

    @Override // qe.k
    public final boolean c() {
        return true;
    }

    @Override // qe.l
    public final InputStream d(InputStream inputStream, a aVar) {
        return new j(inputStream, this.f31697a);
    }

    @Override // qe.k
    public final boolean e() {
        return false;
    }

    @Override // qe.k
    public final boolean f() {
        return false;
    }
}
