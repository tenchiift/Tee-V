package cg;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class s extends r {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final byte[] f5907b;

    public s(byte[] bArr) {
        super(r.a.f5903g);
        this.f5907b = bArr;
    }

    @Override // cg.r
    public final void a(oe.a aVar) throws IOException {
        byte[] bArr = this.f5907b;
        aVar.i(bArr.length);
        aVar.a(bArr);
    }
}
