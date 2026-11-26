package l6;

import android.net.Uri;
import c7.c0;
import java.io.IOException;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.util.List;
import java.util.Map;
import javax.crypto.Cipher;
import javax.crypto.CipherInputStream;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: loaded from: classes.dex */
public final class a implements c7.i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c7.i f27384a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final byte[] f27385b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f27386c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public CipherInputStream f27387d;

    public a(c7.i iVar, byte[] bArr, byte[] bArr2) {
        this.f27384a = iVar;
        this.f27385b = bArr;
        this.f27386c = bArr2;
    }

    @Override // c7.i
    public final Map<String, List<String>> c() {
        return this.f27384a.c();
    }

    @Override // c7.i
    public final void close() throws IOException {
        if (this.f27387d != null) {
            this.f27387d = null;
            this.f27384a.close();
        }
    }

    @Override // c7.i
    public final Uri getUri() {
        return this.f27384a.getUri();
    }

    @Override // c7.i
    public final void h(c0 c0Var) {
        c0Var.getClass();
        this.f27384a.h(c0Var);
    }

    @Override // c7.i
    public final long m(c7.l lVar) throws IOException {
        try {
            Cipher cipher = Cipher.getInstance("AES/CBC/PKCS7Padding");
            try {
                cipher.init(2, new SecretKeySpec(this.f27385b, "AES"), new IvParameterSpec(this.f27386c));
                c7.k kVar = new c7.k(this.f27384a, lVar);
                this.f27387d = new CipherInputStream(kVar, cipher);
                kVar.a();
                return -1L;
            } catch (InvalidAlgorithmParameterException | InvalidKeyException e10) {
                throw new RuntimeException(e10);
            }
        } catch (NoSuchAlgorithmException | NoSuchPaddingException e11) {
            throw new RuntimeException(e11);
        }
    }

    @Override // c7.g
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        this.f27387d.getClass();
        int i12 = this.f27387d.read(bArr, i10, i11);
        if (i12 < 0) {
            return -1;
        }
        return i12;
    }
}
