package x5;

import android.media.MediaCodec;
import android.media.MediaFormat;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.view.Surface;
import c5.m;
import d7.j0;
import java.io.IOException;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public final class k implements c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final MediaCodec f36785a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ByteBuffer[] f36786b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ByteBuffer[] f36787c;

    public static class a implements c.b {
        public static MediaCodec a(c.a aVar) throws IOException {
            aVar.f36713a.getClass();
            String str = aVar.f36713a.f36719a;
            a4.c.c("createCodec:" + str);
            MediaCodec mediaCodecCreateByCodecName = MediaCodec.createByCodecName(str);
            a4.c.h();
            return mediaCodecCreateByCodecName;
        }
    }

    public k(MediaCodec mediaCodec) {
        this.f36785a = mediaCodec;
        if (j0.f21513a < 21) {
            this.f36786b = mediaCodec.getInputBuffers();
            this.f36787c = mediaCodec.getOutputBuffers();
        }
    }

    @Override // x5.c
    public final MediaFormat a() {
        return this.f36785a.getOutputFormat();
    }

    @Override // x5.c
    public final void b(int i10) {
        this.f36785a.setVideoScalingMode(i10);
    }

    @Override // x5.c
    public final ByteBuffer c(int i10) {
        return j0.f21513a >= 21 ? this.f36785a.getInputBuffer(i10) : this.f36786b[i10];
    }

    @Override // x5.c
    public final void d(Surface surface) {
        this.f36785a.setOutputSurface(surface);
    }

    @Override // x5.c
    public final void e(final e7.e.b bVar, Handler handler) {
        this.f36785a.setOnFrameRenderedListener(new MediaCodec.OnFrameRenderedListener(this) { // from class: x5.j
            @Override // android.media.MediaCodec.OnFrameRenderedListener
            public final void onFrameRendered(MediaCodec mediaCodec, long j, long j10) {
                e7.e.b bVar2 = bVar;
                Handler handler2 = bVar2.f22389a;
                if (j0.f21513a < 30) {
                    handler2.sendMessageAtFrontOfQueue(Message.obtain(handler2, 0, (int) (j >> 32), (int) j));
                    return;
                }
                e7.e eVar = e7.e.this;
                if (bVar2 != eVar.f22379c1) {
                    return;
                }
                if (j == Long.MAX_VALUE) {
                    eVar.o0 = true;
                    return;
                }
                try {
                    eVar.L(j);
                    eVar.U();
                    eVar.f36758q0.getClass();
                    eVar.T();
                    eVar.x(j);
                } catch (m e10) {
                    eVar.f36756p0 = e10;
                }
            }
        }, handler);
    }

    @Override // x5.c
    public final void f(int i10, f5.c cVar, long j) {
        this.f36785a.queueSecureInputBuffer(i10, 0, cVar.f22707h, j, 0);
    }

    @Override // x5.c
    public final void flush() {
        this.f36785a.flush();
    }

    @Override // x5.c
    public final void g(Bundle bundle) {
        this.f36785a.setParameters(bundle);
    }

    @Override // x5.c
    public final void h(long j, int i10, int i11, int i12) {
        this.f36785a.queueInputBuffer(i10, 0, i11, j, i12);
    }

    @Override // x5.c
    public final void i(int i10, long j) {
        this.f36785a.releaseOutputBuffer(i10, j);
    }

    @Override // x5.c
    public final int j() {
        return this.f36785a.dequeueInputBuffer(0L);
    }

    @Override // x5.c
    public final int k(MediaCodec.BufferInfo bufferInfo) {
        int iDequeueOutputBuffer;
        do {
            MediaCodec mediaCodec = this.f36785a;
            iDequeueOutputBuffer = mediaCodec.dequeueOutputBuffer(bufferInfo, 0L);
            if (iDequeueOutputBuffer == -3 && j0.f21513a < 21) {
                this.f36787c = mediaCodec.getOutputBuffers();
            }
        } while (iDequeueOutputBuffer == -3);
        return iDequeueOutputBuffer;
    }

    @Override // x5.c
    public final void l(int i10, boolean z10) {
        this.f36785a.releaseOutputBuffer(i10, z10);
    }

    @Override // x5.c
    public final ByteBuffer m(int i10) {
        return j0.f21513a >= 21 ? this.f36785a.getOutputBuffer(i10) : this.f36787c[i10];
    }

    @Override // x5.c
    public final void release() {
        this.f36786b = null;
        this.f36787c = null;
        this.f36785a.release();
    }
}
