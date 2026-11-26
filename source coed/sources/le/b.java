package le;

/* JADX INFO: loaded from: classes.dex */
public final class b extends j {
    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        int i10 = 0;
        while (true) {
            byte[] bArr = this.f27809c;
            if (i10 >= bArr.length) {
                return sb2.toString();
            }
            if (i10 != 0) {
                sb2.append(':');
            }
            sb2.append(Integer.toHexString(((bArr[i10] & 255) << 8) + (bArr[i10 + 1] & 255)));
            i10 += 2;
        }
    }
}
