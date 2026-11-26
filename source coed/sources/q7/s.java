package q7;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class s extends r {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final byte[] f31452b;

    public s(byte[] bArr) {
        super(Arrays.copyOfRange(bArr, 0, 25));
        this.f31452b = bArr;
    }

    @Override // q7.r
    public final byte[] t1() {
        return this.f31452b;
    }
}
