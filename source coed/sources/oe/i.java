package oe;

import java.io.Closeable;
import java.io.Flushable;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.nio.ByteBuffer;
import java.nio.CharBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.CharsetEncoder;
import java.nio.charset.CoderResult;
import java.nio.charset.CodingErrorAction;
import org.msgpack.core.buffer.MessageBuffer;
import org.msgpack.core.buffer.MessageBufferOutput;

/* JADX INFO: loaded from: classes.dex */
public class i implements Closeable, Flushable {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final boolean f29847h;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f29848a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f29849b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f29850c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final MessageBufferOutput f29851d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public MessageBuffer f29852e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f29853f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public CharsetEncoder f29854g;

    static {
        boolean z10 = false;
        try {
            Class<?> cls = Class.forName("android.os.Build$VERSION");
            int i10 = cls.getField("SDK_INT").getInt(cls.getConstructor(null).newInstance(null));
            if (i10 >= 14 && i10 < 21) {
                z10 = true;
            }
        } catch (ClassNotFoundException unused) {
        } catch (IllegalAccessException e10) {
            e10.printStackTrace();
        } catch (InstantiationException e11) {
            e11.printStackTrace();
        } catch (NoSuchFieldException e12) {
            e12.printStackTrace();
        } catch (NoSuchMethodException e13) {
            e13.printStackTrace();
        } catch (InvocationTargetException e14) {
            e14.printStackTrace();
        }
        f29847h = z10;
    }

    public i(MessageBufferOutput messageBufferOutput, g.b bVar) {
        this.f29851d = messageBufferOutput;
        this.f29848a = bVar.f29836a;
        this.f29849b = bVar.f29837b;
        this.f29850c = bVar.f29839d;
    }

    public final void A(byte b10, long j) throws IOException {
        d(9);
        MessageBuffer messageBuffer = this.f29852e;
        int i10 = this.f29853f;
        this.f29853f = i10 + 1;
        messageBuffer.putByte(i10, b10);
        this.f29852e.putLong(this.f29853f, j);
        this.f29853f += 8;
    }

    public final void D(byte b10, short s10) throws IOException {
        d(3);
        MessageBuffer messageBuffer = this.f29852e;
        int i10 = this.f29853f;
        this.f29853f = i10 + 1;
        messageBuffer.putByte(i10, b10);
        this.f29852e.putShort(this.f29853f, s10);
        this.f29853f += 2;
    }

    public final void a(byte[] bArr) throws IOException {
        int length = bArr.length;
        MessageBuffer messageBuffer = this.f29852e;
        if (messageBuffer != null) {
            int size = messageBuffer.size();
            int i10 = this.f29853f;
            if (size - i10 >= length && length <= this.f29849b) {
                this.f29852e.putBytes(i10, bArr, 0, length);
                this.f29853f += length;
                return;
            }
        }
        flush();
        this.f29851d.add(bArr, 0, length);
    }

    public final int b(int i10, String str) {
        if (this.f29854g == null) {
            CharsetEncoder charsetEncoderNewEncoder = g.f29833a.newEncoder();
            CodingErrorAction codingErrorAction = CodingErrorAction.REPLACE;
            this.f29854g = charsetEncoderNewEncoder.onMalformedInput(codingErrorAction).onUnmappableCharacter(codingErrorAction);
        }
        this.f29854g.reset();
        MessageBuffer messageBuffer = this.f29852e;
        ByteBuffer byteBufferSliceAsByteBuffer = messageBuffer.sliceAsByteBuffer(i10, messageBuffer.size() - i10);
        int iPosition = byteBufferSliceAsByteBuffer.position();
        CoderResult coderResultEncode = this.f29854g.encode(CharBuffer.wrap(str), byteBufferSliceAsByteBuffer, true);
        if (coderResultEncode.isError()) {
            try {
                coderResultEncode.throwException();
            } catch (CharacterCodingException e10) {
                throw new k(e10);
            }
        }
        if (coderResultEncode.isUnderflow() && !coderResultEncode.isOverflow() && this.f29854g.flush(byteBufferSliceAsByteBuffer).isUnderflow()) {
            return byteBufferSliceAsByteBuffer.position() - iPosition;
        }
        return -1;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        MessageBufferOutput messageBufferOutput = this.f29851d;
        try {
            flush();
        } finally {
            messageBufferOutput.close();
        }
    }

