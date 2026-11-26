package re;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/* JADX INFO: loaded from: classes.dex */
public final class e extends c {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final MessageDigest f32138c;

    public e() throws NoSuchAlgorithmException {
        this.f32136a = 32;
        this.f32137b = "SHA-256";
        this.f32138c = MessageDigest.getInstance("SHA-256");
    }

    @Override // re.c
    public final byte[] a() {
        MessageDigest messageDigest = this.f32138c;
        byte[] bArrDigest = messageDigest.digest();
        messageDigest.reset();
        return bArrDigest;
    }

    @Override // re.c
    public final void c(byte[] bArr, int i10, int i11) {
        this.f32138c.update(bArr, i10, i11);
    }
}
