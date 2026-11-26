package ge;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.math.BigInteger;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.spec.ECFieldFp;
import java.security.spec.ECParameterSpec;
import java.security.spec.ECPoint;
import java.security.spec.ECPublicKeySpec;
import java.security.spec.EllipticCurve;
import java.security.spec.InvalidKeySpecException;
import le.s;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends f {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ECParameterSpec f23521c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f23522d;

    public static class a extends c {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final BigInteger[] f23523e = {new BigInteger("FFFFFFFF00000001000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFF", 16), new BigInteger("FFFFFFFF00000001000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFC", 16), new BigInteger("5AC635D8AA3A93E7B3EBBD55769886BC651D06B0CC53B0F63BCE3C3E27D2604B", 16), new BigInteger("6B17D1F2E12C4247F8BCE6E563A440F277037D812DEB33A0F4A13945D898C296", 16), new BigInteger("4FE342E2FE1A7F9B8EE7EB4A7C0F9E162BCE33576B315ECECBB6406837BF51F5", 16), new BigInteger("FFFFFFFF00000000FFFFFFFFFFFFFFFFBCE6FAADA7179E84F3B9CAC2FC632551", 16)};
    }

    public static class b extends c {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final BigInteger[] f23524e = {new BigInteger("FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFF0000000000000000FFFFFFFF", 16), new BigInteger("FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFF0000000000000000FFFFFFFC", 16), new BigInteger("B3312FA7E23EE7E4988E056BE3F82D19181D9C6EFE8141120314088F5013875AC656398D8A2ED19D2A85C8EDD3EC2AEF", 16), new BigInteger("AA87CA22BE8B05378EB1C71EF320AD746E1D3B628BA79B9859F741E082542A385502F25DBF55296C3A545E3872760AB7", 16), new BigInteger("3617DE4A96262C6F5D9E98BF9292DC29F8F41DBD289A147CE9DA3113B5F0B8C00A60B1CE1D7E819D7A431D7C90EA0E5F", 16), new BigInteger("FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC7634D81F4372DDF581A0DB248B0A77AECEC196ACCC52973", 16)};
    }

    public c(BigInteger[] bigIntegerArr, int i10, String str) throws NoSuchAlgorithmException {
        ECParameterSpec eCParameterSpec = new ECParameterSpec(new EllipticCurve(new ECFieldFp(bigIntegerArr[0]), bigIntegerArr[1], bigIntegerArr[2]), new ECPoint(bigIntegerArr[3], bigIntegerArr[4]), bigIntegerArr[5], 1);
        super("EC", str);
        this.f23522d = i10;
        this.f23521c = eCParameterSpec;
    }

    @Override // ge.f
    public final PublicKey b(le.f fVar) throws fe.e.d, fe.e.b, CloneNotSupportedException {
        int i10 = this.f23522d;
        DataInputStream dataInputStreamC = fVar.c();
        try {
            byte[] bArr = new byte[i10];
            dataInputStreamC.readFully(bArr);
            BigInteger bigInteger = new BigInteger(1, bArr);
            byte[] bArr2 = new byte[i10];
            dataInputStreamC.readFully(bArr2);
            try {
                return this.f23527a.generatePublic(new ECPublicKeySpec(new ECPoint(bigInteger, new BigInteger(1, bArr2)), this.f23521c));
            } catch (InvalidKeySpecException e10) {
                throw new fe.e.d(e10);
            }
        } catch (IOException e11) {
            fVar.f27794g.clone();
            throw new fe.e.b(e11);
        }
    }

    @Override // ge.f
    public final byte[] c(s sVar) throws fe.e.b, CloneNotSupportedException {
        int i10 = this.f23522d;
        sVar.getClass();
        byte[] bArr = sVar.f27843l;
        DataInputStream dataInputStream = new DataInputStream(new ByteArrayInputStream(bArr));
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        DataOutputStream dataOutputStream = new DataOutputStream(byteArrayOutputStream);
        try {
            byte[] bArr2 = new byte[i10];
            dataInputStream.readFully(bArr2);
            int i11 = bArr2[0] < 0 ? i10 + 1 : i10;
            byte[] bArr3 = new byte[i10];
            dataInputStream.readFully(bArr3);
            int i12 = bArr3[0] < 0 ? i10 + 1 : i10;
            dataOutputStream.writeByte(48);
            dataOutputStream.writeByte(i11 + i12 + 4);
            dataOutputStream.writeByte(2);
            dataOutputStream.writeByte(i11);
            if (i11 > i10) {
                dataOutputStream.writeByte(0);
            }
            dataOutputStream.write(bArr2);
            dataOutputStream.writeByte(2);
            dataOutputStream.writeByte(i12);
            if (i12 > i10) {
                dataOutputStream.writeByte(0);
            }
            dataOutputStream.write(bArr3);
            return byteArrayOutputStream.toByteArray();
        } catch (IOException e10) {
            bArr.clone();
            throw new fe.e.b(e10);
        }
    }
}