    public final void d(int i10) throws IOException {
        MessageBuffer messageBuffer = this.f29852e;
        MessageBufferOutput messageBufferOutput = this.f29851d;
        if (messageBuffer == null) {
            this.f29852e = messageBufferOutput.next(i10);
        } else if (this.f29853f + i10 >= messageBuffer.size()) {
            messageBufferOutput.writeBuffer(this.f29853f);
            this.f29852e = null;
            this.f29853f = 0;
            this.f29852e = messageBufferOutput.next(i10);
        }
    }

    @Override // java.io.Flushable
    public final void flush() throws IOException {
        int i10 = this.f29853f;
        MessageBufferOutput messageBufferOutput = this.f29851d;
        if (i10 > 0) {
            messageBufferOutput.writeBuffer(i10);
            this.f29852e = null;
            this.f29853f = 0;
        }
        messageBufferOutput.flush();
    }

    public final void h(int i10) throws IOException {
        if (i10 < 0) {
            throw new IllegalArgumentException("array size must be >= 0");
        }
        if (i10 < 16) {
            v((byte) (i10 | (-112)));
        } else if (i10 < 65536) {
            D((byte) -36, (short) i10);
        } else {
            x((byte) -35, i10);
        }
    }

    public final void i(int i10) throws IOException {
        if (i10 < 256) {
            w((byte) -60, (byte) i10);
        } else if (i10 < 65536) {
            D((byte) -59, (short) i10);
        } else {
            x((byte) -58, i10);
        }
    }

    public final void k(byte b10) throws IOException {
        if (b10 < -32) {
            w((byte) -48, b10);
        } else {
            v(b10);
        }
    }

    public final void l(double d10) throws IOException {
        d(9);
        MessageBuffer messageBuffer = this.f29852e;
        int i10 = this.f29853f;
        this.f29853f = i10 + 1;
        messageBuffer.putByte(i10, (byte) -53);
        this.f29852e.putDouble(this.f29853f, d10);
        this.f29853f += 8;
    }

    public final void m(int i10) throws IOException {
        if (i10 < -32) {
            if (i10 < -32768) {
                x((byte) -46, i10);
                return;
            } else if (i10 < -128) {
                D((byte) -47, (short) i10);
                return;
            } else {
                w((byte) -48, (byte) i10);
                return;
            }
        }
        if (i10 < 128) {
            v((byte) i10);
            return;
        }
        if (i10 < 256) {
            w((byte) -52, (byte) i10);
        } else if (i10 < 65536) {
            D((byte) -51, (short) i10);
        } else {
            x((byte) -50, i10);
        }
    }

    public final void p(int i10) throws IOException {
        if (i10 < 0) {
            throw new IllegalArgumentException("map size must be >= 0");
        }
        if (i10 < 16) {
            v((byte) (i10 | (-128)));
        } else if (i10 < 65536) {
            D((byte) -34, (short) i10);
        } else {
            x((byte) -33, i10);
        }
    }

    public final void q() throws IOException {
        v((byte) -64);
    }

    public final void r(int i10) throws IOException {
        if (i10 < 32) {
            v((byte) (i10 | (-96)));
            return;
        }
        if (this.f29850c && i10 < 256) {
            w((byte) -39, (byte) i10);
        } else if (i10 < 65536) {
            D((byte) -38, (short) i10);
        } else {
            x((byte) -37, i10);
        }
    }

    public final void s(short s10) throws IOException {
        if (s10 < -32) {
            if (s10 < -128) {
                D((byte) -47, s10);
                return;
            } else {
                w((byte) -48, (byte) s10);
                return;
            }
        }
        if (s10 < 128) {
            v((byte) s10);
        } else if (s10 < 256) {
            w((byte) -52, (byte) s10);
        } else {
            D((byte) -51, s10);
        }
    }

