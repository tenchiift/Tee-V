package e5;

import d7.j0;
import java.nio.ByteBuffer;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class y extends q {
    @Override // e5.g
    public final void b(ByteBuffer byteBuffer) {
        int iPosition = byteBuffer.position();
        int iLimit = byteBuffer.limit();
        int i10 = iLimit - iPosition;
        int i11 = this.f22256b.f22200c;
        if (i11 == 3) {
            i10 *= 2;
        } else if (i11 == 4) {
            i10 /= 2;
        } else if (i11 != 268435456) {
            if (i11 != 536870912) {
                if (i11 != 805306368) {
                    throw new IllegalStateException();
                }
                i10 /= 2;
            } else {
                i10 /= 3;
                i10 *= 2;
            }
        }
        ByteBuffer byteBufferI = i(i10);
        int i12 = this.f22256b.f22200c;
        if (i12 == 3) {
            while (iPosition < iLimit) {
                byteBufferI.put((byte) 0);
                byteBufferI.put((byte) ((byteBuffer.get(iPosition) & 255) - 128));
                iPosition++;
            }
        } else if (i12 == 4) {
            while (iPosition < iLimit) {
                short sJ = (short) (j0.j(byteBuffer.getFloat(iPosition), -1.0f, 1.0f) * 32767.0f);
                byteBufferI.put((byte) (sJ & 255));
                byteBufferI.put((byte) ((sJ >> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG));
                iPosition += 4;
            }
        } else if (i12 == 268435456) {
            while (iPosition < iLimit) {
                byteBufferI.put(byteBuffer.get(iPosition + 1));
                byteBufferI.put(byteBuffer.get(iPosition));
                iPosition += 2;
            }
        } else if (i12 == 536870912) {
            while (iPosition < iLimit) {
                byteBufferI.put(byteBuffer.get(iPosition + 1));
                byteBufferI.put(byteBuffer.get(iPosition + 2));
                iPosition += 3;
            }
        } else {
            if (i12 != 805306368) {
                throw new IllegalStateException();
            }
            while (iPosition < iLimit) {
                byteBufferI.put(byteBuffer.get(iPosition + 2));
                byteBufferI.put(byteBuffer.get(iPosition + 3));
                iPosition += 4;
            }
        }
        byteBuffer.position(byteBuffer.limit());
        byteBufferI.flip();
    }

    @Override // e5.q
    public final g.a e(g.a aVar) throws g.b {
        int i10 = aVar.f22200c;
        if (i10 == 3 || i10 == 2 || i10 == 268435456 || i10 == 536870912 || i10 == 805306368 || i10 == 4) {
            return i10 != 2 ? new g.a(aVar.f22198a, aVar.f22199b, 2) : g.a.f22197e;
        }
        throw new g.b(aVar);
    }
}
