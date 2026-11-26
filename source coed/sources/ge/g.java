package ge;

import java.io.DataInputStream;
import java.io.IOException;
import java.math.BigInteger;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.spec.InvalidKeySpecException;
import java.security.spec.RSAPublicKeySpec;
import le.s;

/* JADX INFO: loaded from: classes.dex */
public final class g extends f {
    public g(String str) throws NoSuchAlgorithmException {
        super("RSA", str);
    }

    @Override // ge.f
    public final PublicKey b(le.f fVar) throws fe.e.d, fe.e.b, CloneNotSupportedException {
        int i10;
        byte[] bArr = fVar.f27794g;
        DataInputStream dataInputStreamC = fVar.c();
        try {
            int unsignedByte = dataInputStreamC.readUnsignedByte();
            if (unsignedByte == 0) {
                unsignedByte = dataInputStreamC.readUnsignedShort();
                i10 = 3;
            } else {
                i10 = 1;
            }
            byte[] bArr2 = new byte[unsignedByte];
            dataInputStreamC.readFully(bArr2);
            int i11 = i10 + unsignedByte;
            BigInteger bigInteger = new BigInteger(1, bArr2);
            byte[] bArr3 = new byte[bArr.length - i11];
            dataInputStreamC.readFully(bArr3);
            try {
                return this.f23527a.generatePublic(new RSAPublicKeySpec(new BigInteger(1, bArr3), bigInteger));
            } catch (InvalidKeySpecException e10) {
                throw new fe.e.d(e10);
            }
        } catch (IOException e11) {
            bArr.clone();
            throw new fe.e.b(e11);
        }
    }

    @Override // ge.f
    public final byte[] c(s sVar) {
        return (byte[]) sVar.f27843l.clone();
    }
}