    public final void u(String str) throws IOException {
        if (str.length() <= 0) {
            r(0);
            return;
        }
        if (f29847h || str.length() < this.f29848a) {
            byte[] bytes = str.getBytes(g.f29833a);
            r(bytes.length);
            a(bytes);
            return;
        }
        if (str.length() < 256) {
            d((str.length() * 6) + 3);
            int iB = b(this.f29853f + 2, str);
            if (iB >= 0) {
                if (this.f29850c && iB < 256) {
                    MessageBuffer messageBuffer = this.f29852e;
                    int i10 = this.f29853f;
                    this.f29853f = i10 + 1;
                    messageBuffer.putByte(i10, (byte) -39);
                    MessageBuffer messageBuffer2 = this.f29852e;
                    int i11 = this.f29853f;
                    this.f29853f = i11 + 1;
                    messageBuffer2.putByte(i11, (byte) iB);
                    this.f29853f += iB;
                    return;
                }
                if (iB >= 65536) {
                    throw new IllegalArgumentException("Unexpected UTF-8 encoder state");
                }
                MessageBuffer messageBuffer3 = this.f29852e;
                int i12 = this.f29853f;
                messageBuffer3.putMessageBuffer(i12 + 3, messageBuffer3, i12 + 2, iB);
                MessageBuffer messageBuffer4 = this.f29852e;
                int i13 = this.f29853f;
                this.f29853f = i13 + 1;
                messageBuffer4.putByte(i13, (byte) -38);
                this.f29852e.putShort(this.f29853f, (short) iB);
                this.f29853f = this.f29853f + 2 + iB;
                return;
            }
        } else if (str.length() < 65536) {
            d((str.length() * 6) + 5);
            int iB2 = b(this.f29853f + 3, str);
            if (iB2 >= 0) {
                if (iB2 < 65536) {
                    MessageBuffer messageBuffer5 = this.f29852e;
                    int i14 = this.f29853f;
                    this.f29853f = i14 + 1;
                    messageBuffer5.putByte(i14, (byte) -38);
                    this.f29852e.putShort(this.f29853f, (short) iB2);
                    this.f29853f = this.f29853f + 2 + iB2;
                    return;
                }
                if (iB2 >= 4294967296L) {
                    throw new IllegalArgumentException("Unexpected UTF-8 encoder state");
                }
                MessageBuffer messageBuffer6 = this.f29852e;
                int i15 = this.f29853f;
                messageBuffer6.putMessageBuffer(i15 + 5, messageBuffer6, i15 + 3, iB2);
                MessageBuffer messageBuffer7 = this.f29852e;
                int i16 = this.f29853f;
                this.f29853f = i16 + 1;
                messageBuffer7.putByte(i16, (byte) -37);
                this.f29852e.putInt(this.f29853f, iB2);
                this.f29853f = this.f29853f + 4 + iB2;
                return;
            }
        }
        byte[] bytes2 = str.getBytes(g.f29833a);
        r(bytes2.length);
        a(bytes2);
    }

    public final void v(byte b10) throws IOException {
        d(1);
        MessageBuffer messageBuffer = this.f29852e;
        int i10 = this.f29853f;
        this.f29853f = i10 + 1;
        messageBuffer.putByte(i10, b10);
    }

    public final void w(byte b10, byte b11) throws IOException {
        d(2);
        MessageBuffer messageBuffer = this.f29852e;
        int i10 = this.f29853f;
        this.f29853f = i10 + 1;
        messageBuffer.putByte(i10, b10);
        MessageBuffer messageBuffer2 = this.f29852e;
        int i11 = this.f29853f;
        this.f29853f = i11 + 1;
        messageBuffer2.putByte(i11, b11);
    }

    public final void x(byte b10, int i10) throws IOException {
        d(5);
        MessageBuffer messageBuffer = this.f29852e;
        int i11 = this.f29853f;
        this.f29853f = i11 + 1;
        messageBuffer.putByte(i11, b10);
        this.f29852e.putInt(this.f29853f, i10);
        this.f29853f += 4;
    }
}
