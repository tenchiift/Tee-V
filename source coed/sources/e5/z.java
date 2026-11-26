package e5;

import d7.j0;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public final class z extends q {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final long f22338i = 150000;
    public final long j = 20000;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final short f22339k = 1024;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f22340l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f22341m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public byte[] f22342n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public byte[] f22343o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f22344p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f22345q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f22346r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f22347s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f22348t;

    public z() {
        byte[] bArr = j0.f21518f;
        this.f22342n = bArr;
        this.f22343o = bArr;
    }

    @Override // e5.g
    public final void b(ByteBuffer byteBuffer) {
        int iPosition;
        while (byteBuffer.hasRemaining() && !this.f22261g.hasRemaining()) {
            int i10 = this.f22344p;
            if (i10 == 0) {
                int iLimit = byteBuffer.limit();
                byteBuffer.limit(Math.min(iLimit, byteBuffer.position() + this.f22342n.length));
                int iLimit2 = byteBuffer.limit() - 2;
                while (true) {
                    if (iLimit2 < byteBuffer.position()) {
                        iPosition = byteBuffer.position();
                        break;
                    } else {
                        if (Math.abs((int) byteBuffer.getShort(iLimit2)) > this.f22339k) {
                            int i11 = this.f22340l;
                            iPosition = ((iLimit2 / i11) * i11) + i11;
                            break;
                        }
                        iLimit2 -= 2;
                    }
                }
                if (iPosition == byteBuffer.position()) {
                    this.f22344p = 1;
                } else {
                    byteBuffer.limit(iPosition);
                    int iRemaining = byteBuffer.remaining();
                    i(iRemaining).put(byteBuffer).flip();
                    if (iRemaining > 0) {
                        this.f22347s = true;
                    }
                }
                byteBuffer.limit(iLimit);
            } else if (i10 == 1) {
                int iLimit3 = byteBuffer.limit();
                int iJ = j(byteBuffer);
                int iPosition2 = iJ - byteBuffer.position();
                byte[] bArr = this.f22342n;
                int length = bArr.length;
                int i12 = this.f22345q;
                int i13 = length - i12;
                if (iJ >= iLimit3 || iPosition2 >= i13) {
                    int iMin = Math.min(iPosition2, i13);
                    byteBuffer.limit(byteBuffer.position() + iMin);
                    byteBuffer.get(this.f22342n, this.f22345q, iMin);
                    int i14 = this.f22345q + iMin;
                    this.f22345q = i14;
                    byte[] bArr2 = this.f22342n;
                    if (i14 == bArr2.length) {
                        if (this.f22347s) {
                            k(this.f22346r, bArr2);
                            this.f22348t += (long) ((this.f22345q - (this.f22346r * 2)) / this.f22340l);
                        } else {
                            this.f22348t += (long) ((i14 - this.f22346r) / this.f22340l);
                        }
                        l(byteBuffer, this.f22342n, this.f22345q);
                        this.f22345q = 0;
                        this.f22344p = 2;
                    }
                    byteBuffer.limit(iLimit3);
                } else {
                    k(i12, bArr);
                    this.f22345q = 0;
                    this.f22344p = 0;
                }
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException();
                }
                int iLimit4 = byteBuffer.limit();
                int iJ2 = j(byteBuffer);
                byteBuffer.limit(iJ2);
                this.f22348t += (long) (byteBuffer.remaining() / this.f22340l);
                l(byteBuffer, this.f22343o, this.f22346r);
                if (iJ2 < iLimit4) {
                    k(this.f22346r, this.f22343o);
                    this.f22344p = 0;
                    byteBuffer.limit(iLimit4);
                }
            }
        }
    }

    @Override // e5.q
    public final g.a e(g.a aVar) throws g.b {
        if (aVar.f22200c == 2) {
            return this.f22341m ? aVar : g.a.f22197e;
        }
        throw new g.b(aVar);
    }

    @Override // e5.q
    public final void f() {
        if (this.f22341m) {
            g.a aVar = this.f22256b;
            int i10 = aVar.f22201d;
            this.f22340l = i10;
            int i11 = aVar.f22198a;
            int i12 = ((int) ((this.f22338i * ((long) i11)) / 1000000)) * i10;
            if (this.f22342n.length != i12) {
                this.f22342n = new byte[i12];
            }
            int i13 = ((int) ((this.j * ((long) i11)) / 1000000)) * i10;
            this.f22346r = i13;
            if (this.f22343o.length != i13) {
                this.f22343o = new byte[i13];
            }
        }
        this.f22344p = 0;
        this.f22348t = 0L;
        this.f22345q = 0;
        this.f22347s = false;
    }

    @Override // e5.q
    public final void g() {
        int i10 = this.f22345q;
        if (i10 > 0) {
            k(i10, this.f22342n);
        }
        if (this.f22347s) {
            return;
        }
        this.f22348t += (long) (this.f22346r / this.f22340l);
    }

    @Override // e5.q
    public final void h() {
        this.f22341m = false;
        this.f22346r = 0;
        byte[] bArr = j0.f21518f;
        this.f22342n = bArr;
        this.f22343o = bArr;
    }

    @Override // e5.q, e5.g
    public final boolean isActive() {
        return this.f22341m;
    }

    public final int j(ByteBuffer byteBuffer) {
        for (int iPosition = byteBuffer.position(); iPosition < byteBuffer.limit(); iPosition += 2) {
            if (Math.abs((int) byteBuffer.getShort(iPosition)) > this.f22339k) {
                int i10 = this.f22340l;
                return (iPosition / i10) * i10;
            }
        }
        return byteBuffer.limit();
    }

    public final void k(int i10, byte[] bArr) {
        i(i10).put(bArr, 0, i10).flip();
        if (i10 > 0) {
            this.f22347s = true;
        }
    }

    public final void l(ByteBuffer byteBuffer, byte[] bArr, int i10) {
        int iMin = Math.min(byteBuffer.remaining(), this.f22346r);
        int i11 = this.f22346r - iMin;
        System.arraycopy(bArr, i10 - i11, this.f22343o, 0, i11);
        byteBuffer.position(byteBuffer.limit() - iMin);
        byteBuffer.get(this.f22343o, i11, iMin);
    }
}
