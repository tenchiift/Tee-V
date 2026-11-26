package oe;

import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.constant.bc;
import java.io.Closeable;
import java.io.IOException;
import java.math.BigInteger;
import java.nio.ByteBuffer;
import java.nio.CharBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.CharsetDecoder;
import java.nio.charset.CoderResult;
import java.nio.charset.CodingErrorAction;
import org.msgpack.core.buffer.MessageBuffer;
import org.msgpack.core.buffer.MessageBufferInput;

/* JADX INFO: loaded from: classes.dex */
public final class m implements Closeable {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final MessageBuffer f29855o = MessageBuffer.wrap(new byte[0]);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f29856a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f29857b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final CodingErrorAction f29858c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CodingErrorAction f29859d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f29860e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f29861f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final MessageBufferInput f29862g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f29864i;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f29865k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public StringBuilder f29866l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public CharsetDecoder f29867m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public CharBuffer f29868n;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public MessageBuffer f29863h = f29855o;
    public final MessageBuffer j = MessageBuffer.allocate(8);

    public m(MessageBufferInput messageBufferInput, g.c cVar) {
        this.f29862g = messageBufferInput;
        this.f29856a = cVar.f29840a;
        this.f29857b = cVar.f29841b;
        this.f29858c = cVar.f29842c;
        this.f29859d = cVar.f29843d;
        this.f29860e = cVar.f29844e;
        this.f29861f = cVar.f29846g;
    }

    public static e k(int i10) {
        return new e(BigInteger.valueOf(((long) (i10 & NetworkUtil.UNAVAILABLE)) + 2147483648L));
    }

    public static e l(long j) {
        return new e(BigInteger.valueOf(j - Long.MIN_VALUE).setBit(63));
    }

    public static h q(String str, byte b10) {
        b bVar = b.L[b10 & 255];
        b bVar2 = b.f29813g;
        if (bVar == bVar2) {
            return new f(a0.a.b("Expected ", str, ", but encountered 0xC1 \"NEVER_USED\" byte"));
        }
        if (bVar == bVar2) {
            bVar.getClass();
            throw new c("Cannot convert NEVER_USED to ValueType");
        }
        String strName = bVar.f29831a.name();
        return new l(String.format("Expected %s, but got %s (%02x)", str, strName.substring(0, 1) + strName.substring(1).toLowerCase(), Byte.valueOf(b10)));
    }

    public final int A() throws IOException {
        byte b10 = readByte();
        if ((b10 & (-16)) == -128) {
            return b10 & 15;
        }
        if (b10 == -34) {
            return readShort() & 65535;
        }
        if (b10 != -33) {
            throw q("Map", b10);
        }
        int i10 = readInt();
        if (i10 >= 0) {
            return i10;
        }
        throw new j();
    }

    public final void D() throws IOException {
        byte b10 = readByte();
        if (b10 != -64) {
            throw q("Nil", b10);
        }
    }

    public final short F() throws IOException {
        byte b10 = readByte();
        if (g.a.a(b10)) {
            return b10;
        }
        switch (b10) {
            case -52:
                return (short) (readByte() & 255);
            case -51:
                short s10 = readShort();
                if (s10 >= 0) {
                    return s10;
                }
                throw new e(BigInteger.valueOf(s10 & 65535));
            case -50:
                int i10 = readInt();
                if (i10 < 0 || i10 > 32767) {
                    throw k(i10);
                }
                return (short) i10;
            case -49:
                long j = readLong();
                if (j < 0 || j > 32767) {
                    throw l(j);
                }
                return (short) j;
            case -48:
                return readByte();
            case -47:
                return readShort();
            case -46:
                int i11 = readInt();
                if (i11 < -32768 || i11 > 32767) {
                    throw new e(BigInteger.valueOf(i11));
                }
                return (short) i11;
            case -45:
                long j10 = readLong();
                if (j10 < -32768 || j10 > 32767) {
                    throw new e(BigInteger.valueOf(j10));
                }
                return (short) j10;
            default:
                throw q("Integer", b10);
        }
    }

