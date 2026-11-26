package cg;

/* JADX INFO: loaded from: classes.dex */
public final class x {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final cc.n f5921a = new cc.n(new ah.e(5));

    public static byte[] a(byte[] bArr) {
        byte[] bArr2 = new byte[bArr.length];
        cc.n nVar = f5921a;
        byte[] bArr3 = ((byte[][]) nVar.getValue())[String.valueOf(bArr.length).hashCode() % ((byte[][]) nVar.getValue()).length];
        int length = bArr.length;
        for (int i10 = 0; i10 < length; i10++) {
            bArr2[i10] = (byte) (bArr[i10] ^ bArr3[i10 % bArr3.length]);
        }
        return bArr2;
    }
}
