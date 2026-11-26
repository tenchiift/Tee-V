package pg;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/* JADX INFO: loaded from: classes4.dex */
public final class c implements e5.g {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public volatile long f30999b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f31000c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public byte[] f31001d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f31002e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f31003f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f31004g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f31005h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ByteBuffer f31006i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public byte[] f31007k;

    @Override // e5.g
    public final ByteBuffer a() {
        ByteBuffer byteBuffer = this.f31006i;
        this.f31006i = e5.g.f22196a;
        return byteBuffer;
    }

    @Override // e5.g
    public final void b(ByteBuffer byteBuffer) {
        int i10;
        if (byteBuffer.hasRemaining()) {
            long j = this.f30999b;
            if (j == 0 || (i10 = this.f31000c) <= 0) {
                int iRemaining = byteBuffer.remaining();
                if (this.f31006i.capacity() < iRemaining) {
                    this.f31006i = ByteBuffer.allocateDirect(iRemaining).order(ByteOrder.nativeOrder());
                } else {
                    this.f31006i.clear();
                }
                ByteBuffer byteBuffer2 = this.f31006i;
                byteBuffer2.put(byteBuffer);
                byteBuffer2.flip();
                return;
            }
            if (j <= 0) {
                int i11 = (int) (((long) i10) * (-j));
                int i12 = this.f31005h;
                if (i12 < i11) {
                    int iMin = Math.min(i11 - i12, byteBuffer.remaining());
                    byteBuffer.position(byteBuffer.position() + iMin);
                    this.f31005h += iMin;
                    if (!byteBuffer.hasRemaining()) {
                        this.f31006i = e5.g.f22196a;
                        return;
                    }
                }
                int iRemaining2 = byteBuffer.remaining();
                if (this.f31006i.capacity() < iRemaining2) {
                    this.f31006i = ByteBuffer.allocateDirect(iRemaining2).order(ByteOrder.nativeOrder());
                } else {
                    this.f31006i.clear();
                }
                ByteBuffer byteBuffer3 = this.f31006i;
                byteBuffer3.put(byteBuffer);
                byteBuffer3.flip();
                return;
            }
            byte[] bArr = this.f31001d;
            if (bArr == null) {
                int iRemaining3 = byteBuffer.remaining();
                if (this.f31006i.capacity() < iRemaining3) {
                    this.f31006i = ByteBuffer.allocateDirect(iRemaining3).order(ByteOrder.nativeOrder());
                } else {
                    this.f31006i.clear();
                }
                ByteBuffer byteBuffer4 = this.f31006i;
                byteBuffer4.put(byteBuffer);
                byteBuffer4.flip();
                return;
            }
            int i13 = (int) (((long) i10) * j);
            int length = bArr.length;
            if (i13 > length) {
                i13 = length;
            }
            int iRemaining4 = byteBuffer.remaining();
            int i14 = this.f31004g;
            if (i14 < i13) {
                int iMin2 = Math.min(i13 - i14, iRemaining4);
                if (this.f31007k.length < iMin2) {
                    this.f31007k = new byte[iMin2];
                }
                byte[] bArr2 = this.f31007k;
                byteBuffer.get(bArr2, 0, iMin2);
                e(bArr, bArr2, iMin2);
                if (!byteBuffer.hasRemaining()) {
                    this.f31006i = e5.g.f22196a;
                    return;
                }
            }
            int iRemaining5 = byteBuffer.remaining();
            if (this.f31006i.capacity() < iRemaining5) {
                this.f31006i = ByteBuffer.allocateDirect(iRemaining5).order(ByteOrder.nativeOrder());
            } else {
                this.f31006i.clear();
            }
            ByteBuffer byteBuffer5 = this.f31006i;
            if (this.f31007k.length < iRemaining5) {
                this.f31007k = new byte[iRemaining5];
            }
            byte[] bArr3 = this.f31007k;
            int iMin3 = Math.min(iRemaining5, this.f31004g);
            int i15 = 0;
            while (iMin3 > 0) {
                int iMin4 = Math.min(iMin3, bArr.length - this.f31003f);
                System.arraycopy(bArr, this.f31003f, bArr3, i15, iMin4);
                this.f31003f = (this.f31003f + iMin4) % bArr.length;
                i15 += iMin4;
                iMin3 -= iMin4;
            }
            while (i15 < iRemaining5) {
                bArr3[i15] = 0;
                i15++;
            }
            byteBuffer5.put(bArr3, 0, iRemaining5);
            byteBuffer.get(bArr3, 0, iRemaining5);
            e(bArr, bArr3, iRemaining5);
            byteBuffer5.flip();
        }
    }

    @Override // e5.g
    public final e5.g.a c(e5.g.a aVar) {
        int i10;
        int i11 = aVar.f22201d;
        int i12 = (i11 <= 0 || (i10 = aVar.f22198a) <= 0) ? 0 : (i10 * i11) / 1000;
        this.f31000c = i12;
        if (i12 > 0) {
            int i13 = i12 * 5000;
            byte[] bArr = this.f31001d;
            if (bArr == null || bArr.length < i13) {
                this.f31001d = new byte[i13];
            }
        }
        return aVar;
    }

    @Override // e5.g
    public final void d() {
        this.j = true;
    }

    public final void e(byte[] bArr, byte[] bArr2, int i10) {
        int i11 = 0;
        int i12 = i10;
        while (i12 > 0) {
            int iMin = Math.min(i12, bArr.length - this.f31002e);
            System.arraycopy(bArr2, i11, bArr, this.f31002e, iMin);
            this.f31002e = (this.f31002e + iMin) % bArr.length;
            i11 += iMin;
            i12 -= iMin;
        }
        this.f31004g = Math.min(this.f31004g + i10, bArr.length);
    }

    @Override // e5.g
    public final void flush() {
        this.f31006i = e5.g.f22196a;
        this.j = false;
        this.f31002e = 0;
        this.f31003f = 0;
        this.f31004g = 0;
        this.f31005h = 0;
    }

    @Override // e5.g
    public final boolean isActive() {
        return true;
    }

    @Override // e5.g
    public final boolean isEnded() {
        return this.j && this.f31006i == e5.g.f22196a;
    }

    @Override // e5.g
    public final void reset() {
        flush();
        e5.g.a aVar = e5.g.a.f22197e;
        this.f31001d = null;
        this.f31007k = new byte[0];
        this.f31000c = 0;
    }
}