    public final String G() throws IOException {
        int i10;
        int i11;
        int iLimit;
        int iRemaining;
        byte b10 = readByte();
        if ((b10 & (-32)) == -96) {
            iLimit = b10 & 31;
        } else {
            switch (b10) {
                case -39:
                    i10 = readByte() & 255;
                    break;
                case bc.V /* -38 */:
                    i10 = readShort() & 65535;
                    break;
                case -37:
                    i10 = readInt();
                    if (i10 < 0) {
                        throw new j();
                    }
                    break;
                default:
                    i10 = -1;
                    break;
            }
            if (i10 < 0) {
                if (this.f29857b) {
                    switch (b10) {
                        case -60:
                            i11 = readByte() & 255;
                            break;
                        case -59:
                            i11 = 65535 & readShort();
                            break;
                        case -58:
                            i11 = readInt();
                            if (i11 < 0) {
                                throw new j();
                            }
                            break;
                        default:
                            i11 = -1;
                            break;
                    }
                    if (i11 >= 0) {
                        iLimit = i11;
                    }
                }
                throw q("String", b10);
            }
            iLimit = i10;
        }
        if (iLimit == 0) {
            return "";
        }
        int i12 = this.f29860e;
        if (iLimit > i12) {
            throw new j(String.format("cannot unpack a String of size larger than %,d: %,d", Integer.valueOf(i12), Integer.valueOf(iLimit)));
        }
        CharsetDecoder charsetDecoder = this.f29867m;
        if (charsetDecoder == null) {
            this.f29868n = CharBuffer.allocate(this.f29861f);
            this.f29867m = g.f29833a.newDecoder().onMalformedInput(this.f29858c).onUnmappableCharacter(this.f29859d);
        } else {
            charsetDecoder.reset();
        }
        StringBuilder sb2 = this.f29866l;
        if (sb2 == null) {
            this.f29866l = new StringBuilder();
        } else {
            sb2.setLength(0);
        }
        if (this.f29863h.size() - this.f29864i >= iLimit) {
            return a(iLimit);
        }
        while (iLimit > 0) {
            try {
                int size = this.f29863h.size();
                int i13 = this.f29864i;
                int i14 = size - i13;
                if (i14 >= iLimit) {
                    this.f29866l.append(a(iLimit));
                    break;
                }
                if (i14 == 0) {
                    i();
                } else {
                    ByteBuffer byteBufferSliceAsByteBuffer = this.f29863h.sliceAsByteBuffer(i13, i14);
                    int iPosition = byteBufferSliceAsByteBuffer.position();
                    this.f29868n.clear();
                    CoderResult coderResultDecode = this.f29867m.decode(byteBufferSliceAsByteBuffer, this.f29868n, false);
                    int iPosition2 = byteBufferSliceAsByteBuffer.position() - iPosition;
                    this.f29864i += iPosition2;
                    iLimit -= iPosition2;
                    this.f29866l.append(this.f29868n.flip());
                    if (coderResultDecode.isError()) {
                        h(coderResultDecode);
                    }
                    if (coderResultDecode.isUnderflow() && iPosition2 < i14) {
                        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(Integer.numberOfLeadingZeros((~(this.f29863h.getByte(this.f29864i) & 255)) << 24));
                        MessageBuffer messageBuffer = this.f29863h;
                        messageBuffer.getBytes(this.f29864i, messageBuffer.size() - this.f29864i, byteBufferAllocate);
                        while (true) {
                            i();
                            iRemaining = byteBufferAllocate.remaining();
                            if (this.f29863h.size() >= iRemaining) {
                                break;
                            }
                            MessageBuffer messageBuffer2 = this.f29863h;
                            messageBuffer2.getBytes(0, messageBuffer2.size(), byteBufferAllocate);
                            this.f29864i = this.f29863h.size();
                        }
                        this.f29863h.getBytes(0, iRemaining, byteBufferAllocate);
                        this.f29864i = iRemaining;
                        byteBufferAllocate.position(0);
                        this.f29868n.clear();
                        CoderResult coderResultDecode2 = this.f29867m.decode(byteBufferAllocate, this.f29868n, false);
                        if (coderResultDecode2.isError()) {
                            h(coderResultDecode2);
                        }
                        if (coderResultDecode2.isOverflow() || (coderResultDecode2.isUnderflow() && byteBufferAllocate.position() < byteBufferAllocate.limit())) {
                            try {
                                coderResultDecode2.throwException();
                                throw new c("Unexpected UTF-8 multibyte sequence");
                            } catch (Exception e10) {
                                throw new c("Unexpected UTF-8 multibyte sequence", e10);
                            }
                        }
                        iLimit -= byteBufferAllocate.limit();
                        this.f29866l.append(this.f29868n.flip());
                    }
                }
            } catch (CharacterCodingException e11) {
                throw new k(e11);
            }
        }
        return this.f29866l.toString();
    }

