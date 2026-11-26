package okhttp3.internal.ws;

import java.io.Closeable;
import java.io.IOException;
import java.util.Random;
import vd.e;
import vd.f;
import vd.h;

/* JADX INFO: loaded from: classes3.dex */
public final class WebSocketWriter implements Closeable {
    private final boolean isClient;
    private final e.a maskCursor;
    private final byte[] maskKey;
    private final e messageBuffer = new e();
    private MessageDeflater messageDeflater;
    private final long minimumDeflateSize;
    private final boolean noContextTakeover;
    private final boolean perMessageDeflate;
    private final Random random;
    private final f sink;
    private final e sinkBuffer;
    private boolean writerClosed;

    public WebSocketWriter(boolean z10, f fVar, Random random, boolean z11, boolean z12, long j) {
        this.isClient = z10;
        this.sink = fVar;
        this.random = random;
        this.perMessageDeflate = z11;
        this.noContextTakeover = z12;
        this.minimumDeflateSize = j;
        this.sinkBuffer = fVar.getBuffer();
        this.maskKey = z10 ? new byte[4] : null;
        this.maskCursor = z10 ? new e.a() : null;
    }

    private final void writeControlFrame(int i10, h hVar) throws IOException {
        if (this.writerClosed) {
            throw new IOException("closed");
        }
        int iP = hVar.p();
        if (iP > 125) {
            throw new IllegalArgumentException("Payload size must be less than or equal to 125");
        }
        this.sinkBuffer.r(i10 | 128);
        if (this.isClient) {
            this.sinkBuffer.r(iP | 128);
            this.random.nextBytes(this.maskKey);
            e eVar = this.sinkBuffer;
            byte[] bArr = this.maskKey;
            eVar.getClass();
            eVar.write(bArr, 0, bArr.length);
            if (iP > 0) {
                e eVar2 = this.sinkBuffer;
                long j = eVar2.f35400b;
                hVar.F(hVar.p(), eVar2);
                this.sinkBuffer.l(this.maskCursor);
                this.maskCursor.b(j);
                WebSocketProtocol.INSTANCE.toggleMask(this.maskCursor, this.maskKey);
                this.maskCursor.close();
            }
        } else {
            this.sinkBuffer.r(iP);
            e eVar3 = this.sinkBuffer;
            eVar3.getClass();
            hVar.F(hVar.p(), eVar3);
        }
        this.sink.flush();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws Throwable {
        MessageDeflater messageDeflater = this.messageDeflater;
        if (messageDeflater != null) {
            messageDeflater.close();
        }
    }

    public final Random getRandom() {
        return this.random;
    }

    public final f getSink() {
        return this.sink;
    }

    public final void writeClose(int i10, h hVar) throws IOException {
        h byteString;
        if (i10 == 0 && hVar == null) {
            byteString = h.f35414d;
        } else {
            if (i10 != 0) {
                WebSocketProtocol.INSTANCE.validateCloseCode(i10);
            }
            e eVar = new e();
            eVar.x(i10);
            if (hVar != null) {
                hVar.F(hVar.p(), eVar);
            }
            byteString = eVar.readByteString(eVar.f35400b);
        }
        try {
            writeControlFrame(8, byteString);
        } finally {
            this.writerClosed = true;
        }
    }

    public final void writeMessageFrame(int i10, h hVar) throws IOException {
        if (this.writerClosed) {
            throw new IOException("closed");
        }
        this.messageBuffer.q(hVar);
        int i11 = i10 | 128;
        if (this.perMessageDeflate && hVar.p() >= this.minimumDeflateSize) {
            MessageDeflater messageDeflater = this.messageDeflater;
            if (messageDeflater == null) {
                messageDeflater = new MessageDeflater(this.noContextTakeover);
                this.messageDeflater = messageDeflater;
            }
            messageDeflater.deflate(this.messageBuffer);
            i11 = i10 | 192;
        }
        long j = this.messageBuffer.f35400b;
        this.sinkBuffer.r(i11);
        int i12 = this.isClient ? 128 : 0;
        if (j <= 125) {
            this.sinkBuffer.r(i12 | ((int) j));
        } else if (j <= 65535) {
            this.sinkBuffer.r(i12 | 126);
            this.sinkBuffer.x((int) j);
        } else {
            this.sinkBuffer.r(i12 | 127);
            this.sinkBuffer.w(j);
        }
        if (this.isClient) {
            this.random.nextBytes(this.maskKey);
            e eVar = this.sinkBuffer;
            byte[] bArr = this.maskKey;
            eVar.getClass();
            eVar.write(bArr, 0, bArr.length);
            if (j > 0) {
                this.messageBuffer.l(this.maskCursor);
                this.maskCursor.b(0L);
                WebSocketProtocol.INSTANCE.toggleMask(this.maskCursor, this.maskKey);
                this.maskCursor.close();
            }
        }
        this.sinkBuffer.write(this.messageBuffer, j);
        this.sink.emit();
    }

    public final void writePing(h hVar) throws IOException {
        writeControlFrame(9, hVar);
    }

    public final void writePong(h hVar) throws IOException {
        writeControlFrame(10, hVar);
    }
}
