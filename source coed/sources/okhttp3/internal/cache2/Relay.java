package okhttp3.internal.cache2;

import cc.r;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import kotlin.jvm.internal.g;
import okhttp3.internal.Util;
import vd.e;
import vd.h;
import vd.i0;
import vd.j0;
import xc.a;

/* JADX INFO: loaded from: classes3.dex */
public final class Relay {
    public static final Companion Companion = new Companion(null);
    private static final long FILE_HEADER_SIZE = 32;
    public static final h PREFIX_CLEAN;
    public static final h PREFIX_DIRTY;
    private static final int SOURCE_FILE = 2;
    private static final int SOURCE_UPSTREAM = 1;
    private final e buffer;
    private final long bufferMaxSize;
    private boolean complete;
    private RandomAccessFile file;
    private final h metadata;
    private int sourceCount;
    private i0 upstream;
    private final e upstreamBuffer;
    private long upstreamPos;
    private Thread upstreamReader;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }

        public final Relay edit(File file, i0 i0Var, h hVar, long j) throws IOException {
            RandomAccessFile randomAccessFile = new RandomAccessFile(file, "rw");
            Relay relay = new Relay(randomAccessFile, i0Var, 0L, hVar, j, null);
            randomAccessFile.setLength(0L);
            relay.writeHeader(Relay.PREFIX_DIRTY, -1L, -1L);
            return relay;
        }

        public final Relay read(File file) throws IOException {
            RandomAccessFile randomAccessFile = new RandomAccessFile(file, "rw");
            FileOperator fileOperator = new FileOperator(randomAccessFile.getChannel());
            e eVar = new e();
            fileOperator.read(0L, eVar, Relay.FILE_HEADER_SIZE);
            h hVar = Relay.PREFIX_CLEAN;
            if (!eVar.readByteString(hVar.p()).equals(hVar)) {
                throw new IOException("unreadable cache file");
            }
            long j = eVar.readLong();
            long j10 = eVar.readLong();
            e eVar2 = new e();
            fileOperator.read(Relay.FILE_HEADER_SIZE + j, eVar2, j10);
            return new Relay(randomAccessFile, null, j, eVar2.readByteString(eVar2.f35400b), 0L, null);
        }
    }

    public final class RelaySource implements i0 {
        private FileOperator fileOperator;
        private long sourcePos;
        private final j0 timeout = new j0();

        public RelaySource() {
            this.fileOperator = new FileOperator(Relay.this.getFile().getChannel());
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            if (this.fileOperator == null) {
                return;
            }
            RandomAccessFile randomAccessFile = null;
            this.fileOperator = null;
            Relay relay = Relay.this;
            synchronized (relay) {
                try {
                    relay.setSourceCount(relay.getSourceCount() - 1);
                    if (relay.getSourceCount() == 0) {
                        RandomAccessFile file = relay.getFile();
                        relay.setFile(null);
                        randomAccessFile = file;
                    }
                    r rVar = r.f5602a;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            if (randomAccessFile != null) {
                Util.closeQuietly(randomAccessFile);
            }
        }

        @Override // vd.i0
        public long read(e eVar, long j) throws IOException {
            char c10;
            if (this.fileOperator == null) {
                throw new IllegalStateException("Check failed.");
            }
            Relay relay = Relay.this;
            synchronized (relay) {
                while (true) {
                    try {
                        if (this.sourcePos != relay.getUpstreamPos()) {
                            long upstreamPos = relay.getUpstreamPos() - relay.getBuffer().f35400b;
                            if (this.sourcePos < upstreamPos) {
                                c10 = 2;
                                break;
                            }
                            long jMin = Math.min(j, relay.getUpstreamPos() - this.sourcePos);
                            relay.getBuffer().h(this.sourcePos - upstreamPos, eVar, jMin);
                            this.sourcePos += jMin;
                            return jMin;
                        }
                        if (!relay.getComplete()) {
                            if (relay.getUpstreamReader() == null) {
                                relay.setUpstreamReader(Thread.currentThread());
                                c10 = 1;
                                break;
                            }
                            this.timeout.waitUntilNotified(relay);
                        } else {
                            return -1L;
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
                if (c10 == 2) {
                    long jMin2 = Math.min(j, Relay.this.getUpstreamPos() - this.sourcePos);
                    this.fileOperator.read(this.sourcePos + Relay.FILE_HEADER_SIZE, eVar, jMin2);
                    this.sourcePos += jMin2;
                    return jMin2;
                }
                try {
                    long j10 = Relay.this.getUpstream().read(Relay.this.getUpstreamBuffer(), Relay.this.getBufferMaxSize());
                    if (j10 == -1) {
                        Relay relay2 = Relay.this;
                        relay2.commit(relay2.getUpstreamPos());
                        Relay relay3 = Relay.this;
                        synchronized (relay3) {
                            relay3.setUpstreamReader(null);
                            relay3.notifyAll();
                            r rVar = r.f5602a;
                        }
                        return -1L;
                    }
                    long jMin3 = Math.min(j10, j);
                    Relay.this.getUpstreamBuffer().h(0L, eVar, jMin3);
                    this.sourcePos += jMin3;
                    this.fileOperator.write(Relay.this.getUpstreamPos() + Relay.FILE_HEADER_SIZE, Relay.this.getUpstreamBuffer().clone(), j10);
                    Relay relay4 = Relay.this;
                    synchronized (relay4) {
                        try {
                            relay4.getBuffer().write(relay4.getUpstreamBuffer(), j10);
                            if (relay4.getBuffer().f35400b > relay4.getBufferMaxSize()) {
                                relay4.getBuffer().skip(relay4.getBuffer().f35400b - relay4.getBufferMaxSize());
                            }
                            relay4.setUpstreamPos(relay4.getUpstreamPos() + j10);
                            r rVar2 = r.f5602a;
                        } catch (Throwable th3) {
                            throw th3;
                        }
                    }
                    Relay relay5 = Relay.this;
                    synchronized (relay5) {
                        relay5.setUpstreamReader(null);
                        relay5.notifyAll();
                    }
                    return jMin3;
                } catch (Throwable th4) {
                    Relay relay6 = Relay.this;
                    synchronized (relay6) {
                        relay6.setUpstreamReader(null);
                        relay6.notifyAll();
                        r rVar3 = r.f5602a;
                        throw th4;
                    }
                }
            }
        }

        @Override // vd.i0
        public j0 timeout() {
            return this.timeout;
        }
    }

    static {
        h hVar = new h("OkHttp cache v1\n".getBytes(a.f36811b));
        hVar.f35417c = "OkHttp cache v1\n";
        PREFIX_CLEAN = hVar;
        h hVar2 = new h("OkHttp DIRTY :(\n".getBytes(a.f36811b));
        hVar2.f35417c = "OkHttp DIRTY :(\n";
        PREFIX_DIRTY = hVar2;
    }

    private Relay(RandomAccessFile randomAccessFile, i0 i0Var, long j, h hVar, long j10) {
        this.file = randomAccessFile;
        this.upstream = i0Var;
        this.upstreamPos = j;
        this.metadata = hVar;
        this.bufferMaxSize = j10;
        this.upstreamBuffer = new e();
        this.complete = this.upstream == null;
        this.buffer = new e();
    }

    public /* synthetic */ Relay(RandomAccessFile randomAccessFile, i0 i0Var, long j, h hVar, long j10, g gVar) {
        this(randomAccessFile, i0Var, j, hVar, j10);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void writeHeader(h hVar, long j, long j10) throws IOException {
        e eVar = new e();
        eVar.q(hVar);
        eVar.w(j);
        eVar.w(j10);
        if (eVar.f35400b != FILE_HEADER_SIZE) {
            throw new IllegalArgumentException("Failed requirement.");
        }
        new FileOperator(this.file.getChannel()).write(0L, eVar, FILE_HEADER_SIZE);
    }

    private final void writeMetadata(long j) throws IOException {
        e eVar = new e();
        eVar.q(this.metadata);
        new FileOperator(this.file.getChannel()).write(FILE_HEADER_SIZE + j, eVar, this.metadata.p());
    }

    public final void commit(long j) throws IOException {
        writeMetadata(j);
        this.file.getChannel().force(false);
        writeHeader(PREFIX_CLEAN, j, this.metadata.p());
        this.file.getChannel().force(false);
        synchronized (this) {
            this.complete = true;
            r rVar = r.f5602a;
        }
        i0 i0Var = this.upstream;
        if (i0Var != null) {
            Util.closeQuietly(i0Var);
        }
        this.upstream = null;
    }

    public final e getBuffer() {
        return this.buffer;
    }

    public final long getBufferMaxSize() {
        return this.bufferMaxSize;
    }

    public final boolean getComplete() {
        return this.complete;
    }

    public final RandomAccessFile getFile() {
        return this.file;
    }

    public final int getSourceCount() {
        return this.sourceCount;
    }

    public final i0 getUpstream() {
        return this.upstream;
    }

    public final e getUpstreamBuffer() {
        return this.upstreamBuffer;
    }

    public final long getUpstreamPos() {
        return this.upstreamPos;
    }

    public final Thread getUpstreamReader() {
        return this.upstreamReader;
    }

    public final boolean isClosed() {
        return this.file == null;
    }

    public final h metadata() {
        return this.metadata;
    }

    public final i0 newSource() {
        synchronized (this) {
            if (this.file == null) {
                return null;
            }
            this.sourceCount++;
            return new RelaySource();
        }
    }

    public final void setComplete(boolean z10) {
        this.complete = z10;
    }

    public final void setFile(RandomAccessFile randomAccessFile) {
        this.file = randomAccessFile;
    }

    public final void setSourceCount(int i10) {
        this.sourceCount = i10;
    }

    public final void setUpstream(i0 i0Var) {
        this.upstream = i0Var;
    }

    public final void setUpstreamPos(long j) {
        this.upstreamPos = j;
    }

    public final void setUpstreamReader(Thread thread) {
        this.upstreamReader = thread;
    }
}