    public final String a(int i10) {
        CodingErrorAction codingErrorAction = CodingErrorAction.REPLACE;
        if (this.f29858c == codingErrorAction && this.f29859d == codingErrorAction && this.f29863h.hasArray()) {
            String str = new String(this.f29863h.array(), this.f29863h.arrayOffset() + this.f29864i, i10, g.f29833a);
            this.f29864i += i10;
            return str;
        }
        try {
            CharBuffer charBufferDecode = this.f29867m.decode(this.f29863h.sliceAsByteBuffer(this.f29864i, i10));
            this.f29864i += i10;
            return charBufferDecode.toString();
        } catch (CharacterCodingException e10) {
            throw new k(e10);
        }
    }

    public final boolean b() throws IOException {
        while (this.f29863h.size() <= this.f29864i) {
            MessageBuffer next = this.f29862g.next();
            if (next == null) {
                return false;
            }
            this.f29863h.size();
            this.f29863h = next;
            this.f29864i = 0;
        }
        return true;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        this.f29863h = f29855o;
        this.f29864i = 0;
        this.f29862g.close();
    }

    public final b d() throws IOException {
        if (!b()) {
            throw new d();
        }
        return b.L[this.f29863h.getByte(this.f29864i) & 255];
    }

    public final void h(CoderResult coderResult) throws CharacterCodingException {
        if ((coderResult.isMalformed() && this.f29858c == CodingErrorAction.REPORT) || (coderResult.isUnmappable() && this.f29859d == CodingErrorAction.REPORT)) {
            coderResult.throwException();
        }
    }

    public final void i() throws IOException {
        MessageBuffer next = this.f29862g.next();
        if (next == null) {
            throw new d();
        }
        this.f29863h.size();
        this.f29863h = next;
        this.f29864i = 0;
    }

    public final MessageBuffer m(int i10) throws IOException {
        int size = this.f29863h.size();
        int i11 = this.f29864i;
        int i12 = size - i11;
        if (i12 >= i10) {
            this.f29865k = i11;
            this.f29864i = i11 + i10;
            return this.f29863h;
        }
        MessageBuffer messageBuffer = this.j;
        if (i12 > 0) {
            messageBuffer.putMessageBuffer(0, this.f29863h, i11, i12);
            i10 -= i12;
        } else {
            i12 = 0;
        }
        while (true) {
            i();
            int size2 = this.f29863h.size();
            if (size2 >= i10) {
                messageBuffer.putMessageBuffer(i12, this.f29863h, 0, i10);
                this.f29864i = i10;
                this.f29865k = 0;
                return messageBuffer;
            }
            messageBuffer.putMessageBuffer(i12, this.f29863h, 0, size2);
            i10 -= size2;
            i12 += size2;
        }
    }

    public final void p(byte[] bArr) throws IOException {
        int length = bArr.length;
        int i10 = 0;
        while (true) {
            int size = this.f29863h.size();
            int i11 = this.f29864i;
            int i12 = size - i11;
            if (i12 >= length) {
                this.f29863h.getBytes(i11, bArr, i10, length);
                this.f29864i += length;
                return;
            } else {
                this.f29863h.getBytes(i11, bArr, i10, i12);
                i10 += i12;
                length -= i12;
                this.f29864i += i12;
                i();
            }
        }
    }

    public final int r() throws IOException {
        byte b10 = readByte();
        if ((b10 & (-16)) == -112) {
            return b10 & 15;
        }
        if (b10 == -36) {
            return readShort() & 65535;
        }
        if (b10 != -35) {
            throw q("Array", b10);
        }
        int i10 = readInt();
        if (i10 >= 0) {
            return i10;
        }
        throw new j();
    }

    public final byte readByte() throws IOException {
        int size = this.f29863h.size();
        int i10 = this.f29864i;
        if (size > i10) {
            byte b10 = this.f29863h.getByte(i10);
            this.f29864i++;
            return b10;
        }
        i();
        if (this.f29863h.size() <= 0) {
            return readByte();
        }
        byte b11 = this.f29863h.getByte(0);
        this.f29864i = 1;
        return b11;
    }

