package com.google.android.exoplayer2;

import c5.j1;
import c5.k1;
import c5.l1;
import c5.m;
import c5.p0;
import d7.r;
import f5.g;
import g6.a0;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public abstract class a implements j1, k1 {
    private l1 configuration;
    private int index;
    private long lastResetPositionUs;
    private int state;
    private a0 stream;
    private Format[] streamFormats;
    private boolean streamIsFinal;
    private long streamOffsetUs;
    private boolean throwRendererExceptionIsExecuting;
    private final int trackType;
    private final p0 formatHolder = new p0();
    private long readingPositionUs = Long.MIN_VALUE;

    public a(int i10) {
        this.trackType = i10;
    }

    public final m createRendererException(Throwable th2, Format format, int i10) {
        return createRendererException(th2, format, false, i10);
    }

    public final m createRendererException(Throwable th2, Format format, boolean z10, int i10) {
        int iSupportsFormat;
        if (format == null || this.throwRendererExceptionIsExecuting) {
            iSupportsFormat = 4;
        } else {
            this.throwRendererExceptionIsExecuting = true;
            try {
                iSupportsFormat = supportsFormat(format) & 7;
                this.throwRendererExceptionIsExecuting = false;
            } catch (m unused) {
                this.throwRendererExceptionIsExecuting = false;
                iSupportsFormat = 4;
            } catch (Throwable th3) {
                this.throwRendererExceptionIsExecuting = false;
                throw th3;
            }
        }
        return new m(1, th2, i10, getName(), getIndex(), format, format == null ? 4 : iSupportsFormat, z10);
    }

    @Override // c5.j1
    public final void disable() {
        d7.a.d(this.state == 1);
        p0 p0Var = this.formatHolder;
        p0Var.f5200a = null;
        p0Var.f5201b = null;
        this.state = 0;
        this.stream = null;
        this.streamFormats = null;
        this.streamIsFinal = false;
        onDisabled();
    }

    @Override // c5.j1
    public final void enable(l1 l1Var, Format[] formatArr, a0 a0Var, long j, boolean z10, boolean z11, long j10, long j11) throws m {
        d7.a.d(this.state == 0);
        this.configuration = l1Var;
        this.state = 1;
        this.lastResetPositionUs = j;
        onEnabled(z10, z11);
        replaceStream(formatArr, a0Var, j10, j11);
        onPositionReset(j, z10);
    }

    @Override // c5.j1
    public final k1 getCapabilities() {
        return this;
    }

    public final l1 getConfiguration() {
        l1 l1Var = this.configuration;
        l1Var.getClass();
        return l1Var;
    }

    public final p0 getFormatHolder() {
        p0 p0Var = this.formatHolder;
        p0Var.f5200a = null;
        p0Var.f5201b = null;
        return p0Var;
    }

    public final int getIndex() {
        return this.index;
    }

    public final long getLastResetPositionUs() {
        return this.lastResetPositionUs;
    }

    @Override // c5.j1
    public r getMediaClock() {
        return null;
    }

    @Override // c5.j1
    public final long getReadingPositionUs() {
        return this.readingPositionUs;
    }

    @Override // c5.j1
    public final int getState() {
        return this.state;
    }

    @Override // c5.j1
    public final a0 getStream() {
        return this.stream;
    }

    public final Format[] getStreamFormats() {
        Format[] formatArr = this.streamFormats;
        formatArr.getClass();
        return formatArr;
    }

    @Override // c5.j1, c5.k1
    public final int getTrackType() {
        return this.trackType;
    }

    @Override // c5.h1.b
    public void handleMessage(int i10, Object obj) throws m {
    }

    @Override // c5.j1
    public final boolean hasReadStreamToEnd() {
        return this.readingPositionUs == Long.MIN_VALUE;
    }

    @Override // c5.j1
    public final boolean isCurrentStreamFinal() {
        return this.streamIsFinal;
    }

    @Override // c5.j1
    public boolean isEnded() {
        return hasReadStreamToEnd();
    }

    public final boolean isSourceReady() {
        if (hasReadStreamToEnd()) {
            return this.streamIsFinal;
        }
        a0 a0Var = this.stream;
        a0Var.getClass();
        return a0Var.isReady();
    }

    @Override // c5.j1
    public final void maybeThrowStreamError() throws IOException {
        a0 a0Var = this.stream;
        a0Var.getClass();
        a0Var.a();
    }

    public void onDisabled() {
    }

    public void onEnabled(boolean z10, boolean z11) throws m {
    }

    public void onPositionReset(long j, boolean z10) throws m {
    }

    public void onReset() {
    }

    public void onStarted() throws m {
    }

    public void onStopped() {
    }

    public void onStreamChanged(Format[] formatArr, long j, long j10) throws m {
    }

    public final int readSource(p0 p0Var, g gVar, int i10) {
        a0 a0Var = this.stream;
        a0Var.getClass();
        int iB = a0Var.b(p0Var, gVar, i10);
        if (iB == -4) {
            if (gVar.g(4)) {
                this.readingPositionUs = Long.MIN_VALUE;
                return this.streamIsFinal ? -4 : -3;
            }
            long j = gVar.f22715e + this.streamOffsetUs;
            gVar.f22715e = j;
            this.readingPositionUs = Math.max(this.readingPositionUs, j);
            return iB;
        }
        if (iB == -5) {
            Format format = p0Var.f5201b;
            format.getClass();
            long j10 = format.f9429p;
            if (j10 != Long.MAX_VALUE) {
                Format.b bVarA = format.a();
                bVarA.f9452o = j10 + this.streamOffsetUs;
                p0Var.f5201b = new Format(bVarA);
            }
        }
        return iB;
    }

    @Override // c5.j1
    public final void replaceStream(Format[] formatArr, a0 a0Var, long j, long j10) throws m {
        d7.a.d(!this.streamIsFinal);
        this.stream = a0Var;
        if (this.readingPositionUs == Long.MIN_VALUE) {
            this.readingPositionUs = j;
        }
        this.streamFormats = formatArr;
        this.streamOffsetUs = j10;
        onStreamChanged(formatArr, j, j10);
    }

    @Override // c5.j1
    public final void reset() {
        d7.a.d(this.state == 0);
        p0 p0Var = this.formatHolder;
        p0Var.f5200a = null;
        p0Var.f5201b = null;
        onReset();
    }

    @Override // c5.j1
    public final void resetPosition(long j) throws m {
        this.streamIsFinal = false;
        this.lastResetPositionUs = j;
        this.readingPositionUs = j;
        onPositionReset(j, false);
    }

    @Override // c5.j1
    public final void setCurrentStreamFinal() {
        this.streamIsFinal = true;
    }

    @Override // c5.j1
    public final void setIndex(int i10) {
        this.index = i10;
    }

    @Override // c5.j1
    public /* synthetic */ void setPlaybackSpeed(float f10, float f11) {
    }

    public int skipSource(long j) {
        a0 a0Var = this.stream;
        a0Var.getClass();
        return a0Var.e(j - this.streamOffsetUs);
    }

    @Override // c5.j1
    public final void start() throws m {
        d7.a.d(this.state == 1);
        this.state = 2;
        onStarted();
    }

    @Override // c5.j1
    public final void stop() {
        d7.a.d(this.state == 2);
        this.state = 1;
        onStopped();
    }

    @Override // c5.k1
    public int supportsMixedMimeTypeAdaptation() throws m {
        return 0;
    }
}
