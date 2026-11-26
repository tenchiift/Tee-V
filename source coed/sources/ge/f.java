package ge;

import java.security.InvalidKeyException;
import java.security.KeyFactory;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.Signature;
import java.security.SignatureException;
import le.s;

/* JADX INFO: loaded from: classes.dex */
public abstract class f implements fe.g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final KeyFactory f23527a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f23528b;

    public f(String str, String str2) throws NoSuchAlgorithmException {
        this.f23527a = KeyFactory.getInstance(str);
        this.f23528b = str2;
        Signature.getInstance(str2);
    }

    @Override // fe.g
    public final boolean a(byte[] bArr, s sVar, le.f fVar) throws fe.e {
        try {
            PublicKey publicKeyB = b(fVar);
            Signature signature = Signature.getInstance(this.f23528b);
            signature.initVerify(publicKeyB);
            signature.update(bArr);
            return signature.verify(c(sVar));
        } catch (ArithmeticException e10) {
            e = e10;
            throw new fe.e("Validating signature failed", e);
        } catch (InvalidKeyException e11) {
            e = e11;
            throw new fe.e("Validating signature failed", e);
        } catch (NoSuchAlgorithmException e12) {
            throw new AssertionError(e12);
        } catch (SignatureException e13) {
            e = e13;
            throw new fe.e("Validating signature failed", e);
        }
    }

    public abstract PublicKey b(le.f fVar) throws fe.e.d, fe.e.b;

    public abstract byte[] c(s sVar) throws fe.e.b;
}
