package e5;

import d7.j0;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public final class c0 extends q {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f22183i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f22184k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f22185l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public byte[] f22186m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f22187n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f22188o;

    @Override // e5.q, e5.g
    public final ByteBuffer a() {
        int i10;
        if (super.isEnded() && (i10 = this.f22187n) > 0) {
            i(i10).put(this.f22186m, 0, this.f22187n).flip();
            this.f22187n = 0;
        }
        return super.a();
    }

    @Override // e5.g
    public final void b(ByteBuffer byteBuffer) {
        int iPosition = byteBuffer.position();
        int iLimit = byteBuffer.limit();
        int i10 = iLimit - iPosition;
        if (i10 == 0) {
            return;
        }
        int iMin = Math.min(i10, this.f22185l);
        this.f22188o += (long) (iMin / this.f22256b.f22201d);
        this.f22185l -= iMin;
        byteBuffer.position(iPosition + iMin);
        if (this.f22185l > 0) {
            return;
        }
        int i11 = i10 - iMin;
        int length = (this.f22187n + i11) - this.f22186m.length;
        ByteBuffer byteBufferI = i(length);
        int iK = j0.k(length, 0, this.f22187n);
        byteBufferI.put(this.f22186m, 0, iK);
        int iK2 = j0.k(length - iK, 0, i11);
        byteBuffer.limit(byteBuffer.position() + iK2);
        byteBufferI.put(byteBuffer);
        byteBuffer.limit(iLimit);
        int i12 = i11 - iK2;
        int i13 = this.f22187n - iK;
        this.f22187n = i13;
        byte[] bArr = this.f22186m;
        System.arraycopy(bArr, iK, bArr, 0, i13);
        byteBuffer.get(this.f22186m, this.f22187n, i12);
        this.f22187n += i12;
        byteBufferI.flip();
    }

    @Override // e5.q
    public final g.a e(g.a aVar) throws g.b {
        if (aVar.f22200c != 2) {
            throw new g.b(aVar);
        }
        this.f22184k = true;
        return (this.f22183i == 0 && this.j == 0) ? g.a.f22197e : aVar;
    }

    @Override // e5.q
    public final void f() {
        if (this.f22184k) {
            this.f22184k = false;
            int i10 = this.j;
            int i11 = this.f22256b.f22201d;
            this.f22186m = new byte[i10 * i11];
            this.f22185l = this.f22183i * i11;
        }
        this.f22187n = 0;
    }

    @Override // e5.q
    public final void g() {
        if (this.f22184k) {
            int i10 = this.f22187n;
            if (i10 > 0) {
                this.f22188o += (long) (i10 / this.f22256b.f22201d);
            }
            this.f22187n = 0;
        }
    }

    @Override // e5.q
    public final void h() {
        this.f22186m = j0.f21518f;
    }

    @Override // e5.q, e5.g
    public final boolean isEnded() {
        return super.isEnded() && this.f22187n == 0;
    }
}
