package le;

/* JADX INFO: loaded from: classes.dex */
public final class a extends j {
    public final String toString() {
        byte[] bArr = this.f27809c;
        String string = Integer.toString(bArr[0] & 255);
        String string2 = Integer.toString(bArr[1] & 255);
        String string3 = Integer.toString(bArr[2] & 255);
        String string4 = Integer.toString(bArr[3] & 255);
        StringBuilder sb2 = new StringBuilder();
        sb2.append(string);
        sb2.append(".");
        sb2.append(string2);
        sb2.append(".");
        sb2.append(string3);
        return a0.a.c(sb2, ".", string4);
    }
}
