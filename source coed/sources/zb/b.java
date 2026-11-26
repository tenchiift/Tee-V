package zb;

/* JADX INFO: loaded from: classes3.dex */
public final class b extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f37431c;

    public b(String str) {
        super(3, str);
        this.f37431c = str.getBytes(xc.a.f36811b);
    }

    @Override // zb.h
    public final int a() {
        return this.f37431c.length;
    }

    @Override // zb.h
    public final void b(a aVar) {
        for (byte b10 : this.f37431c) {
            aVar.a(b10, 8);
        }
    }
}
