package ge;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/* JADX INFO: loaded from: classes.dex */
public final class e implements fe.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final MessageDigest f23526a;

    public e(String str) throws NoSuchAlgorithmException {
        this.f23526a = MessageDigest.getInstance(str);
    }

    @Override // fe.a
    public final byte[] a(byte[] bArr) {
        return this.f23526a.digest(bArr);
    }
}
