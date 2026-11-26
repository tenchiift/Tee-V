package e5;

import android.os.Handler;
import android.os.SystemClock;
import c5.f1;
import c5.p0;
import com.applovin.impl.la;
import com.applovin.impl.p9;
import com.applovin.impl.x9;
import com.google.android.exoplayer2.Format;
import com.huawei.hms.ads.br;
import d7.j0;
import f5.d;

/* JADX INFO: loaded from: classes.dex */
public abstract class s<T extends f5.d<f5.g, ? extends f5.k, ? extends f5.f>> extends com.google.android.exoplayer2.a implements d7.r {
    private static final int REINITIALIZATION_STATE_NONE = 0;
    private static final int REINITIALIZATION_STATE_SIGNAL_END_OF_STREAM = 1;
    private static final int REINITIALIZATION_STATE_WAIT_END_OF_STREAM = 2;
    private static final String TAG = "DecoderAudioRenderer";
    private boolean allowFirstBufferPositionDiscontinuity;
    private boolean allowPositionDiscontinuity;
    private final m audioSink;
    private boolean audioTrackNeedsConfigure;
    private long currentPositionUs;
    private T decoder;
    private f5.e decoderCounters;
    private com.google.android.exoplayer2.drm.c decoderDrmSession;
    private boolean decoderReceivedBuffers;
    private int decoderReinitializationState;
    private int encoderDelay;
    private int encoderPadding;
    private final l.a eventDispatcher;
    private boolean experimentalKeepAudioTrackOnSeek;
    private final f5.g flagsOnlyBuffer;
    private f5.g inputBuffer;
    private Format inputFormat;
    private boolean inputStreamEnded;
    private f5.k outputBuffer;
    private boolean outputStreamEnded;
    private com.google.android.exoplayer2.drm.c sourceDrmSession;

    public final class a implements m.c {
        public a() {
        }

        @Override // e5.m.c
        public final void a(boolean z10) {
            l.a aVar = s.this.eventDispatcher;
            Handler handler = aVar.f22214a;
            if (handler != null) {
                handler.post(new i(aVar, z10));
            }
        }

        @Override // e5.m.c
        public final /* synthetic */ void b(long j) {
        }

        @Override // e5.m.c
        public final void c(long j) {
            l.a aVar = s.this.eventDispatcher;
            Handler handler = aVar.f22214a;
            if (handler != null) {
                handler.post(new k(aVar, j));
            }
        }

        @Override // e5.m.c
        public final void d(Exception exc) {
            d7.p.c(s.TAG, "Audio sink error", exc);
            l.a aVar = s.this.eventDispatcher;
            Handler handler = aVar.f22214a;
            if (handler != null) {
                handler.post(new p9(6, aVar, exc));
            }
        }

        @Override // e5.m.c
        public final void e() {
            s.this.onPositionDiscontinuity();
        }

        @Override // e5.m.c
        public final void f(int i10, long j, long j10) {
            l.a aVar = s.this.eventDispatcher;
            Handler handler = aVar.f22214a;
            if (handler != null) {
                handler.post(new h(aVar, i10, j, j10));
            }
        }

        @Override // e5.m.c
        public final /* synthetic */ void g() {
        }
    }

    public s() {
        this((Handler) null, (l) null, new g[0]);
    }

    public s(Handler handler, l lVar, e eVar, g... gVarArr) {
        this(handler, lVar, new t(eVar, gVarArr));
    }

    public s(Handler handler, l lVar, m mVar) {
        super(1);
        this.eventDispatcher = new l.a(handler, lVar);
        this.audioSink = mVar;
        mVar.f(new a());
        this.flagsOnlyBuffer = new f5.g(0, 0);
        this.decoderReinitializationState = 0;
        this.audioTrackNeedsConfigure = true;
    }

    public s(Handler handler, l lVar, g... gVarArr) {
        this(handler, lVar, null, gVarArr);
    }

