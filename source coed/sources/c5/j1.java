package c5;

import com.google.android.exoplayer2.Format;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public interface j1 extends h1.b {

    public interface a {
        void a();

        void b(long j);
    }

    void disable();

    void enable(l1 l1Var, Format[] formatArr, g6.a0 a0Var, long j, boolean z10, boolean z11, long j10, long j11) throws m;

    k1 getCapabilities();

    d7.r getMediaClock();

    String getName();

    long getReadingPositionUs();

    int getState();

    g6.a0 getStream();

    int getTrackType();

    boolean hasReadStreamToEnd();

    boolean isCurrentStreamFinal();

    boolean isEnded();

    boolean isReady();

    void maybeThrowStreamError() throws IOException;

    void render(long j, long j10) throws m;

    void replaceStream(Format[] formatArr, g6.a0 a0Var, long j, long j10) throws m;

    void reset();

    void resetPosition(long j) throws m;

    void setCurrentStreamFinal();

    void setIndex(int i10);

    void setPlaybackSpeed(float f10, float f11) throws m;

    void start() throws m;

    void stop();
}
