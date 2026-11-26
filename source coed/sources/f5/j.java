package f5;

import java.util.ArrayDeque;

/* JADX INFO: loaded from: classes.dex */
public abstract class j implements d {
    private int availableInputBufferCount;

    /* JADX INFO: Incorrect field signature: [TI; */
    private final g[] availableInputBuffers;
    private int availableOutputBufferCount;

    /* JADX INFO: Incorrect field signature: [TO; */
    private final i[] availableOutputBuffers;
    private final Thread decodeThread;

    /* JADX INFO: Incorrect field signature: TI; */
    private g dequeuedInputBuffer;

    /* JADX INFO: Incorrect field signature: TE; */
    private f exception;
    private boolean flushed;
    private final Object lock = new Object();
    private final ArrayDeque<I> queuedInputBuffers = new ArrayDeque<>();
    private final ArrayDeque<O> queuedOutputBuffers = new ArrayDeque<>();
    private boolean released;
    private int skippedOutputBufferCount;

    public class a extends Thread {
        public a() {
            super("ExoPlayer:SimpleDecoder");
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public final void run() {
            j.this.run();
        }
    }

    /* JADX WARN: Incorrect types in method signature: ([TI;[TO;)V */
    public j(g[] gVarArr, i[] iVarArr) {
        this.availableInputBuffers = gVarArr;
        this.availableInputBufferCount = gVarArr.length;
        for (int i10 = 0; i10 < this.availableInputBufferCount; i10++) {
            this.availableInputBuffers[i10] = createInputBuffer();
        }
        this.availableOutputBuffers = iVarArr;
        this.availableOutputBufferCount = iVarArr.length;
        for (int i11 = 0; i11 < this.availableOutputBufferCount; i11++) {
            this.availableOutputBuffers[i11] = createOutputBuffer();
        }
        a aVar = new a();
        this.decodeThread = aVar;
        aVar.start();
    }

