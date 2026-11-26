package okhttp3;

import androidx.appcompat.view.menu.r;
import java.io.Closeable;
import java.io.IOException;
import java.net.ProtocolException;
import java.nio.charset.Charset;
import java.util.concurrent.TimeUnit;
import kotlin.jvm.internal.l;
import okhttp3.internal.http1.HeadersReader;
import vd.c0;
import vd.d0;
import vd.e;
import vd.g;
import vd.h;
import vd.i0;
import vd.j0;
import vd.x;
import xc.a;

/* JADX INFO: loaded from: classes3.dex */
public final class MultipartReader implements Closeable {
    public static final Companion Companion = new Companion(null);
    private static final x afterBoundaryOptions;
    private final String boundary;
    private boolean closed;
    private final h crlfDashDashBoundary;
    private PartSource currentPart;
    private final h dashDashBoundary;
    private boolean noMoreParts;
    private int partCount;
    private final g source;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.g gVar) {
            this();
        }

        public final x getAfterBoundaryOptions() {
            return MultipartReader.afterBoundaryOptions;
        }
    }

    public static final class Part implements Closeable {
        private final g body;
        private final Headers headers;

        public Part(Headers headers, g gVar) {
            this.headers = headers;
            this.body = gVar;
        }

        public final g body() {
            return this.body;
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            this.body.close();
        }

        public final Headers headers() {
            return this.headers;
        }
    }

    public final class PartSource implements i0 {
        private final j0 timeout = new j0();

        public PartSource() {
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public void close() {
            if (l.a(MultipartReader.this.currentPart, this)) {
                MultipartReader.this.currentPart = null;
            }
        }

        @Override // vd.i0
        public long read(e eVar, long j) {
            if (j < 0) {
                throw new IllegalArgumentException(r.g(j, "byteCount < 0: ").toString());
            }
            if (!l.a(MultipartReader.this.currentPart, this)) {
                throw new IllegalStateException("closed");
            }
            j0 j0VarTimeout = MultipartReader.this.source.timeout();
            j0 j0Var = this.timeout;
            MultipartReader multipartReader = MultipartReader.this;
            long jTimeoutNanos = j0VarTimeout.timeoutNanos();
            j0.b bVar = j0.Companion;
            long jTimeoutNanos2 = j0Var.timeoutNanos();
            long jTimeoutNanos3 = j0VarTimeout.timeoutNanos();
            bVar.getClass();
            if (jTimeoutNanos2 == 0 || (jTimeoutNanos3 != 0 && jTimeoutNanos2 >= jTimeoutNanos3)) {
                jTimeoutNanos2 = jTimeoutNanos3;
            }
            j0VarTimeout.timeout(jTimeoutNanos2, TimeUnit.NANOSECONDS);
            if (!j0VarTimeout.hasDeadline()) {
                if (j0Var.hasDeadline()) {
                    j0VarTimeout.deadlineNanoTime(j0Var.deadlineNanoTime());
                }
                try {
                    long jCurrentPartBytesRemaining = multipartReader.currentPartBytesRemaining(j);
                    return jCurrentPartBytesRemaining == 0 ? -1L : multipartReader.source.read(eVar, jCurrentPartBytesRemaining);
                } finally {
                    j0VarTimeout.timeout(jTimeoutNanos, TimeUnit.NANOSECONDS);
                    if (j0Var.hasDeadline()) {
                        j0VarTimeout.clearDeadline();
                    }
                }
            }
            long jDeadlineNanoTime = j0VarTimeout.deadlineNanoTime();
            if (j0Var.hasDeadline()) {
                j0VarTimeout.deadlineNanoTime(Math.min(j0VarTimeout.deadlineNanoTime(), j0Var.deadlineNanoTime()));
            }
            try {
                long jCurrentPartBytesRemaining2 = multipartReader.currentPartBytesRemaining(j);
                return jCurrentPartBytesRemaining2 == 0 ? -1L : multipartReader.source.read(eVar, jCurrentPartBytesRemaining2);
            } finally {
                j0VarTimeout.timeout(jTimeoutNanos, TimeUnit.NANOSECONDS);
                if (j0Var.hasDeadline()) {
                    j0VarTimeout.deadlineNanoTime(jDeadlineNanoTime);
                }
            }
        }

        @Override // vd.i0
        public j0 timeout() {
            return this.timeout;
        }
    }

    static {
        Charset charset = a.f36811b;
        h hVar = new h("\r\n".getBytes(charset));
        hVar.f35417c = "\r\n";
        h hVar2 = new h("--".getBytes(charset));
        hVar2.f35417c = "--";
        h hVar3 = new h(" ".getBytes(charset));
        hVar3.f35417c = " ";
        h hVar4 = new h("\t".getBytes(charset));
        hVar4.f35417c = "\t";
        afterBoundaryOptions = x.a.b(hVar, hVar2, hVar3, hVar4);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public MultipartReader(ResponseBody responseBody) throws IOException {
        String strParameter;
        g gVarSource = responseBody.source();
        MediaType mediaTypeContentType = responseBody.contentType();
        if (mediaTypeContentType == null || (strParameter = mediaTypeContentType.parameter("boundary")) == null) {
            throw new ProtocolException("expected the Content-Type to have a boundary parameter");
        }
        this(gVarSource, strParameter);
    }

    public MultipartReader(g gVar, String str) throws IOException {
        this.source = gVar;
        this.boundary = str;
        e eVar = new e();
        eVar.D(0, 2, "--");
        eVar.F(str);
        this.dashDashBoundary = eVar.readByteString(eVar.f35400b);
        e eVar2 = new e();
        eVar2.D(0, 4, "\r\n--");
        eVar2.D(0, str.length(), str);
        this.crlfDashDashBoundary = eVar2.readByteString(eVar2.f35400b);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:44:0x0106  */
    /* JADX WARN: Code duplicated, block: B:46:0x011d  */
    public final long currentPartBytesRemaining(long j) throws IOException {
        long j10;
        long j11;
        long j12;
        long j13;
        long j14;
        this.source.require(this.crlfDashDashBoundary.p());
        e buffer = this.source.getBuffer();
        h hVar = this.crlfDashDashBoundary;
        buffer.getClass();
        if (hVar.p() <= 0) {
            throw new IllegalArgumentException("bytes is empty");
        }
        d0 d0Var = buffer.f35399a;
        if (d0Var != null) {
            long j15 = buffer.f35400b;
            long j16 = 0;
            if (j15 < 0) {
                while (j15 > 0) {
                    d0Var = d0Var.f35398g;
                    j15 -= (long) (d0Var.f35394c - d0Var.f35393b);
                }
                j10 = 1;
                byte[] bArrU = hVar.u();
                byte b10 = bArrU[0];
                int iP = hVar.p();
                j11 = -1;
                long j17 = (buffer.f35400b - ((long) iP)) + 1;
                while (true) {
                    if (j15 < j17) {
                        byte[] bArr = d0Var.f35392a;
                        j12 = j15;
                        int iMin = (int) Math.min(d0Var.f35394c, (((long) d0Var.f35393b) + j17) - j12);
                        int i10 = (int) ((((long) d0Var.f35393b) + j16) - j12);
                        while (true) {
                            if (i10 >= iMin) {
                                j16 = j12 + ((long) (d0Var.f35394c - d0Var.f35393b));
                                d0Var = d0Var.f35397f;
                                j15 = j16;
                            } else if (bArr[i10] == b10 && wd.a.a(d0Var, i10 + 1, bArrU, iP)) {
                                j13 = i10 - d0Var.f35393b;
                                j14 = j13 + j12;
                            } else {
                                i10++;
                            }
                        }
                    }
                }
            } else {
                j10 = 1;
                j11 = -1;
                long j18 = 0;
                while (true) {
                    long j19 = ((long) (d0Var.f35394c - d0Var.f35393b)) + j18;
                    if (j19 > 0) {
                        break;
                    }
                    d0Var = d0Var.f35397f;
                    j18 = j19;
                }
                byte[] bArrU2 = hVar.u();
                byte b11 = bArrU2[0];
                int iP2 = hVar.p();
                long j20 = (buffer.f35400b - ((long) iP2)) + 1;
                while (true) {
                    if (j18 < j20) {
                        byte[] bArr2 = d0Var.f35392a;
                        j12 = j18;
                        int iMin2 = (int) Math.min(d0Var.f35394c, (((long) d0Var.f35393b) + j20) - j12);
                        int i11 = (int) ((((long) d0Var.f35393b) + j16) - j12);
                        while (true) {
                            if (i11 >= iMin2) {
                                j16 = j12 + ((long) (d0Var.f35394c - d0Var.f35393b));
                                d0Var = d0Var.f35397f;
                                j18 = j16;
                            } else if (bArr2[i11] == b11 && wd.a.a(d0Var, i11 + 1, bArrU2, iP2)) {
                                j13 = i11 - d0Var.f35393b;
                                j14 = j13 + j12;
                            } else {
                                i11++;
                            }
                        }
                    }
                }
            }
            return j14 == j11 ? Math.min(j, (this.source.getBuffer().f35400b - ((long) this.crlfDashDashBoundary.p())) + j10) : Math.min(j, j14);
        }
        j10 = 1;
        j11 = -1;
        j14 = j11;
        if (j14 == j11) {
        }
    }

    public final String boundary() {
        return this.boundary;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        if (this.closed) {
            return;
        }
        this.closed = true;
        this.currentPart = null;
        this.source.close();
    }

    public final Part nextPart() throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        if (this.noMoreParts) {
            return null;
        }
        if (this.partCount == 0 && this.source.M(0L, this.dashDashBoundary)) {
            this.source.skip(this.dashDashBoundary.p());
        } else {
            while (true) {
                long jCurrentPartBytesRemaining = currentPartBytesRemaining(8192L);
                if (jCurrentPartBytesRemaining == 0) {
                    break;
                }
                this.source.skip(jCurrentPartBytesRemaining);
            }
            this.source.skip(this.crlfDashDashBoundary.p());
        }
        boolean z10 = false;
        while (true) {
            int iZ = this.source.z(afterBoundaryOptions);
            if (iZ == -1) {
                throw new ProtocolException("unexpected characters after boundary");
            }
            if (iZ == 0) {
                this.partCount++;
                Headers headers = new HeadersReader(this.source).readHeaders();
                PartSource partSource = new PartSource();
                this.currentPart = partSource;
                return new Part(headers, new c0(partSource));
            }
            if (iZ == 1) {
                if (z10) {
                    throw new ProtocolException("unexpected characters after boundary");
                }
                if (this.partCount == 0) {
                    throw new ProtocolException("expected at least 1 part");
                }
                this.noMoreParts = true;
                return null;
            }
            if (iZ == 2 || iZ == 3) {
                z10 = true;
            }
        }
    }
}
