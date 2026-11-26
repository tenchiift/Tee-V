package le;

import java.io.DataOutputStream;
import java.io.IOException;
import java.net.InetAddress;
import java.net.UnknownHostException;

/* JADX INFO: loaded from: classes.dex */
public abstract class j extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f27809c;

    /* JADX INFO: Incorrect field signature: TIA; */
    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public transient InetAddress f27810d;

    public j(byte[] bArr) {
        this.f27809c = bArr;
    }

    @Override // le.h
    public final void a(DataOutputStream dataOutputStream) throws IOException {
        dataOutputStream.write(this.f27809c);
    }

    /* JADX WARN: Incorrect return type in method signature: ()TIA; */
    public final InetAddress c() {
        if (this.f27810d == null) {
            try {
                this.f27810d = InetAddress.getByAddress(this.f27809c);
            } catch (UnknownHostException e10) {
                throw new IllegalStateException(e10);
            }
        }
        return this.f27810d;
    }
}
