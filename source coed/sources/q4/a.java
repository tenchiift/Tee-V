package q4;

import java.io.IOException;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import javax.crypto.Cipher;
import javax.crypto.CipherInputStream;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: loaded from: classes.dex */
public final class a implements a5.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a5.l f31153a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final byte[] f31154b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f31155c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public CipherInputStream f31156d;

    public a(a5.l lVar, byte[] bArr, byte[] bArr2) {
        this.f31153a = lVar;
        this.f31154b = bArr;
        this.f31155c = bArr2;
    }

    @Override // a5.e
    public final long a(a5.g gVar) throws IOException {
        try {
            Cipher cipher = Cipher.getInstance("AES/CBC/PKCS7Padding");
            try {
                cipher.init(2, new SecretKeySpec(this.f31154b, "AES"), new IvParameterSpec(this.f31155c));
                this.f31156d = new CipherInputStream(new a5.f(this.f31153a, gVar), cipher);
                return -1L;
            } catch (InvalidAlgorithmParameterException e10) {
                throw new RuntimeException(e10);
            } catch (InvalidKeyException e11) {
                throw new RuntimeException(e11);
            }
        } catch (NoSuchAlgorithmException e12) {
            throw new RuntimeException(e12);
        } catch (NoSuchPaddingException e13) {
            throw new RuntimeException(e13);
        }
    }

    @Override // a5.e
    public final void close() throws IOException {
        this.f31156d = null;
        this.f31153a.close();
    }

    @Override // a5.e
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        a1.h.f(this.f31156d != null);
        int i12 = this.f31156d.read(bArr, i10, i11);
        if (i12 < 0) {
            return -1;
        }
        return i12;
    }
}