    public final int readInt() throws IOException {
        return m(4).getInt(this.f29865k);
    }

    public final long readLong() throws IOException {
        return m(8).getLong(this.f29865k);
    }

    public final short readShort() throws IOException {
        return m(2).getShort(this.f29865k);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:30:0x0055 A[RETURN] */
    public final int s() throws IOException {
        int i10;
        byte b10 = readByte();
        if ((b10 & (-32)) == -96) {
            return b10 & 31;
        }
        int i11 = -1;
        switch (b10) {
            case -60:
                i10 = readByte() & 255;
                break;
            case -59:
                i10 = readShort() & 65535;
                break;
            case -58:
                i10 = readInt();
                if (i10 < 0) {
                    throw new j();
                }
                break;
            default:
                i10 = -1;
                break;
        }
        if (i10 >= 0) {
            return i10;
        }
        if (this.f29856a) {
            switch (b10) {
                case -39:
                    i11 = readByte() & 255;
                    if (i11 >= 0) {
                        return i11;
                    }
                    break;
                case bc.V /* -38 */:
                    i11 = readShort() & 65535;
                    if (i11 >= 0) {
                        return i11;
                    }
                    break;
                case -37:
                    i11 = readInt();
                    if (i11 < 0) {
                        throw new j();
                    }
                    if (i11 >= 0) {
                        return i11;
                    }
                    break;
                default:
                    if (i11 >= 0) {
                        return i11;
                    }
                    break;
            }
        }
        throw q("Binary", b10);
    }

    public final boolean u() throws IOException {
        byte b10 = readByte();
        if (b10 == -62) {
            return false;
        }
        if (b10 == -61) {
            return true;
        }
        throw q("boolean", b10);
    }

    public final byte v() throws IOException {
        long j;
        byte b10 = readByte();
        if (g.a.a(b10)) {
            return b10;
        }
        switch (b10) {
            case -52:
                byte b11 = readByte();
                if (b11 >= 0) {
                    return b11;
                }
                throw new e(BigInteger.valueOf(b11 & 255));
            case -51:
                short s10 = readShort();
                if (s10 < 0 || s10 > 127) {
                    throw new e(BigInteger.valueOf(s10 & 65535));
                }
                return (byte) s10;
            case -50:
                int i10 = readInt();
                if (i10 < 0 || i10 > 127) {
                    throw k(i10);
                }
                return (byte) i10;
            case -49:
                j = readLong();
                if (j < 0 || j > 127) {
                    throw l(j);
                }
                break;
            case -48:
                return readByte();
            case -47:
                short s11 = readShort();
                if (s11 < -128 || s11 > 127) {
                    throw new e(BigInteger.valueOf(s11));
                }
                return (byte) s11;
            case -46:
                int i11 = readInt();
                if (i11 < -128 || i11 > 127) {
                    throw new e(BigInteger.valueOf(i11));
                }
                return (byte) i11;
            case -45:
                j = readLong();
                if (j < -128 || j > 127) {
                    throw new e(BigInteger.valueOf(j));
                }
                break;
            default:
                throw q("Integer", b10);
        }
        return (byte) j;
    }

    public final double w() throws IOException {
        byte b10 = readByte();
        if (b10 == -54) {
            return m(4).getFloat(this.f29865k);
        }
        if (b10 == -53) {
            return m(8).getDouble(this.f29865k);
        }
        throw q("Float", b10);
    }

    public final int x() throws IOException {
        byte b10 = readByte();
        if (g.a.a(b10)) {
            return b10;
        }
        switch (b10) {
            case -52:
                return readByte() & 255;
            case -51:
                return readShort() & 65535;
            case -50:
                int i10 = readInt();
                if (i10 >= 0) {
                    return i10;
                }
                throw k(i10);
            case -49:
                long j = readLong();
                if (j < 0 || j > 2147483647L) {
                    throw l(j);
                }
                return (int) j;
            case -48:
                return readByte();
            case -47:
                return readShort();
            case -46:
                return readInt();
            case -45:
                long j10 = readLong();
                if (j10 < -2147483648L || j10 > 2147483647L) {
                    throw new e(BigInteger.valueOf(j10));
                }
                return (int) j10;
            default:
                throw q("Integer", b10);
        }
    }
}
