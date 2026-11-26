package qe;

/* JADX INFO: loaded from: classes.dex */
public final class p extends k7.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final r f31703a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final byte[] f31704b;

    public p(r rVar) {
        byte[] bArr = new byte[1];
        this.f31704b = bArr;
        rVar.getClass();
        if (rVar.f31721d == 0) {
            bArr[0] = 0;
        } else {
            bArr[0] = (byte) (we.c.e(Math.max(rVar.f31718a, 4096) - 1) - 23);
        }
        this.f31703a = (r) rVar.clone();
    }
}
