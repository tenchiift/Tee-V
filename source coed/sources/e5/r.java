package e5;

import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public final class r extends q {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int[] f22263i;
    public int[] j;

    @Override // e5.g
    public final void b(ByteBuffer byteBuffer) {
        int[] iArr = this.j;
        iArr.getClass();
        int iPosition = byteBuffer.position();
        int iLimit = byteBuffer.limit();
        ByteBuffer byteBufferI = i(((iLimit - iPosition) / this.f22256b.f22201d) * this.f22257c.f22201d);
        while (iPosition < iLimit) {
            for (int i10 : iArr) {
                byteBufferI.putShort(byteBuffer.getShort((i10 * 2) + iPosition));
            }
            iPosition += this.f22256b.f22201d;
        }
        byteBuffer.position(iLimit);
        byteBufferI.flip();
    }

    @Override // e5.q
    public final g.a e(g.a aVar) throws g.b {
        int[] iArr = this.f22263i;
        if (iArr == null) {
            return g.a.f22197e;
        }
        int i10 = aVar.f22200c;
        int i11 = aVar.f22199b;
        if (i10 != 2) {
            throw new g.b(aVar);
        }
        boolean z10 = i11 != iArr.length;
        int i12 = 0;
        while (i12 < iArr.length) {
            int i13 = iArr[i12];
            if (i13 >= i11) {
                throw new g.b(aVar);
            }
            z10 |= i13 != i12;
            i12++;
        }
        return z10 ? new g.a(aVar.f22198a, iArr.length, 2) : g.a.f22197e;
    }

    @Override // e5.q
    public final void f() {
        this.j = this.f22263i;
    }

    @Override // e5.q
    public final void h() {
        this.j = null;
        this.f22263i = null;
    }
}