    private boolean canDecodeBuffer() {
        return !this.queuedInputBuffers.isEmpty() && this.availableOutputBufferCount > 0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference incomplete: some casts might be missing */
    private boolean decode() throws InterruptedException {
        f fVarCreateUnexpectedDecodeException;
        synchronized (this.lock) {
            while (!this.released && !canDecodeBuffer()) {
                try {
                    this.lock.wait();
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            if (this.released) {
                return false;
            }
            g gVar = (g) this.queuedInputBuffers.removeFirst();
            i[] iVarArr = this.availableOutputBuffers;
            int i10 = this.availableOutputBufferCount - 1;
            this.availableOutputBufferCount = i10;
            s6.d.b bVar = iVarArr[i10];
            boolean z10 = this.flushed;
            this.flushed = false;
            if (gVar.g(4)) {
                bVar.c(4);
            } else {
                if (gVar.g(Integer.MIN_VALUE)) {
                    bVar.c(Integer.MIN_VALUE);
                }
                try {
                    fVarCreateUnexpectedDecodeException = decode(gVar, bVar, z10);
                } catch (OutOfMemoryError e10) {
                    fVarCreateUnexpectedDecodeException = createUnexpectedDecodeException(e10);
                } catch (RuntimeException e11) {
                    fVarCreateUnexpectedDecodeException = createUnexpectedDecodeException(e11);
                }
                if (fVarCreateUnexpectedDecodeException != null) {
                    synchronized (this.lock) {
                        this.exception = fVarCreateUnexpectedDecodeException;
                    }
                    return false;
                }
            }
            synchronized (this.lock) {
                try {
                    if (this.flushed) {
                        bVar.h();
                    } else if (bVar.g(Integer.MIN_VALUE)) {
                        this.skippedOutputBufferCount++;
                        bVar.h();
                    } else {
                        bVar.f22725c = this.skippedOutputBufferCount;
                        this.skippedOutputBufferCount = 0;
                        this.queuedOutputBuffers.addLast((O) bVar);
                    }
                    releaseInputBufferInternal(gVar);
                } catch (Throwable th3) {
                    throw th3;
                }
            }
            return true;
        }
    }

    private void maybeNotifyDecodeLoop() {
        if (canDecodeBuffer()) {
            this.lock.notify();
        }
    }

    private void maybeThrowException() throws f {
        f fVar = this.exception;
        if (fVar != null) {
            throw fVar;
        }
    }

    /* JADX WARN: Incorrect types in method signature: (TI;)V */
    private void releaseInputBufferInternal(g gVar) {
        gVar.f();
        g[] gVarArr = this.availableInputBuffers;
        int i10 = this.availableInputBufferCount;
        this.availableInputBufferCount = i10 + 1;
        gVarArr[i10] = gVar;
    }

    /* JADX WARN: Incorrect types in method signature: (TO;)V */
    private void releaseOutputBufferInternal(i iVar) {
        iVar.f();
        i[] iVarArr = this.availableOutputBuffers;
        int i10 = this.availableOutputBufferCount;
        this.availableOutputBufferCount = i10 + 1;
        iVarArr[i10] = iVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void run() {
        do {
            try {
            } catch (InterruptedException e10) {
                throw new IllegalStateException(e10);
            }
        } while (decode());
    }

    /* JADX WARN: Incorrect return type in method signature: ()TI; */
    public abstract g createInputBuffer();

    /* JADX WARN: Incorrect return type in method signature: ()TO; */
    public abstract i createOutputBuffer();

    /* JADX WARN: Incorrect return type in method signature: (Ljava/lang/Throwable;)TE; */
    public abstract f createUnexpectedDecodeException(Throwable th2);

    /* JADX WARN: Incorrect return type in method signature: (TI;TO;Z)TE; */
    public abstract f decode(g gVar, i iVar, boolean z10);

    /* JADX WARN: Incorrect return type in method signature: ()TI;^TE; */
    @Override // f5.d
    public final g dequeueInputBuffer() throws f {
        g gVar;
        synchronized (this.lock) {
            maybeThrowException();
            d7.a.d(this.dequeuedInputBuffer == null);
            int i10 = this.availableInputBufferCount;
            if (i10 == 0) {
                gVar = null;
            } else {
                g[] gVarArr = this.availableInputBuffers;
                int i11 = i10 - 1;
                this.availableInputBufferCount = i11;
                gVar = gVarArr[i11];
            }
            this.dequeuedInputBuffer = gVar;
        }
        return gVar;
    }

    /* JADX WARN: Incorrect return type in method signature: ()TO;^TE; */
    @Override // f5.d
    public final i dequeueOutputBuffer() throws f {
        synchronized (this.lock) {
            try {
                maybeThrowException();
                if (this.queuedOutputBuffers.isEmpty()) {
                    return null;
                }
                return (i) this.queuedOutputBuffers.removeFirst();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // f5.d
    public final void flush() {
        synchronized (this.lock) {
            try {
                this.flushed = true;
                this.skippedOutputBufferCount = 0;
                g gVar = this.dequeuedInputBuffer;
                if (gVar != null) {
                    releaseInputBufferInternal(gVar);
                    this.dequeuedInputBuffer = null;
                }
                while (!this.queuedInputBuffers.isEmpty()) {
                    releaseInputBufferInternal((g) this.queuedInputBuffers.removeFirst());
                }
                while (!this.queuedOutputBuffers.isEmpty()) {
                    ((i) this.queuedOutputBuffers.removeFirst()).h();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX WARN: Incorrect types in method signature: (TI;)V^TE; */
    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @Override // f5.d
    public final void queueInputBuffer(g gVar) throws f {
        synchronized (this.lock) {
            maybeThrowException();
            d7.a.b(gVar == this.dequeuedInputBuffer);
            this.queuedInputBuffers.addLast((I) gVar);
            maybeNotifyDecodeLoop();
            this.dequeuedInputBuffer = null;
        }
    }

    @Override // f5.d
    public void release() {
        synchronized (this.lock) {
            this.released = true;
            this.lock.notify();
        }
        try {
            this.decodeThread.join();
        } catch (InterruptedException unused) {
            Thread.currentThread().interrupt();
        }
    }

    /* JADX WARN: Incorrect types in method signature: (TO;)V */
    public void releaseOutputBuffer(i iVar) {
        synchronized (this.lock) {
            releaseOutputBufferInternal(iVar);
            maybeNotifyDecodeLoop();
        }
    }

    public final void setInitialInputBufferSize(int i10) {
        d7.a.d(this.availableInputBufferCount == this.availableInputBuffers.length);
        for (g gVar : this.availableInputBuffers) {
            gVar.i(i10);
        }
    }
}
