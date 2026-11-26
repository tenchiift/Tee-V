package le;

import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class z extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f27899c;

    public z(DataInputStream dataInputStream, int i10) throws IOException {
        byte[] bArr = new byte[i10];
        this.f27899c = bArr;
        dataInputStream.readFully(bArr);
    }

    @Override // le.h
    public final void a(DataOutputStream dataOutputStream) throws IOException {
        dataOutputStream.write(this.f27899c);
    }
}