    /* JADX WARN: Code duplicated, block: B:12:0x002c  */
    /* JADX WARN: Code duplicated, block: B:14:0x0031  */
    /* JADX WARN: Code duplicated, block: B:16:0x003a  */
    /* JADX WARN: Code duplicated, block: B:22:0x0051  */
    /* JADX WARN: Code duplicated, block: B:24:0x0055  */
    /* JADX WARN: Code duplicated, block: B:27:0x0081  */
    private boolean drainOutputBuffer() throws m.a, m.b, f5.f, m.e, c5.m {
        m mVar;
        f5.k kVar;
        if (this.outputBuffer == null) {
            f5.k kVar2 = (f5.k) this.decoder.dequeueOutputBuffer();
            this.outputBuffer = kVar2;
            if (kVar2 != null) {
                if (kVar2.f22725c > 0) {
                    this.decoderCounters.getClass();
                    this.audioSink.m();
                }
                if (this.outputBuffer.g(4)) {
                    if (this.decoderReinitializationState == 2) {
                        releaseDecoder();
                        maybeInitDecoder();
                        this.audioTrackNeedsConfigure = true;
                        return false;
                    }
                    this.outputBuffer.h();
                    this.outputBuffer = null;
                    try {
                        processEndOfStream();
                        return false;
                    } catch (m.e e10) {
                        throw createRendererException(e10, e10.f22220b, e10.f22219a, br.f12688k);
                    }
                }
                if (this.audioTrackNeedsConfigure) {
                    Format.b bVarA = getOutputFormat(this.decoder).a();
                    bVarA.A = this.encoderDelay;
                    bVarA.B = this.encoderPadding;
                    this.audioSink.d(new Format(bVarA), null);
                    this.audioTrackNeedsConfigure = false;
                }
                mVar = this.audioSink;
                kVar = this.outputBuffer;
                if (mVar.g(kVar.f22728e, kVar.f22724b, 1)) {
                    this.decoderCounters.getClass();
                    this.outputBuffer.h();
                    this.outputBuffer = null;
                    return true;
                }
            }
        } else {
            if (this.outputBuffer.g(4)) {
                if (this.decoderReinitializationState == 2) {
                    releaseDecoder();
                    maybeInitDecoder();
                    this.audioTrackNeedsConfigure = true;
                    return false;
                }
                this.outputBuffer.h();
                this.outputBuffer = null;
                processEndOfStream();
                return false;
            }
            if (this.audioTrackNeedsConfigure) {
                Format.b bVarA2 = getOutputFormat(this.decoder).a();
                bVarA2.A = this.encoderDelay;
                bVarA2.B = this.encoderPadding;
                this.audioSink.d(new Format(bVarA2), null);
                this.audioTrackNeedsConfigure = false;
            }
            mVar = this.audioSink;
            kVar = this.outputBuffer;
            if (mVar.g(kVar.f22728e, kVar.f22724b, 1)) {
                this.decoderCounters.getClass();
                this.outputBuffer.h();
                this.outputBuffer = null;
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x001e  */
    /* JADX WARN: Code duplicated, block: B:16:0x0025  */
    /* JADX WARN: Code duplicated, block: B:18:0x0033  */
    /* JADX WARN: Code duplicated, block: B:20:0x0040  */
    /* JADX WARN: Code duplicated, block: B:22:0x0043  */
    /* JADX WARN: Code duplicated, block: B:25:0x0047  */
    /* JADX WARN: Code duplicated, block: B:27:0x004d  */
    /* JADX WARN: Code duplicated, block: B:29:0x0055  */
    /* JADX WARN: Code duplicated, block: B:31:0x0061  */
    /* JADX WARN: Code duplicated, block: B:33:0x007c  */
    private boolean feedInputBuffer() throws f5.f, c5.m {
        p0 formatHolder;
        int source;
        T t10 = this.decoder;
        if (t10 != null && this.decoderReinitializationState != 2 && !this.inputStreamEnded) {
            if (this.inputBuffer == null) {
                f5.g gVar = (f5.g) t10.dequeueInputBuffer();
                this.inputBuffer = gVar;
                if (gVar != null) {
                    if (this.decoderReinitializationState == 1) {
                        f5.g gVar2 = this.inputBuffer;
                        gVar2.f22699a = 4;
                        this.decoder.queueInputBuffer(gVar2);
                        this.inputBuffer = null;
                        this.decoderReinitializationState = 2;
                        return false;
                    }
                    formatHolder = getFormatHolder();
                    source = readSource(formatHolder, this.inputBuffer, 0);
                    if (source != -5) {
                        onInputFormatChanged(formatHolder);
                        return true;
                    }
                    if (source != -4) {
                        if (this.inputBuffer.g(4)) {
                            this.inputStreamEnded = true;
                            this.decoder.queueInputBuffer(this.inputBuffer);
                            this.inputBuffer = null;
                            return false;
                        }
                        this.inputBuffer.j();
                        onQueueInputBuffer(this.inputBuffer);
                        this.decoder.queueInputBuffer(this.inputBuffer);
                        this.decoderReceivedBuffers = true;
                        this.decoderCounters.getClass();
                        this.inputBuffer = null;
                        return true;
                    }
                    if (source != -3) {
                        throw new IllegalStateException();
                    }
                }
            } else {
                if (this.decoderReinitializationState == 1) {
                    f5.g gVar3 = this.inputBuffer;
                    gVar3.f22699a = 4;
                    this.decoder.queueInputBuffer(gVar3);
                    this.inputBuffer = null;
                    this.decoderReinitializationState = 2;
                    return false;
                }
                formatHolder = getFormatHolder();
                source = readSource(formatHolder, this.inputBuffer, 0);
                if (source != -5) {
                    onInputFormatChanged(formatHolder);
                    return true;
                }
                if (source != -4) {
                    if (this.inputBuffer.g(4)) {
                        this.inputStreamEnded = true;
                        this.decoder.queueInputBuffer(this.inputBuffer);
                        this.inputBuffer = null;
                        return false;
                    }
                    this.inputBuffer.j();
                    onQueueInputBuffer(this.inputBuffer);
                    this.decoder.queueInputBuffer(this.inputBuffer);
                    this.decoderReceivedBuffers = true;
                    this.decoderCounters.getClass();
                    this.inputBuffer = null;
                    return true;
                }
                if (source != -3) {
                    throw new IllegalStateException();
                }
            }
        }
        return false;
    }

    private void flushDecoder() throws c5.m {
        if (this.decoderReinitializationState != 0) {
            releaseDecoder();
            maybeInitDecoder();
            return;
        }
        this.inputBuffer = null;
        f5.k kVar = this.outputBuffer;
        if (kVar != null) {
            kVar.h();
            this.outputBuffer = null;
        }
        this.decoder.flush();
        this.decoderReceivedBuffers = false;
    }

    private void maybeInitDecoder() throws c5.m {
        h5.i iVarE;
        if (this.decoder != null) {
            return;
        }
        setDecoderDrmSession(this.sourceDrmSession);
        com.google.android.exoplayer2.drm.c cVar = this.decoderDrmSession;
        if (cVar != null) {
            iVarE = cVar.e();
            if (iVarE == null && this.decoderDrmSession.getError() == null) {
                return;
            }
        } else {
            iVarE = null;
        }
        try {
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            a4.c.c("createAudioDecoder");
            this.decoder = (T) createDecoder(this.inputFormat, iVarE);
            a4.c.h();
            long jElapsedRealtime2 = SystemClock.elapsedRealtime();
            l.a aVar = this.eventDispatcher;
            String name = this.decoder.getName();
            long j = jElapsedRealtime2 - jElapsedRealtime;
            Handler handler = aVar.f22214a;
            if (handler != null) {
                handler.post(new j(aVar, name, jElapsedRealtime2, j));
            }
            this.decoderCounters.getClass();
        } catch (f5.f e10) {
            d7.p.c(TAG, "Audio codec error", e10);
            l.a aVar2 = this.eventDispatcher;
            Handler handler2 = aVar2.f22214a;
            if (handler2 != null) {
                handler2.post(new x9(2, aVar2, e10));
            }
            throw createRendererException(e10, this.inputFormat, br.f12687i);
        } catch (OutOfMemoryError e11) {
            throw createRendererException(e11, this.inputFormat, br.f12687i);
        }
    }

    private void onInputFormatChanged(p0 p0Var) throws c5.m {
        Format format = p0Var.f5201b;
        format.getClass();
        setSourceDrmSession(p0Var.f5200a);
        Format format2 = this.inputFormat;
        this.inputFormat = format;
        this.encoderDelay = format.B;
        this.encoderPadding = format.C;
        T t10 = this.decoder;
        if (t10 == null) {
            maybeInitDecoder();
            l.a aVar = this.eventDispatcher;
            Format format3 = this.inputFormat;
            Handler handler = aVar.f22214a;
            if (handler != null) {
                handler.post(new la(aVar, format3, null, 2));
                return;
            }
            return;
        }
        f5.h hVar = this.sourceDrmSession != this.decoderDrmSession ? new f5.h(t10.getName(), format2, format, 0, 128) : canReuseDecoder(t10.getName(), format2, format);
        if (hVar.f22722d == 0) {
            if (this.decoderReceivedBuffers) {
                this.decoderReinitializationState = 1;
            } else {
                releaseDecoder();
                maybeInitDecoder();
                this.audioTrackNeedsConfigure = true;
            }
        }
        l.a aVar2 = this.eventDispatcher;
        Format format4 = this.inputFormat;
        Handler handler2 = aVar2.f22214a;
        if (handler2 != null) {
            handler2.post(new la(aVar2, format4, hVar, 2));
        }
    }

    private void processEndOfStream() throws m.e {
        this.outputStreamEnded = true;
        this.audioSink.k();
    }

    private void releaseDecoder() {
        this.inputBuffer = null;
        this.outputBuffer = null;
        this.decoderReinitializationState = 0;
        this.decoderReceivedBuffers = false;
        T t10 = this.decoder;
        if (t10 != null) {
            this.decoderCounters.getClass();
            t10.release();
            l.a aVar = this.eventDispatcher;
            String name = this.decoder.getName();
            Handler handler = aVar.f22214a;
            if (handler != null) {
                handler.post(new cb.e(2, aVar, name));
            }
            this.decoder = null;
        }
        setDecoderDrmSession(null);
    }

    private void setDecoderDrmSession(com.google.android.exoplayer2.drm.c cVar) {
        androidx.appcompat.widget.x.h(this.decoderDrmSession, cVar);
        this.decoderDrmSession = cVar;
    }

    private void setSourceDrmSession(com.google.android.exoplayer2.drm.c cVar) {
        androidx.appcompat.widget.x.h(this.sourceDrmSession, cVar);
        this.sourceDrmSession = cVar;
    }

    private void updateCurrentPosition() {
        long jL = this.audioSink.l(isEnded());
        if (jL != Long.MIN_VALUE) {
            if (!this.allowPositionDiscontinuity) {
                jL = Math.max(this.currentPositionUs, jL);
            }
            this.currentPositionUs = jL;
            this.allowPositionDiscontinuity = false;
        }
    }

    public f5.h canReuseDecoder(String str, Format format, Format format2) {
        return new f5.h(str, format, format2, 0, 1);
    }

    public abstract T createDecoder(Format format, h5.i iVar) throws f5.f;

    public void experimentalSetEnableKeepAudioTrackOnSeek(boolean z10) {
        this.experimentalKeepAudioTrackOnSeek = z10;
    }

    @Override // com.google.android.exoplayer2.a, c5.j1
    public d7.r getMediaClock() {
        return this;
    }

    public abstract Format getOutputFormat(T t10);

    @Override // d7.r
    public f1 getPlaybackParameters() {
        return this.audioSink.getPlaybackParameters();
    }

    @Override // d7.r
    public long getPositionUs() {
        if (getState() == 2) {
            updateCurrentPosition();
        }
        return this.currentPositionUs;
    }

    public final int getSinkFormatSupport(Format format) {
        return this.audioSink.h(format);
    }

    @Override // com.google.android.exoplayer2.a, c5.h1.b
    public void handleMessage(int i10, Object obj) throws c5.m {
        if (i10 == 2) {
            this.audioSink.n(((Float) obj).floatValue());
            return;
        }
        if (i10 == 3) {
            this.audioSink.i((d) obj);
            return;
        }
        if (i10 == 5) {
            this.audioSink.b((p) obj);
        } else if (i10 == 101) {
            this.audioSink.p(((Boolean) obj).booleanValue());
        } else if (i10 != 102) {
            super.handleMessage(i10, obj);
        } else {
            this.audioSink.c(((Integer) obj).intValue());
        }
    }

    @Override // com.google.android.exoplayer2.a, c5.j1
    public boolean isEnded() {
        return this.outputStreamEnded && this.audioSink.isEnded();
    }

    @Override // c5.j1
    public boolean isReady() {
        if (this.audioSink.a()) {
            return true;
        }
        if (this.inputFormat != null) {
            return isSourceReady() || this.outputBuffer != null;
        }
        return false;
    }

    @Override // com.google.android.exoplayer2.a
    public void onDisabled() {
        this.inputFormat = null;
        this.audioTrackNeedsConfigure = true;
        try {
            setSourceDrmSession(null);
            releaseDecoder();
            this.audioSink.reset();
        } finally {
            this.eventDispatcher.a(this.decoderCounters);
        }
    }

    @Override // com.google.android.exoplayer2.a
    public void onEnabled(boolean z10, boolean z11) throws c5.m {
        f5.e eVar = new f5.e();
        this.decoderCounters = eVar;
        l.a aVar = this.eventDispatcher;
        Handler handler = aVar.f22214a;
        if (handler != null) {
            handler.post(new androidx.appcompat.app.l(4, aVar, eVar));
        }
        if (getConfiguration().f5091a) {
            this.audioSink.o();
        } else {
            this.audioSink.e();
        }
    }

    public void onPositionDiscontinuity() {
        this.allowPositionDiscontinuity = true;
    }

    @Override // com.google.android.exoplayer2.a
    public void onPositionReset(long j, boolean z10) throws c5.m {
        if (this.experimentalKeepAudioTrackOnSeek) {
            this.audioSink.j();
        } else {
            this.audioSink.flush();
        }
        this.currentPositionUs = j;
        this.allowFirstBufferPositionDiscontinuity = true;
        this.allowPositionDiscontinuity = true;
        this.inputStreamEnded = false;
        this.outputStreamEnded = false;
        if (this.decoder != null) {
            flushDecoder();
        }
    }

    public void onQueueInputBuffer(f5.g gVar) {
        if (!this.allowFirstBufferPositionDiscontinuity || gVar.g(Integer.MIN_VALUE)) {
            return;
        }
        if (Math.abs(gVar.f22715e - this.currentPositionUs) > 500000) {
            this.currentPositionUs = gVar.f22715e;
        }
        this.allowFirstBufferPositionDiscontinuity = false;
    }

    @Override // com.google.android.exoplayer2.a
    public void onStarted() {
        this.audioSink.play();
    }

    @Override // com.google.android.exoplayer2.a
    public void onStopped() {
        updateCurrentPosition();
        this.audioSink.pause();
    }

    @Override // c5.j1
    public void render(long j, long j10) throws c5.m {
        if (this.outputStreamEnded) {
            try {
                this.audioSink.k();
                return;
            } catch (m.e e10) {
                throw createRendererException(e10, e10.f22220b, e10.f22219a, br.f12688k);
            }
        }
        if (this.inputFormat == null) {
            p0 formatHolder = getFormatHolder();
            this.flagsOnlyBuffer.f();
            int source = readSource(formatHolder, this.flagsOnlyBuffer, 2);
            if (source != -5) {
                if (source == -4) {
                    d7.a.d(this.flagsOnlyBuffer.g(4));
                    this.inputStreamEnded = true;
                    try {
                        processEndOfStream();
                        return;
                    } catch (m.e e11) {
                        throw createRendererException(e11, null, br.f12688k);
                    }
                }
                return;
            }
            onInputFormatChanged(formatHolder);
        }
        maybeInitDecoder();
        if (this.decoder != null) {
            try {
                a4.c.c("drainAndFeed");
                while (drainOutputBuffer()) {
                }
                while (feedInputBuffer()) {
                }
                a4.c.h();
                synchronized (this.decoderCounters) {
                }
            } catch (m.a e12) {
                throw createRendererException(e12, e12.f22216a, br.j);
            } catch (m.b e13) {
                throw createRendererException(e13, e13.f22218b, e13.f22217a, br.j);
            } catch (m.e e14) {
                throw createRendererException(e14, e14.f22220b, e14.f22219a, br.f12688k);
            } catch (f5.f e15) {
                d7.p.c(TAG, "Audio codec error", e15);
                l.a aVar = this.eventDispatcher;
                Handler handler = aVar.f22214a;
                if (handler != null) {
                    handler.post(new x9(2, aVar, e15));
                }
                throw createRendererException(e15, this.inputFormat, 4003);
            }
        }
    }

    @Override // d7.r
    public void setPlaybackParameters(f1 f1Var) {
        this.audioSink.setPlaybackParameters(f1Var);
    }

    public final boolean sinkSupportsFormat(Format format) {
        return this.audioSink.supportsFormat(format);
    }

    @Override // c5.k1
    public final int supportsFormat(Format format) {
        if (!d7.s.j(format.f9425l)) {
            return 0;
        }
        int iSupportsFormatInternal = supportsFormatInternal(format);
        if (iSupportsFormatInternal <= 2) {
            return iSupportsFormatInternal;
        }
        return iSupportsFormatInternal | 8 | (j0.f21513a >= 21 ? 32 : 0);
    }

    public abstract int supportsFormatInternal(Format format);
}
